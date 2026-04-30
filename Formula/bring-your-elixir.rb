class BringYourElixir < Formula
  desc "Local-first AI provider proxy and Phoenix operator console"
  homepage "https://github.com/stepandra/bring_your_elixir"
  license "NOASSERTION"
  head "https://github.com/stepandra/bring_your_elixir.git", branch: "main"

  depends_on "elixir" => :build
  depends_on "erlang" => :build

  def install
    ENV["MIX_ENV"] = "prod"
    ENV["HEX_HOME"] = buildpath/".hex"
    ENV["MIX_HOME"] = buildpath/".mix"

    system "mix", "local.hex", "--force"
    system "mix", "local.rebar", "--force"
    system "mix", "deps.get", "--only", "prod"
    system "mix", "release", "--overwrite"

    libexec.install Dir["_build/prod/rel/bring_your_elixir/*"]
    bin.write_exec_script libexec/"bin/bring_your_elixir"
  end

  def post_install
    (var/"log/bring_your_elixir").mkpath
  end

  service do
    run [opt_bin/"bring_your_elixir", "start"]
    keep_alive true
    working_dir var
    log_path var/"log/bring_your_elixir/out.log"
    error_log_path var/"log/bring_your_elixir/err.log"
    environment_variables HOMEBREW_BYE_SERVICE: "1",
                          MIX_ENV:              "prod",
                          HOME:                 ENV.fetch("HOME", Dir.home)
  end

  def caveats
    <<~EOS
      Bring Your Elixir runs loopback-only by default:
        primary API:      http://127.0.0.1:8018
        Phoenix console:  http://127.0.0.1:8019
        Amp listener:     configured from ~/.config/bring_your_elixir/proxy.json

      Start it as a user service:
        brew services start bring-your-elixir

      Inspect logs:
        tail -f #{var}/log/bring_your_elixir/out.log
        tail -f #{var}/log/bring_your_elixir/err.log

      Runtime state stays outside the Cellar:
        ~/.config/bring_your_elixir/
        ~/.config/amp/settings.json
    EOS
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/bring_your_elixir 2>&1", 1)
  end
end
