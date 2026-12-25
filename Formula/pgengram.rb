class Pgengram < Formula
  desc "Shared working memory for coding agents, in your own PostgreSQL"
  homepage "https://pgengram.com"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/philmcc/pgengram/releases/download/v0.2.0/pgengram_0.2.0_darwin_arm64.tar.gz"
      sha256 "f147886cb494e1b3367b99fd6715e0f27836a36a8d61fdad910db031e941b529"
    end
    on_intel do
      url "https://github.com/philmcc/pgengram/releases/download/v0.2.0/pgengram_0.2.0_darwin_amd64.tar.gz"
      sha256 "1ccf4860f4182624fed1a9b3de4d8df65f5dd47f0a4eef327931dd6998550287"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/philmcc/pgengram/releases/download/v0.2.0/pgengram_0.2.0_linux_arm64.tar.gz"
      sha256 "a3b93eb5c7864fda4b9782854fc58f8c4edb33456b67cae138bb9b518b1d8c3a"
    end
    on_intel do
      url "https://github.com/philmcc/pgengram/releases/download/v0.2.0/pgengram_0.2.0_linux_amd64.tar.gz"
      sha256 "2de28bf0832c698769d4063f99d3d8ebdf8721791b3751f7d6d75343684d4f02"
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
