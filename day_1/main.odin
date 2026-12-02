package main

import "core:fmt"
import "core:slice"
import "../input"

main :: proc() {
    fmt.println("Advent of Code - Day 1")

    numbers := input.input_to_int_array("input.txt")
    defer delete(numbers)

    if len(numbers) == 1 && numbers[0] == 0 {
        return
    }

    fmt.println("Numbers read:", len(numbers))

    counts := make(map[int]int)
    defer delete(counts)

    count_max := 0
    for number in numbers {
        counts[number] += 1
        if count_max <= counts[number] {
            count_max = counts[number]
        }
    }

    entries := slice.map_entries(counts) or_else panic("Allocation failed")
    defer delete(entries)

    slice.sort_by(entries, proc(i, j: slice.Map_Entry(int, int)) -> bool {
        return i.value > j.value
    })

    gcd_product := entries[0].key * entries[1].key * entries[2].key
    fmt.println("GCD Product:", gcd_product)

    n := len(entries)
    lcd_product := entries[n-1].key * entries[n-2].key * entries[n-3].key
    fmt.println("LCD product:", lcd_product)
}
