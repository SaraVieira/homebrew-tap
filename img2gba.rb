class Img2gba < Formula
  include Language::Python::Virtualenv

  desc "Convert images to Butano GBA format"
  homepage "https://github.com/SaraVieira/img2gba"
  url "https://files.pythonhosted.org/packages/source/i/img2gba/img2gba-0.1.0.tar.gz"
  sha256 "PUT_THE_SHA256_HERE"
  license "MIT"

  depends_on "python@3.12"

  # add resource blocks for Pillow and click (and their deps)
  # generate these with: brew install pipgrip && pipgrip --json img2gba

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"img2gba", "--version"
  end
end
