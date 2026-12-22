cask "neovim-nightly" do
  version :latest

  arch arm: "arm64", intel: "x86_64"
  sha256 arm:   "9dcec8215046bc70b6376b2eb5de77ea4e350cd0a50bf14cf3f4dede5a573bbb",
         intel: "3f2bcffc0e4da03d21d4bf8d930cc5715f09dbcdacd4ab9db3cbffa52a44d66d"

  url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-#{arch}.tar.gz"

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  binary "nvim-macos-#{arch}/bin/nvim"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}"]
  end
end