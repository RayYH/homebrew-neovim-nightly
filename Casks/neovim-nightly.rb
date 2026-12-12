cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "c936a6b4e4c6e5aa460869d452cf4b917e8511b0dc8c452b1a8d7b403e5fb094",
         intel: "89f9359fe257301ae3075eb75a8a1f20f2850f456d4411c4b8bc0f487a9c5b6e"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end