package input

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"

input_to_int_array :: proc(filepath: string) -> [dynamic]int
{
    arr: [dynamic]int
    data, err := os.read_entire_file(filepath, context.allocator)
    if err != nil {
        fmt.println("Failed to read file")
        append(&arr, 0)
        return arr
    }

    defer delete(data)
    it := string(data)

    for line in strings.split_lines_iterator(&it)
    {
        num, ok := strconv.parse_int(line, 10, nil)
        if ok {
            append(&arr, num)
        }
        else {
            fmt.println("Line: ",line," failed to parse")
        }
    }
    
    return arr
}
