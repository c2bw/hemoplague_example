defmodule HemoplagueExampleTest do
  use ExUnit.Case, async: true

  test "counts words" do
    counter = HemoplagueExample.new()
    assert HemoplagueExample.add(counter, "to be or not\nto be") == :ok
    assert HemoplagueExample.count(counter, "to") == 2
    assert HemoplagueExample.count(counter, "maybe") == 0
    assert HemoplagueExample.counts(counter) == %{"to" => 2, "be" => 2, "or" => 1, "not" => 1}
  end
end
