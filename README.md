TODOs:
- setup NTP


Brave browser seems to be unable to close cleanly on Linux Mint.
I don't like the idea of disabling 'background processes' running - I need my webapps
another solution seems to be a systemd unit file to be triggered at shutdown/reboot/halt.
Instructions:

 - sudo ln -s ~/dotfiles/systemd-units/kill-brave-cleanly.service /etc/systemd/system/kill-brave-cleanly.service
 - sudo systemctl daemon-reload
 - sudo systemctl enable kill-brave-cleanly
   - Created symlink /etc/systemd/system/halt.target.wants/kill-brave-cleanly.service → /home/apegushin/dotfiles/systemd-units/kill-brave-cleanly.service.
   - Created symlink /etc/systemd/system/reboot.target.wants/kill-brave-cleanly.service → /home/apegushin/dotfiles/systemd-units/kill-brave-cleanly.service.
   - Created symlink /etc/systemd/system/shutdown.target.wants/kill-brave-cleanly.service → /home/apegushin/dotfiles/systemd-units/kill-brave-cleanly.service.