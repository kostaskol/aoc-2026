# frozen_string_literal: true

require_relative 'base'

module Days
  class D2 < Base
    SEQ = 'roygbv'.freeze

    def part1
      @lines
        .first
        .chars
        .prepend('r')
        .each_cons(2)
        .sum { |f, t| distance(f, t) }
    end

    # Same as part 1 but we first sort the colors
    # by distance to red. Starting on red, the maximum distance
    # is by moving first to all reds, then to all violets
    # (the biggest distance when we're on the last red),
    # then all blues (the biggest distance when we're on the last violet), etc.
    def part2
      @lines
        .first
        .chars
        .prepend('r')
        .sort_by { |c| distance('r', c) }
        .reverse
        .each_cons(2)
        .sum { |f, t| distance(f, t) }
    end

    private

    def distance(from, to)
      from = SEQ.index(from)
      to = SEQ.index(to)

      return to - from if to > from
      return SEQ.length if from == to

      SEQ.length - (from - to)
    end
  end
end
