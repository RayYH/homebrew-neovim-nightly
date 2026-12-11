cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "2f67930ad077b1c1cf5bb2f2e6ad274e22ac2a3c11dd5f4226d7835cc691c00d",
         intel: "44b73c669c7a727bf2bda4fdfa80badc378ef65c6a53c7650a923c5e500495c4"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end