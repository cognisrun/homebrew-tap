class Mnemory < Formula
  desc "Memory service for AI agents, used by Cognis"
  homepage "https://github.com/cognisrun/mnemory"
  url "https://files.pythonhosted.org/packages/eb/9c/7bf52f13a90e3814b72f4909ea622c3c1ca3f734197f07d9b44a1278e242/mnemory-1.17.1.tar.gz"
  sha256 "84771457173f2a05a737e3be873b7c030bcb9c4448d36c679377f6d71ee3cb29"
  license "Apache-2.0"

  depends_on "python@3.12"
  depends_on "uv"

  preserve_rpath

  def install
    uv = formula_opt_bin("uv")/"uv"
    system uv, "venv", "--python", formula_opt_bin("python@3.12")/"python3.12", libexec
    system uv, "pip", "install", "--python", libexec/"bin/python", "mnemory==#{version}"
    (bin/"mnemory").write_env_script libexec/"bin/mnemory", PYTHONNOUSERSITE: "1"
  end

  def caveats
    <<~EOS
      The service reads its settings from ~/.config/cognis/mnemory.env.
      The installer at https://cognis.run/install.sh writes them for you.
        brew services start mnemory
    EOS
  end

  service do
    run ["/bin/sh", "-c",
         "set -a; f=\"${XDG_CONFIG_HOME:-$HOME/.config}/cognis/mnemory.env\"; " \
         "[ ! -f \"$f\" ] || . \"$f\"; exec \"#{opt_bin}/mnemory\""]
    environment_variables HOME: Dir.home
    keep_alive true
    working_dir Dir.home
    log_path var/"log/mnemory.log"
    error_log_path var/"log/mnemory.log"
  end

  test do
    assert_path_exists libexec/"bin/mnemory"
  end
end
