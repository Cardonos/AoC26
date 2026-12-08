data =  open("AoC26/inputs/in_8.txt") do f
    readlines(f)
end

seed = ""
P_start = 0
P_len = 0

for i in 1:3
    global seed, P_start, P_len
    if i == 1
        seed = split(data[i], ": ")[2]
    elseif i == 2
        P_start =  parse(Int, split(data[i], ": ")[2])
    else
        P_len =  parse(Int, split(data[i], ": ")[2])
    end
end

function extend_password(old_pw, step)
    return old_pw * reverse(old_pw[step:(step*2-1)])
end

pw = seed
i = 1
while length(pw) < P_start + P_len
    global pw, i
    pw = extend_password(pw, i)
    i += 1
end
println(pw[P_start:P_start+P_len-1])

# part 2
# evil, i dont have 100Tb Ram