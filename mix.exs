defmodule HemoplagueExample.MixProject do
  use Mix.Project

  @source_url "https://github.com/c2bw/hemoplague_example"

  def project do
    [
      app: :hemoplague_example,
      version: "0.1.0",
      elixir: "~> 1.17",
      description: "An example of a package with precompiled Blood code",
      source_url: @source_url,
      package: [
        licenses: ["MIT"],
        links: %{"GitHub" => @source_url},
        files:
          ~w(lib native hemoplague.checksums.json mix.exs README.md LICENSE LICENSE-Blood NOTICES-Blood.md UNICODE-LICENSE-Blood.txt)
      ],
      deps: [{:hemoplague, github: "c2bw/hemoplague"}]
    ]
  end

  def application, do: []
end
