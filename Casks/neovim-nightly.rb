cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "6b5c1c70063f3783f518b687bbe58208c329fbbcaffefeaf5e5ed6a155058a9c",
         intel: "b129a09bfb8ee3e0064fe1c1ec5714ca49df412ec895cce11086580b32dab9ec"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end