# typed: strict
# frozen_string_literal: true

class Islands < Formula
  desc "Light-weight C++23 application framework hosting content as cartridges"
  homepage "https://github.com/ian-miller-gz/islands"
  url "https://github.com/ian-miller-gz/islands-installer/releases/download/1.0.5/islands-installer-1.0.5.tar.gz"
  sha256 "e695b033da1f7f689e03e3f8f145d8ea79cf9f98e34005348fdd4bc852bf8d24"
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
    assert_equal "1.0.5", shell_output("#{bin}/islands-installer version").strip
  end
end
