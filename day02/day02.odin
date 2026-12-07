package day02

import "core:container/priority_queue"
import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:testing"
import "core:unicode/utf8"

order :: []rune{'o', 'y', 'g', 'b', 'v', 'r'}
repeating :: []rune{'r', 'o', 'y', 'g', 'b', 'v'}
Repeat :: struct {
	pat:     []rune,
	current: int,
	total:   int,
}

next :: proc(r: ^Repeat) -> (v: rune, ok: bool) {
	v = r.pat[r.current]
	r.current = (r.current + 1) % len(r.pat)
	r.total += 1
	return v, true
}

sort_by :: proc(a, b: rune) -> bool {
	ia, _ab := slice.linear_search(order, a)
	ib, _bb := slice.linear_search(order, b)
	return ia > ib
}


solve :: proc(data: string) -> (int, int) {
	r1 := Repeat {
		pat     = repeating,
		current = 1,
		total   = 0,
	}

	data := strings.trim_space(data)
	for current in data {
		for next in next(&r1) {
			if current == next {
				break
			}
		}

	}


	runes, _ := utf8.string_to_runes(data)
	defer delete(runes)
	slice.sort_by(runes, sort_by)

	r2 := Repeat {
		pat     = repeating,
		current = 1,
		total   = 0,
	}

	for current in runes {
		for next in next(&r2) {
			if current == next {
				break
			}
		}

	}

	return r1.total, r2.total
}

@(test)
test :: proc(t: ^testing.T) {
	data, _ := os.read_entire_file("./day02/input.txt", context.allocator)
	defer delete(data)

	p1, p2 := solve(string(data))
	testing.expect_value(t, p1, 3963)
	testing.expect_value(t, p2, 6427)

}
