defmodule Slackbox.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/epinault/slackbox"

  def project do
    [
      app: :slackbox,
      version: @version,
      elixir: "~> 1.17",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      test_coverage: [summary: [threshold: 55]],
      description:
        "A Swoosh-style Slack library — send Slack messages through one choke point with per-environment adapters, plus a fake Slack dev UI and test assertions.",
      package: package(),
      usage_rules: usage_rules(),
      hex: hex(),
      name: "Slackbox",
      source_url: @source_url,
      homepage_url: @source_url,
      docs: [
        main: "Slackbox",
        source_ref: "v#{@version}",
        extras: ["README.md", "CHANGELOG.md"]
      ]
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  def cli do
    [
      preferred_envs: [precommit: :test]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Supply-chain hardening: ignore Hex releases published less than 7 days ago
  # during resolution (needs Hex >= 2.6.0). See "Dependency cooldown" in AGENTS.md.
  defp hex do
    [cooldown: "7d"]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      # Web / LiveView (fake Slack dev UI + demo server)
      {:phoenix, "~> 1.7"},
      {:phoenix_live_view, "~> 1.0"},
      {:phoenix_html, "~> 4.1"},
      {:phoenix_pubsub, "~> 2.1"},
      {:bandit, "~> 1.5"},
      {:jason, "~> 1.4"},

      # HTTP client (inbound interaction simulation loop)
      {:req, "~> 0.5"},

      # Code quality and documentation
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.34", only: :dev, runtime: false},
      {:usage_rules, "~> 1.2", only: :dev, runtime: false},

      # Static type checking (dialyxir selected)
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false}
    ]
  end

  # `mix usage_rules.sync` config — maintains the usage-rules block in AGENTS.md.
  defp usage_rules do
    [
      file: "AGENTS.md",
      usage_rules: [
        :usage_rules,
        {"phoenix:phoenix", link: :markdown},
        {"phoenix:liveview", link: :markdown},
        {"phoenix:html", link: :markdown}
      ]
    ]
  end

  defp aliases do
    [
      setup: ["deps.get"],
      precommit: [
        "compile --warnings-as-errors",
        "format --check-formatted",
        "credo --strict",
        "test"
      ]
    ]
  end

  defp package do
    [
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => "#{@source_url}/blob/main/CHANGELOG.md"
      }
    ]
  end
end
