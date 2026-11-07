# typed: strict
# frozen_string_literal: true

class Islands < Formula
  desc "Light-weight C++23 application framework hosting content as cartridges"
  homepage "https://github.com/ian-miller-gz/islands"
  url "https://github.com/ian-miller-gz/islands-installer/releases/download/1.0.0/islands-installer-1.0.0.tar.gz"
  sha256 "82dc62a2f674934eaa921bcef6a89f398c7ac4a40cf2987d6b0ab96e7adcbe83"
  license "AGPL-3.0-or-later"

  depends_on :linux

  def install
    libexec.install "install.sh", "LICENSE"
    (bin/"islands").write <<~SH
      #!/bin/sh
      exec #{libexec}/install.sh run -- "$@"
    SH
    (bin/"islands-installer").write <<~SH
      #!/bin/sh
      exec #{libexec}/install.sh "$@"
    SH
  end

  def caveats
    <<~EOS
      islands lays the engine under ~/.local/share/islands from the stable
      line at first run and keeps it current; islands-installer check,
      update and rollback drive it by hand. The hosts need the system's
      Vulkan loader, X11 or Wayland, and ALSA or PulseAudio libraries.
    EOS
  end

  test do
    assert_equal "1.0.0", shell_output("#{bin}/islands-installer version").strip
  end
end
