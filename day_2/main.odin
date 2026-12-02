package main

import "core:fmt"
import "core:sort"
import "../input"

main :: proc() {
    fmt.println("Advent of Code 2026 - Day 2")

    arr := input.input_colors_to_char_array("input.txt")
    defer delete(arr)

    last: u8 = 'r'
    roygbv: [12]u8 = [12]u8{'r', 'o', 'y', 'g', 'b', 'v', 'r', 'o', 'y', 'g', 'b', 'v'}

    total := 0
    for color in arr {
        index := find_first_index(roygbv, last)
        total += find_match_len(roygbv, index, color)
        last = color
    }

    fmt.println("Total initial program: ", total)

    counts := make(map[u8]int)
    defer delete(counts)

    for color in arr {
        counts[color] += 1
    }

    total_count := 0
    for color, count in counts {
        fmt.printfln("%c : %d", color, count)
        total_count += count
    }

    current: u8 = 'r'
    furthest_total := 0

    for i := 0; i < total_count; i += 1
    {
        index := find_first_index(roygbv, current)

        furthest := 0
        candidate: u8 = 0

        for color, count in counts {
            if count <= 0 {
                continue
            }

            disance := find_match_len(roygbv, index, color)
            if disance > furthest {
                furthest = disance
                candidate = color
            }
        }

        counts[candidate] -= 1
        current = candidate
        furthest_total += furthest
    }

    fmt.println(furthest_total)
}

find_first_index :: proc(arr: [12]u8, char: u8) -> int
{
    first_index := 0

    for color, index in arr {
        if color == char {
            first_index = index
            return first_index
        }
    }

    return first_index
}

find_match_len :: proc(arr: [12]u8, first_index: int, char: u8) -> int
{
    for i := first_index + 1; i < len(arr); i += 1
    {
        if arr[i] == char
        {
            result := i - first_index
            return result
        }
    }
    return 0
}
