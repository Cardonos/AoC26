using Graphs

data = open("AoC26/inputs/in_6.txt") do f
    readlines(f)
end

# two  dictionaries for mapping. lights is lamp -> cable mapping, lamps is id -> lamp mapping
lights = Dict{Int, String}()
lamps = Dict{Int, Int}()

all_lamps = []

for line in data
    light = split(line, "-")
    lights[parse(Int, light[1])] = light[2]
    push!(all_lamps, parse(Int,light[1]))
    for cable in split(light[2], ",")
        push!(all_lamps, parse(Int,cable))
    end
end

# generate a unique ID for every lamp
all_lamps = collect(Set{Int}(all_lamps))
for i in 1:length(all_lamps)
    lamps[all_lamps[i]] = i
end


# Generate a graph of all the lamps with their cable connections
G = Graph(length(keys(lamps)))
for node in keys(lights)
    for edge in split(lights[node], ",")
        add_edge!(G, lamps[node], lamps[parse(Int, edge)])
    end
end
# Center of the graph, re-map the center ID to the original ID
println(center(G))
println(all_lamps[center(G)[1]])

# Part 2
coordinate_ID_1 = [47, 30]
coordinate_ID_2 = [29, 59]
coordinate_ID_3 = [56, 39]

