class Emata < Formula
  desc "Enduring Multi-Agent Terminal App (EMATA) - Autonomous Shell"
  homepage "https://github.com/shahmask/emata"
  head "https://github.com/shahmask/emata.git", branch: "main"

  depends_on "python@3.12"
  depends_on "tmux"

  def install
    # Copy all files to the prefix
    libexec.install Dir["*"]
    
    # Create a virtualenv in libexec
    venv_dir = libexec/".venv"
    system "python3.12", "-m", "venv", venv_dir
    
    # Install dependencies
    system "#{venv_dir}/bin/pip", "install", "--upgrade", "pip"
    system "#{venv_dir}/bin/pip", "install", "-r", "#{libexec}/requirements.txt"
    
    # Create the global config directory
    (etc/"emata").mkpath
    
    # Link the launcher to bin
    # We create a wrapper to ensure it points to the correct libexec location
    (bin/"emata").write <<~EOS
      #!/bin/bash
      export EMATA_SOURCE_DIR="#{libexec}"
      exec bash "#{libexec}/emata-launcher.sh" "\$@"
    EOS
    
    chmod 0755, bin/"emata"
  end

  def caveats
    <<~EOS
      🚀 EMATA installed successfully!
      
      To get started, set your GEMINI_API_KEY in your shell or .env file.
      Config lives at ~/.config/emata/config.yaml
      
      Run with: emata
    EOS
  end

  test do
    system "#{bin}/emata", "--help"
  end
end
