# you-are-a-toolbox-harry
Some tools and commands

## Content
```
├── bash_script : platform-specific .harry.bash (mac/linux)
├── dot_config
│   ├── herdr : herdr terminal config
│   ├── nvim : neovim/lazyvim config
│   ├── tmux.conf
│   └── vimrc
├── linux
│   └── app_config : linux app configs (keybindings, libinput-gestures, redshift)
├── harry-deploy.bash : copy repo config to system config
├── harry-save.bash : copy system config to repo config
├── scripts : utility scripts (harry-xinput, resume hook, workspace switcher)
├── random
```
<img src="random/harry.jpg" width="250">

## Usage
`./harry-deploy.bash` installs the config from this repo onto the system, backing
up anything it would overwrite. `./harry-save.bash` copies it back the other way.
Both are safe to re-run.

The scripts under `scripts/` are installed by hand - see the comment header in
each file for where it goes.
