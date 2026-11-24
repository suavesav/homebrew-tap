class TmuxBand < Formula
  desc "Sidebar for Claude Code sessions in tmux: working, done, or waiting on you"
  homepage "https://github.com/suavesav/tmux-band"
  url "https://github.com/suavesav/tmux-band/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "bc506a8757163c2e1e038691a225dd6f15fcba7ec39bc9bc25d2cc52d846c3d7"
  license "MIT"

  depends_on "tmux"

  def install
    libexec.install "bin", "sidebar.mjs", "sidebar-core.mjs", "hooks.mjs", "tmux.conf", "install.sh", "VERSION"
    bin.install_symlink libexec/"bin/band"
    doc.install "docs/spec.html"
  end

  def caveats
    <<~EOS
      Finish the setup (copies the files to ~/.local/share/band and adds the
      hooks to your Claude Code settings; run it again after an upgrade):
        band install

      Needs Node 18 or newer on your PATH (brew install node).
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/band version").strip
  end
end
