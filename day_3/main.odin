package main

import "core:fmt"
import "../input"

main :: proc() {
    fmt.println("Advent of Code 2026 - Day 3")

    arr := input.input_multiline_to_2d_char_array("input.txt")
    defer {
        for row in arr {
            delete(row)
        }
        delete(arr)
    }

    squares := 0
    height := len(arr)
    width := len(arr[0])

    for row, y in arr {
        for item, x in row {
           if item != '#' {
               continue
           }

            for n := 1;
                x + n < width && y + n < height;
                n += 1
            {
                if arr[y][x+n] == '#' &&
                   arr[y+n][x] == '#' &&
                   arr[y+n][x+n] == '#'
                {
                    squares += 1
                }
            }
        }
    }

    fmt.printfln("non-rotated squares: %d", squares)

    squares = 0
    for row, y in arr {
        for item, x in row {
            if item != '#' {
                continue
            }

            for dx := 1;
                x + dx < width && y + dx < height;
                dx += 1
            {
                for dy := 0;
                dy <= x && y + dx + dy < height;
                dy += 1
                {
                    if arr[y+dy][x+dx] == '#' &&
                       arr[y+dx+dy][x-dy+dx] == '#' &&
                       arr[y+dx][x-dy] == '#'
                    {
                        squares += 1
                    }
                }
            }
        }
    }

    fmt.printfln("rotated squares: %d", squares)

}
