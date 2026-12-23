class Kwikibot < Formula
  desc "Command-line tool for talking to a MediaWiki wiki"
  homepage "https://github.com/fenakhay/kwikibot"
  license "MPL-2.0"
  version "1.6.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/fenakhay/kwikibot/releases/download/v1.6.0/kwikibot-1.6.0-macos-arm64.tgz"
    sha256 "6f413695e2c8fca5df10b1cdf99f1da335e3295c447397f52e5aa20d8e04a819"
  end

  on_linux do
    url "https://github.com/fenakhay/kwikibot/releases/download/v1.6.0/kwikibot-1.6.0-linux-x64.tgz"
    sha256 "03c6f5d40f66f968f7f0b1ef045096be2a33ccae799ad4e5ab37dcf09762e89e"
  end

  def install
    bin.install "kwikibot"
    generate_completions_from_executable(bin/"kwikibot", "completion", shells: [:bash, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kwikibot version")
  end
end
