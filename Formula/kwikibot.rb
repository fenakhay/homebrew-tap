class Kwikibot < Formula
  desc "Command-line tool for talking to a MediaWiki wiki"
  homepage "https://github.com/fenakhay/kwikibot"
  license "MPL-2.0"
  version "1.5.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/fenakhay/kwikibot/releases/download/v1.5.0/kwikibot-1.5.0-macos-arm64.tgz"
    sha256 "173775c48bb10106518875ae442a3d8bbe192922aef7b9784e6ac0f24e8e942d"
  end

  on_linux do
    url "https://github.com/fenakhay/kwikibot/releases/download/v1.5.0/kwikibot-1.5.0-linux-x64.tgz"
    sha256 "c2c29c3d5f900b98aa18eaf952e7a7176c27f8d48975814f6547ff74cb3585c2"
  end

  def install
    bin.install "kwikibot"
    generate_completions_from_executable(bin/"kwikibot", "completion", shells: [:bash, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kwikibot version")
  end
end
