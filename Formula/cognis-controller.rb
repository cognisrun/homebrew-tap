class CognisController < Formula
  desc "Web app, API and agent orchestration for Cognis"
  homepage "https://cognis.run"
  url "https://files.pythonhosted.org/packages/da/e1/c8ba930f25f08f602fb653f6ef862b82badaaecdda4566ce160972614e09/cognis_controller-0.28.0-py3-none-any.whl"
  sha256 "05ed9d1516744387b8e247b8ac5b8b0bd571eb39aaf87ce05d76e24b0a01b5d5"
  license "Apache-2.0"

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
