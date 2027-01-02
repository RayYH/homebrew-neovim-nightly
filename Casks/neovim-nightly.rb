cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "2a875fa6caedccfcf6bb568a8a777759fbef516b4ba2161f8d9e4b0998c176b1",
         intel: "9ee5d258ebb0c62cf031dbdddcb0c9d996aeb369d7889d3920a52acd20481f7f"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end