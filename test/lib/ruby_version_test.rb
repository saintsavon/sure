require "test_helper"

class RubyVersionTest < ActiveSupport::TestCase
  test "container images use the Ruby in .ruby-version" do
    expected = Rails.root.join(".ruby-version").read.strip

    %w[Dockerfile .devcontainer/Dockerfile].each do |path|
      assert_equal expected, Rails.root.join(path).read[/^ARG RUBY_VERSION=(\S+)/, 1], path
    end
  end
end
