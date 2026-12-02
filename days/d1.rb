# frozen_string_literal: true

require_relative 'base'

module Days
  class D1 < Base
    def part1
      frequencies
        .reverse
        .first(3)
        .reduce(:*)
    end

    def part2
      frequencies
        .first(3)
        .reduce(:*)
    end

    private

    def frequencies
      @lines.map(&:to_i)
        .each_with_object(Hash.new(0)) { |n, h| h[n] += 1 }
        .sort_by { _1[1] }
        .map { _1[0] }
    end
  end
end
