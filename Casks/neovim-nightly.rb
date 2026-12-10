cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "da89d3d112b83b56d8794f973f391bcff8e7ae0fdd7bf164fbc1061087a808ad",
         intel: "df9119ad0cec2bac462e46611c2551a9a51788d7b0c50d3d9c521c3a1dd2838c"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end