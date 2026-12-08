class Mkr < Formula
  homepage 'https://github.com/mackerelio/mkr'
  version '0.68.0'
  if Hardware::CPU.arm?
    url 'https://github.com/mackerelio/mkr/releases/download/v0.68.0/mkr_darwin_arm64.zip'
    sha256 '31febfc8527754bdfb7ae2a670883e9bb65bb539ce2767dfc7f96ddf0635a0b5'
  else
    url 'https://github.com/mackerelio/mkr/releases/download/v0.68.0/mkr_darwin_amd64.zip'
    sha256 'b49f2b2035ac73d111f4de83bd3c7ce52f44c18bf536ca1f06d58eb4f04d6fc5'
  end

  head do
    url 'https://github.com/mackerelio/mkr.git'
    depends_on 'go' => :build
    depends_on 'git' => :build
    depends_on 'mercurial' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
      bin.install 'mkr'
    else
      bin.install 'mkr'
    end
  end

  test do
    system 'mkr', '--version'
  end
end
