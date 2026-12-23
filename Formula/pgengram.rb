class Pgengram < Formula
  desc "Shared working memory for coding agents, in your own PostgreSQL"
  homepage "https://pgengram.com"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/philmcc/pgengram/releases/download/v0.1.0/pgengram_0.1.0_darwin_arm64.tar.gz"
      sha256 "67ce3dd6e285a2ba8623268b2b6525cc6318556f92b7762bdd2a546971a40c3b"
    end
    on_intel do
      url "https://github.com/philmcc/pgengram/releases/download/v0.1.0/pgengram_0.1.0_darwin_amd64.tar.gz"
      sha256 "d97a9b8d07339c6c6e98ca6e00b96f9eba8f64811d3fdecf025577f843083899"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philmcc/pgengram/releases/download/v0.1.0/pgengram_0.1.0_linux_arm64.tar.gz"
      sha256 "a64b64362ebd3666f85a3db2c4877884d996507e3c4aa0bf8f14106d4f45a4ff"
    end
    on_intel do
      url "https://github.com/philmcc/pgengram/releases/download/v0.1.0/pgengram_0.1.0_linux_amd64.tar.gz"
      sha256 "3e3ff0dd6d311e7f51124051b51cd0c8105155b88d61f20803d822f6b28f3aca"
    end
  end

  def install
    bin.install "pgengram"
    prefix.install "THIRD_PARTY_NOTICES"
  end

  def caveats
    <<~EOS
      pgengram needs a PostgreSQL 16, 17 or 18 database. Next steps:
        https://pgengram.com/set-up
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pgengram version")
  end
end
