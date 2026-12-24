defmodule HemoplagueExample do
  @moduledoc "Counts words, in Blood."
  @version Mix.Project.config()[:version]

  use Hemoplague,
    source: "native/words.blood",
    precompiled: "https://github.com/c2bw/hemoplague_example/releases/download/v#{@version}"
end
