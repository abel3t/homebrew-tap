class Mop < Formula
  desc "Space back, nothing broken: a disk cleaner that explains every item"
  homepage "https://github.com/abel3t/mop"
  url "https://github.com/abel3t/mop/releases/download/v0.1.0/mop-macos.tar.gz"
  sha256 "21f260c3a54a74f794475109ba153243647665abfa137eaa7aa5a7fe458220f4"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    bin.install "mop"
  end

  def caveats
    <<~TEXT
      Some folders under ~/Library can only be read once your terminal
      has Full Disk Access: System Settings > Privacy & Security.
    TEXT
  end

  test do
    assert_match "mop #{version}", shell_output("#{bin}/mop --version")
  end
end
