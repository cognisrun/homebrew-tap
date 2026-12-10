class Intaris < Formula
  desc "Guardrails that check every agent tool call against the request, used by Cognis"
  homepage "https://github.com/cognisrun/intaris"
  url "https://files.pythonhosted.org/packages/f4/08/bd6c78fa67c68284248a5505870316ab90b9c0385d40e0377b525621f104/intaris-0.15.4.tar.gz"
  sha256 "eccb4d5b9df8ab9f6ecea3db6ea423b9903ccbf787e9f79097c2a66de00f5882"
  license "BUSL-1.1"

  depends_on "python@3.12"
  depends_on "uv"

  preserve_rpath

  def install
    uv = formula_opt_bin("uv")/"uv"
    system uv, "venv", "--python", formula_opt_bin("python@3.12")/"python3.12", libexec
    system uv, "pip", "install", "--python", libexec/"bin/python", "intaris==#{version}"
    (bin/"intaris").write_env_script libexec/"bin/intaris", PYTHONNOUSERSITE: "1"
  end

  def caveats
    <<~EOS
      The service reads its settings from ~/.config/cognis/intaris.env.
      The installer at https://cognis.run/install.sh writes them for you.
        brew services start intaris
    EOS
  end

  service do
    run ["/bin/sh", "-c",
         "set -a; f=\"${XDG_CONFIG_HOME:-$HOME/.config}/cognis/intaris.env\"; " \
         "[ ! -f \"$f\" ] || . \"$f\"; exec \"#{opt_bin}/intaris\""]
    environment_variables HOME: Dir.home
    keep_alive true
    working_dir Dir.home
    log_path var/"log/intaris.log"
    error_log_path var/"log/intaris.log"
  end

  test do
    assert_path_exists libexec/"bin/intaris"
  end
end
