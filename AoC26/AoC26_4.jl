data = open("AoC26/inputs/in_4.txt") do f
    readlines(f)
end

barcodes = []
for line in data
    global barcodes
    split_line = split(line, "")
    push!(barcodes, split_line)
end

function find_longest_matching_substring(code)
    sum_of_instructs = 0
    for substring_len in 1:length(code)
        a = collect(Iterators.partition(code, substring_len))
        fittin_sub_len = true
        for position in 1:length(a[1])
            found_chars = Dict{String, Int}()
            for block in a
                if position < length(block)+1
                    found_chars[block[position]] = get(found_chars, block[position], 0) + 1
                    end
                delete!(found_chars, "?")
                if length(keys(found_chars)) >= 2
                    fittin_sub_len = false
                    break
                    end
                end
            if fittin_sub_len == false
                break
                end
            end
        if fittin_sub_len == true
            sum_of_instructs += substring_len
            break
            end
        end
    return sum_of_instructs
end

# Part 1
sum_of_instructs = 0
for code in barcodes
    global sum_of_instructs
    sum_of_instructs += find_longest_matching_substring(code)
end
println(sum_of_instructs)

# Part 2, remove newlines
full_code = ""
for segment in data
    global full_code
    full_code = full_code * segment
end
full_code = split(full_code, "")
println(find_longest_matching_substring(full_code))
