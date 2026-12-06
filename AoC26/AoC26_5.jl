data = open("AoC26/inputs/in_5.txt") do f
    readlines(f)
end

instruction_set = split(data[1], " ")

function i_append(n1, n2)
    if  n1 == 0
        return n2
    end
    return parse(Int,(string(n1)*string(n2)))
end

function i_mult(n1, n2)
    return n1*n2
end

function i_div(n1,n2)
    return floor(Int, n1/n2)
end

function i_repl(n1, n2_old, n2_new)
    return (parse(Int, replace(string(n1), string(n2_old) => string(n2_new))))
end

function i_oct(n1)
    return parse(Int, string(n1, base=8))
end

function i_bksp(n1)
    if n1 < 10
        return 0
    end
    return parse(Int, chop(string(n1)))
end

function return_func(name, n1)
    if length(name) > 5 
        if name[2] == 'b'
            return i_bksp(n1)
        end
        return i_repl(n1, parse(Int, name[2]), parse(Int, name[end-1]))
    end
    if name == "[oct]"
        return i_oct(n1)
    end
    if length(name) > 3
        if name[2] == '*'
            return i_mult(n1, parse(Int, name[3]))
        end
        return i_div(n1, parse(Int, name[3]))
    end
    return i_append(n1, parse(Int, name[2]))
end

reachable_numbers = Dict{Int, Int}()
reachable_numbers[0] = 1
for i in 1:3
    reachable = copy(reachable_numbers)
    for val in keys(reachable)
        for instruction in instruction_set
            new = return_func(instruction, val)
            reachable_numbers[new] = get(reachable_numbers, val, 0) +1
        end
    end
end

println(sum(keys(reachable_numbers)))

# part 2

full_reachable = Dict{Int, Int}()
full_reachable[0] = 1
changed = true
while changed
    global changed
    _full_reachable = copy(full_reachable)
    keys_before = keys(_full_reachable)
    for val in keys(_full_reachable)
        for instruction in instruction_set
            new = return_func(instruction, val)
            if length(string(new)) < 5
                full_reachable[new] = get(full_reachable, val, 0) +1
            end
        end
    end
    keys_after = keys(full_reachable)
    if length(keys_before) == length(keys_after)
        changed = false
    end
end
print(sum(keys(full_reachable)))
