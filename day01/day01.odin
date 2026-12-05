package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

main :: proc() {
	data, _ := os.read_entire_file("./day01/example.txt", context.allocator)
	defer delete(data)

	m := make(map[int]int)
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		value, _ := strconv.parse_int(line)


		m[value] += 1
	}

	keys, _ := slice.map_entries(m)
	defer delete(keys)

	slice.sort_by(keys, proc(i, j: slice.Map_Entry(int, int)) -> bool {return i.value > j.value})

	part1: int = 1

	for k in keys[0:3] {
		fmt.println(k)
		part1 *= k.key
	}

	part2: int = 1

	for k in keys[len(keys) - 3:] {
		part2 = part2 * k.key

	}

	assert(186276 == part1)
	assert(193050 == part2)
}
