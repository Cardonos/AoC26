data = open("AoC26/inputs/in_1.txt") do f
    readlines(f) |> (s->parse.(Int64, s))
end

di = Dict{Int64, Any}()

for i in data
    if i in keys(di)
        di[i] += 1
    else
        di[i] = 1
    end
end
sorted_di = sort(collect(di), by = x -> x.second, rev = true)
# three most common
println(sorted_di[1][1]*sorted_di[2][1]*sorted_di[3][1])
# three least common
println(sorted_di[end][1]*sorted_di[end-1][1]*sorted_di[end-2][1])