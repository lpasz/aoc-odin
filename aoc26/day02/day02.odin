package day02

import "core:os"
import "core:strings"
import "core:testing"

repeating :: []rune{'r', 'o', 'y', 'g', 'b', 'v'}
Repeat :: struct {
	pat:     []rune,
	current: int,
	total:   int,
}

next_until :: proc(r: ^Repeat, color: rune) {
	for next in next(r) {
		if color == next {
			break
		}
	}
}

next :: proc(r: ^Repeat) -> (v: rune, ok: bool) {
	r.current = (r.current + 1) % len(r.pat)
	r.total += 1
	v = r.pat[r.current]
	return v, true
}

order :: "rvbgyo"

solve :: proc(data: string) -> (int, int) {
	r1 := Repeat {
		pat     = repeating,
		current = 0,
		total   = 0,
	}

	data := strings.trim_space(data)
	for current in data {
		next_until(&r1, current)
	}

	counts := make(map[rune]int)
	defer delete(counts)
	for r in data {
		counts[r] += 1
	}

	r2 := Repeat {
		pat     = repeating,
		current = 0,
		total   = 0,
	}

	for color in order {
		for _ in 1 ..= counts[color] {
			next_until(&r2, color)
		}
	}

	return r1.total, r2.total
}

@(test)
test_part1_examples :: proc(t: ^testing.T) {
	p1, _ := solve("obbvb")
	testing.expect_value(t, p1, 16)
	p1, _ = solve("roygbv")
	testing.expect_value(t, p1, 11)
	p1, _ = solve("vbgyor")
	testing.expect_value(t, p1, 30)
	p1, _ = solve("vvvvvv")
	testing.expect_value(t, p1, 35)
}

@(test)
test_part2_examples :: proc(t: ^testing.T) {
	_, p2 := solve("vrvbvg")
	testing.expect_value(t, p2, 33)
	_, p2 = solve("groovyyoyo")
	testing.expect_value(t, p2, 55)
	_, p2 = solve("roygbvroygbvroygbv")
	testing.expect_value(t, p2, 103)
}

@(test)
test_input :: proc(t: ^testing.T) {
	path := #directory + "/../../assets/aoc26/day02/input.txt"
	data, _ := os.read_entire_file(path, context.allocator)
	defer delete(data)

	p1, p2 := solve(string(data))
	testing.expect_value(t, p1, 3963)
	testing.expect_value(t, p2, 6427)
}
