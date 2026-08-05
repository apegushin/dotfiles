-- ftplugin/java.lua
-- Runs once per Java buffer.  Configures and starts (or re-attaches to) the
-- Eclipse JDT Language Server via nvim-jdtls.
--
-- Prerequisites installed automatically by mason-tool-installer:
--   :MasonInstall jdtls java-debug-adapter java-test
--
-- Java runtime must be on $PATH (or set vim.g.java_home below).

local jdtls = require("jdtls")

-- jdtls requires Java 21+; resolve via jenv so we don't hardcode the JDK path.
local java21_home = vim.fn.system("jenv prefix 21"):gsub("%s+$", "")
local java21_bin  = java21_home .. "/bin/java"

local mason_packages = vim.fn.stdpath("data") .. "/mason/packages"
local jdtls_path     = mason_packages .. "/jdtls"
local lombok_jar     = jdtls_path .. "/lombok.jar"

-- Launcher JAR (version-agnostic glob)
local launcher_jar = vim.fn.glob(
    jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"
)

-- Platform-specific JDTLS config directory
local os_config
if vim.fn.has("mac") == 1 then
    os_config = "config_mac"
elseif vim.fn.has("linux") == 1 then
    os_config = "config_linux"
else
    os_config = "config_win"
end

-- ── Project root & per-project workspace ─────────────────────────────────────

local root_markers = {
    "gradlew", "mvnw", ".git",
    "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle",
}
local root_dir = vim.fs.dirname(
    vim.fs.find(root_markers, { upward = true })[1]
)
if not root_dir then
    root_dir = vim.fn.getcwd()
end

-- Each project gets an isolated workspace so different projects don't
-- share (and corrupt) each other's index.
local project_name = vim.fn.fnamemodify(root_dir, ":t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspaces/" .. project_name

-- ── Debug / test bundles ──────────────────────────────────────────────────────

local bundles = {}

local debug_jar = vim.fn.glob(
    mason_packages .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar"
)
if debug_jar ~= "" then
    table.insert(bundles, debug_jar)
end

local test_jars = vim.fn.glob(
    mason_packages .. "/java-test/extension/server/*.jar",
    true,
    true
)
for _, jar in ipairs(test_jars) do
    local name = vim.fn.fnamemodify(jar, ":t")
    if name:match("^com%.microsoft%.java%.test%.plugin")
        or name:match("^org%.eclipse%.jdt%.junit")
        or name:match("^junit%-platform%-launcher")
        or name:match("^junit%-platform%-engine")
        or name:match("^junit%-platform%-commons")
        or name:match("^org%.opentest4j")
    then
        table.insert(bundles, jar)
    end
end

-- ── LSP capabilities (enhanced by nvim-cmp when available) ───────────────────

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if ok then
    capabilities = cmp_lsp.default_capabilities(capabilities)
end

-- ── JDTLS configuration ───────────────────────────────────────────────────────

local config = {
    cmd = {
        java21_bin,
        "-Declipse.application=org.eclipse.jdt.ls.core.id1",
        "-Dosgi.bundles.defaultStartLevel=4",
        "-Declipse.product=org.eclipse.jdt.ls.core.product",
        "-Dlog.protocol=true",
        "-Dlog.level=ALL",
        "-Xmx2g",
        "-javaagent:" .. lombok_jar,
        "--add-modules=ALL-SYSTEM",
        "--add-opens", "java.base/java.util=ALL-UNNAMED",
        "--add-opens", "java.base/java.lang=ALL-UNNAMED",
        "-jar", launcher_jar,
        "-configuration", jdtls_path .. "/" .. os_config,
        "-data", workspace_dir,
    },

    root_dir     = root_dir,
    capabilities = capabilities,

    settings = {
        java = {
            eclipse = {
                downloadSources = true,
            },
            configuration = {
                updateBuildConfiguration = "interactive",
                -- Uncomment and adjust to register multiple JDK versions:
                -- runtimes = {
                --   { name = "JavaSE-17", path = "/opt/homebrew/opt/openjdk@17" },
                --   { name = "JavaSE-21", path = "/opt/homebrew/opt/openjdk@21" },
                -- },
            },
            maven = {
                downloadSources = true,
            },
            implementationsCodeLens = { enabled = true },
            referencesCodeLens      = { enabled = true },
            signatureHelp           = { enabled = true },
            format                  = { enabled = true },
            inlayHints = {
                parameterNames = { enabled = "all" }, -- "none" | "literals" | "all"
            },
            completion = {
                favoriteStaticMembers = {
                    "org.hamcrest.MatcherAssert.assertThat",
                    "org.hamcrest.Matchers.*",
                    "org.hamcrest.CoreMatchers.*",
                    "org.junit.jupiter.api.Assertions.*",
                    "java.util.Objects.requireNonNull",
                    "java.util.Objects.requireNonNullElse",
                    "org.mockito.Mockito.*",
                },
            },
            sources = {
                organizeImports = {
                    starThreshold       = 9999,
                    staticStarThreshold = 9999,
                },
            },
            codeGeneration = {
                toString = {
                    template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
                },
                useBlocks = true,
            },
        },
    },

    -- Attach debug and test adapters to the language server
    init_options = {
        bundles = bundles,
    },

    -- Drop the severity of deprecation diagnostics (LSP DiagnosticTag.Deprecated = 2)
    -- from Warning to Hint so they don't pollute the warning count.
    handlers = {
        ["textDocument/publishDiagnostics"] = function(err, result, ctx, cfg)
            if result and result.diagnostics then
                for _, d in ipairs(result.diagnostics) do
                    if d.tags then
                        for _, t in ipairs(d.tags) do
                            if t == 2 then
                                d.severity = 4  -- LSP DiagnosticSeverity.Hint
                                break
                            end
                        end
                    end
                end
            end
            return vim.lsp.handlers["textDocument/publishDiagnostics"](err, result, ctx, cfg)
        end,
    },
}

-- Start (or re-attach to an existing) JDTLS server for this project
jdtls.start_or_attach(config)

-- ── Java-specific keymaps (buffer-local) ─────────────────────────────────────

local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

-- Refactoring
map("<leader>jo", jdtls.organize_imports, "Java: Organize imports")
map("<leader>jv", jdtls.extract_variable, "Java: Extract variable")
map("<leader>jc", jdtls.extract_constant, "Java: Extract constant")
map("<leader>jm", jdtls.extract_method,   "Java: Extract method")

-- Tests (requires java-test bundle)
map("<leader>jt", jdtls.test_nearest_method, "Java: Test nearest method")
map("<leader>jT", jdtls.test_class,          "Java: Test class")

-- Debug nearest test method
map("<leader>jd", function()
    jdtls.test_nearest_method({ config_overrides = { noDebug = false } })
end, "Java: Debug nearest method")

-- Debug test class (discovers inherited @Test methods)
map("<leader>jD", function()
    jdtls.test_class({ config_overrides = { noDebug = false } })
end, "Java: Debug test class")

-- Wipe the jdtls workspace data dir and restart the server (prompts for confirmation)
map("<leader>jW", jdtls.setup.wipe_data_and_restart, "Java: Wipe workspace and restart")

-- Visual-mode refactoring variants
local function vmap(lhs, rhs, desc)
    vim.keymap.set("v", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

vmap("<leader>jv", function() jdtls.extract_variable(true) end, "Java: Extract variable (visual)")
vmap("<leader>jc", function() jdtls.extract_constant(true) end, "Java: Extract constant (visual)")
vmap("<leader>jm", function() jdtls.extract_method(true) end,   "Java: Extract method (visual)")
