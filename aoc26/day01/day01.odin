package day01

import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:testing"

Entry :: slice.Map_Entry(int, int)

product :: proc(acc: int, e: Entry) -> int {return acc * e.key}
sort_by_value :: proc(a, b: Entry) -> bool {return a.value > b.value}

solve :: proc(path: string) -> (int, int) {
	data, _ := os.read_entire_file(path, context.allocator)
	defer delete(data)

	m := make(map[int]int)
	defer delete(m)

	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		if len(line) == 0 {continue}
		value, _ := strconv.parse_int(line)
		m[value] += 1
	}

	entries, _ := slice.map_entries(m)
	defer delete(entries)
	slice.sort_by(entries, sort_by_value)

	part1 := slice.reduce(entries[:3], 1, product)
	part2 := slice.reduce(entries[len(entries) - 3:], 1, product)
	return part1, part2
}

@(test)
test :: proc(t: ^testing.T) {
	example := #directory + "/../../assets/aoc26/day01/example.txt"
	input := #directory + "/../../assets/aoc26/day01/input.txt"

	e1, e2 := solve(example)
	testing.expect_value(t, e1, 186276)
	testing.expect_value(t, e2, 193050)

	p1, p2 := solve(input)
	testing.expect_value(t, p1, 112105312)
	testing.expect_value(t, p2, 142554384)
}
