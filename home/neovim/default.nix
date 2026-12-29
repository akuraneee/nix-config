{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    withPython3 = false;
    withRuby = false;
    initLua = builtins.readFile ./init.lua;
    extraPackages = with pkgs; [
      fd
      lua-language-server
      ripgrep
      stylua
    ];
    plugins = with pkgs.vimPlugins; [
      blink-cmp
      conform-nvim
      fidget-nvim
      gitsigns-nvim
      guess-indent-nvim
      luasnip
      mini-nvim
      nvim-lspconfig
      (nvim-treesitter.withPlugins (parsers: with parsers; [
        bash
        c
        diff
        html
        lua
        luadoc
        markdown
        markdown_inline
        query
        vim
        vimdoc
      ]))
      plenary-nvim
      telescope-fzf-native-nvim
      telescope-nvim
      telescope-ui-select-nvim
      todo-comments-nvim
      which-key-nvim
    ];
  };
}
