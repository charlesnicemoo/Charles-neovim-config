# Charles-neovim-config
This is my neovim(>=0.11.0) configuration.

External grep set as rg (ripgrep). If rg is not installed, I highly recommend it. If not possible internal vimgrep is likely sufficient for small-mid size codebases, as wildignore is set up quite nicely to ignore a bunch of useless stuff. For larger codebases vimgrep is perhaps a little slow, so I again recommend trying to install rg.

I have rewritten this again for just neovim in a main init.lua. So no backwards compat for regular vim. This is because I intend to set up the dap that it has sometime soon.
