cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "edca0c92e8649eac4e3cd69b64d6f7eb97236d10fabd7eda8f5172226b6440dd",
         intel: "b371b3c10d7e66e447e8dd69e78998b3a98a0bb560afcd1e912ef79f9d9ae89d"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end