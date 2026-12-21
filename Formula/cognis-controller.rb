class CognisController < Formula
  desc "Web app, API and agent orchestration for Cognis"
  homepage "https://cognis.run"
  url "https://files.pythonhosted.org/packages/d8/66/7dc5d7aaacd94bc0f8618a1ea6b24948e15be19af364a7e9a09d3e0baf49/cognis_controller-0.26.0-py3-none-any.whl"
  sha256 "59406e1021688bf8f17908afd7ee287a05de0822ec6b9175f0aec5139e169263"
  license "BUSL-1.1"

  depends_on "python@3.12"
  depends_on "uv"

  preserve_rpath

  def install
    uv = formula_opt_bin("uv")/"uv"
    system uv, "venv", "--python", formula_opt_bin("python@3.12")/"python3.12", libexec
    system uv, "pip", "install", "--python", libexec/"bin/python", "cognis-controller==#{version}"
    if OS.mac?
      # PDFium is loaded by path. Keep a short install ID to fit the wheel's Mach-O header.
      pdfium = libexec/"lib/python3.12/site-packages/pypdfium2_raw/libpdfium.dylib"
      system "/usr/bin/install_name_tool", "-id", "@rpath/libpdfium.dylib", pdfium
      system "/usr/bin/codesign", "--force", "--sign", "-", pdfium
    end
    (bin/"cognis-controller").write_env_script libexec/"bin/cognis-controller", PYTHONNOUSERSITE: "1"
  end

  def caveats
    <<~EOS
      The service reads its settings from ~/.config/cognis/controller.env.
      The installer at https://cognis.run/install.sh writes them for you.
        brew services start cognis-controller
    EOS
  end

  service do
    run ["/bin/sh", "-c",
         "set -a; f=\"${XDG_CONFIG_HOME:-$HOME/.config}/cognis/controller.env\"; " \
         "[ ! -f \"$f\" ] || . \"$f\"; exec \"#{opt_bin}/cognis-controller\" serve"]
    environment_variables HOME: Dir.home
    keep_alive true
    working_dir Dir.home
    log_path var/"log/cognis-controller.log"
    error_log_path var/"log/cognis-controller.log"
  end

  test do
    assert_match "serve", shell_output("#{bin}/cognis-controller --help")
  end
end
