class Img2gba < Formula
  include Language::Python::Virtualenv

  desc "Convert images to Butano GBA format"
  homepage "https://github.com/SaraVieira/img2gba"
  url "https://files.pythonhosted.org/packages/source/i/img2gba/img2gba-0.1.0.tar.gz"
  sha256 "079ff4e02d2ae5c18f099a816737248d2ba6f07a80d5ef9620fda1d3bbc51432"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on "pkg-config" => :build
  depends_on "libjpeg-turbo"
  depends_on "libtiff"
  depends_on "little-cms2"
  depends_on "python@3.12"
  depends_on "webp"
  depends_on "zlib"

  resource "click" do
    url "https://files.pythonhosted.org/packages/source/c/click/click-8.3.1.tar.gz"
    sha256 "12ff4785d337a1bb490bb7e9c2b1ee5da3112e94a8622f26a6c77f5d2fc6842a"
  end

  resource "pillow" do
    url "https://files.pythonhosted.org/packages/source/p/pillow/pillow-12.1.1.tar.gz"
    sha256 "9ad8fa5937ab05218e2b6a4cff30295ad35afd2f83ac592e68c0d871bb0fdbc4"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"img2gba", "--version"
  end
end
