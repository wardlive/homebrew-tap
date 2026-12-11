class Memento < Formula
  include Language::Python::Shebang

  desc "Your life, the year, the month and today as dots in the terminal"
  homepage "https://github.com/wardlive/memento"
  url "https://github.com/wardlive/memento/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "864ad0c5c378e513ec23435d9a37a92464bc466ea1d35fee89aab508b3420280"
  license "MIT"

  depends_on "python@3.15"

  def install
    rewrite_shebang detected_python_shebang, "memento"
    bin.install "memento"
  end

  test do
    assert_equal "ok", shell_output("#{bin}/memento --test").strip
  end
end
