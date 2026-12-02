data = open("AoC26/inputs/in_2.txt") do f
    readlines(f)
end
program = split(data[1], "")
tape = split("roygbv", "")
pointer = 1
distance = 0

for instruction in program
    global pointer, distance
    target_position = findfirst(x->x==instruction, tape)
    distance += mod1(target_position - pointer, length(tape))
    pointer = target_position    
end

println(distance)

# Part 2
pointer = 1
distance = 0

remaining = Dict{String, Int}()
for s in program
    remaining[s] = get(remaining, s, 0) + 1
end

for instruction in program
    global pointer, distance
    for step in 0:length(tape)-1
        target = mod1(pointer - step, length(tape))
        if get(remaining, tape[target], 0) > 0
            remaining[tape[target]] -= 1
            distance += mod1(target - pointer, length(tape))
            pointer = target
            break
        end
    end
end

println(distance)