{
  flake.modules.nixvim.base = {
    # line numbers
    opts.relativenumber = true;
    opts.number = true;

    # indentation
    opts.tabstop = 2;
    opts.shiftwidth = 2;
    opts.expandtab = true;
    opts.autoindent = true;

    # search
    opts.ignorecase = true;
    opts.smartcase = true;

    # cursor highlight
    opts.cursorline = true;

    # vibrant colors
    opts.termguicolors = true;

    # backspace behavior
    opts.backspace = "indent,eol,start";

    # split windows
    opts.splitright = true;
    opts.splitbelow = true;

    # sign column always present
    opts.signcolumn = "yes";

    # milliseconds to hold before CursorHold event is triggered
    opts.updatetime = 750;

    # use system clipboard
    opts.clipboard = [ "unnamedplus" ];
  };
}
