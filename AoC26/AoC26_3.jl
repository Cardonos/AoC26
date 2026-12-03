data = open("AoC26/inputs/in_3.txt") do f
    readlines(f)
end

forest = []

for line in data
    split_line = split(line, "")
    global forest
    if forest == []
        forest = split_line
    else
        forest = cat(forest, split_line, dims=2)
    end
end

function checktree(_forest, tree1, tree2, _row, _distance)
    is_square = false
    if _distance > 0
        if checkbounds(Bool, _forest, _row + _distance, tree2)
            if forest[_row + _distance, tree1] == "#" && forest[_row + _distance, tree2] == "#"
                is_square = true
            end
        end
    end
    return is_square
end


square = 0
for row in 1:forest.size[1]
    global square
    curr_row = forest[row,:]
    trees_in_row = findall(x->x=="#", curr_row)
    for tree in trees_in_row
        for snd_tree in trees_in_row
            distance = snd_tree - tree
            if checktree(forest, tree, snd_tree, row, distance)
                square += 1
            end
        end

    end

end
println("Number of non-roated squares is ", square)

# Part 2, Squares can be rotated now

function checktree_rot(_forest)
    pts = findall(x->x=="#", _forest) 
    rot_squares = 0
    for p in pts, q in pts
        p == q && continue # skip if it is the point itself
        dx = q[1] - p[1]
        dy = q[2] - p[2]
        # rotate edge vector 90°: (dx, dy) -> (-dy, dx)
        p3 = CartesianIndex(p[1] - dy, p[2] + dx)
        q3 = CartesianIndex(q[1] - dy, q[2] + dx)
        if checkbounds(Bool, _forest, p3) && checkbounds(Bool, _forest, q3) # assure the points are in the array bounds
            if _forest[p3] == "#" && _forest[q3] == "#" # check whether the points are trees
                rot_squares += 1
            end
        end
    end
    return rot_squares ÷ 4
end

rot_squares = checktree_rot(forest)

print("Number of roated squares is ", rot_squares)