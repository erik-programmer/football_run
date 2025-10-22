local function print_number(n)
    if n < 5 then
        io.write("\27[41;1;39m" .. " " .. n .. " " .. "\27[0m") -- red
    end
    if n > 6 then
        io.write("\27[42;1;39m" .. " " .. n .. " " .. "\27[0m") -- grün
    end
    if n > 4 and n < 7 then
        io.write("\27[43;1;39m" .. " " .. n .. " " .. "\27[0m") -- gelb
    end
end

local function print_number2(n)
    if n < 10 then
        io.write("\27[41;1;39m" .. " " .. string.format("%2d", n) .. " " .. "\27[0m") -- red
    end
    if n > 18 then
        io.write("\27[42;1;39m" .. " " .. string.format("%2d", n) .. " " .. "\27[0m") -- grün
    end
    if n > 9 and n < 19 then
        io.write("\27[43;1;39m" .. " " .. string.format("%2d", n) .. " " .. "\27[0m") -- gelb
    end
end

local function print_players(players)
    for i = 1, #players do
        local sum = 0
        io.write(string.format("%20s", players[i].name), " ")
        for i2 = 1, #players[i].points do
            print_number(players[i].points[i2])
            sum = sum + players[i].points[i2]
        end
        io.write(" ", sum)
        print()
    end
end

local function round(players, n)
    print("Round", n)
    for i = 1, #players do
        table.insert(players[i].points, math.random(0, 9))
    end
end

local function get_player_points(p)
    local sum = 0
    for i = 1, #p.points do
        sum = sum + p.points[i]
    end
    return sum
end


local function is_game_finished(players)
    for i = 1, #players do
        local sum = get_player_points(players[i])
        if sum > 100 then
            return true
        end
    end
    return false
end



local function compare(p1, p2)
    local sum = get_player_points(p1)
    local sum2 = get_player_points(p2)
    return sum > sum2
end


local function print_teams(teams, rn)
    print()
    for i = 1, #teams do
        local sum = 0
        io.write(teams[i].name, " ")
        for i2 = 1, rn do
            local sum2 = 0
            for ip = 1, #teams[i].players do
                sum = sum + teams[i].players[ip].points[i2]
                sum2 = sum2 + teams[i].players[ip].points[i2]
            end
            print_number2(sum2)
        end
        print(" " .. sum)
    end
end

local function compare_teams(t1, t2)
    local sum = 0
    for i2 = 1, #t1.players do
        for ip = 1, #t1.players[i2].points do
            sum = sum + t1.players[i2].points[ip]
        end
    end
    local sum2 = 0
    for i2 = 1, #t2.players do
        for ip = 1, #t2.players[i2].points do
            sum2 = sum2 + t2.players[i2].points[ip]
        end
    end
    return sum > sum2
end

-- START --
local players = {
    { name = "Vinicius Jr",        points = {} }, -- 1 Real Madrid
    { name = "Robert Lewandowski", points = {} }, -- 2 Barcelona
    { name = "Harry Kane",         points = {} }, -- 3 Bayern

    { name = "Jude Bellingham",    points = {} }, -- 4 Real Madrid
    { name = "Pedri",              points = {} }, -- 5 Barcelona
    { name = "Jamal Musiala",      points = {} }, -- 6 Bayern

    { name = "Rodrygo",            points = {} }, -- 7 Real Madrid
    { name = "Lamine Yamal",       points = {} }, -- 8 Barcelona
    { name = "Joshua Kimmich",     points = {} }, -- 9 Bayern
}

local teams = {
    { name = "Real Madrid", players = { players[1], players[4], players[7] } },
    { name = "Barcelona",   players = { players[2], players[5], players[8] } },
    { name = "Bayern",      players = { players[3], players[6], players[9] } }
}

local rn = 1



while true do
    round(players, rn)
    table.sort(players, compare)
    print_players(players)
    table.sort(teams, compare_teams)
    print_teams(teams, rn)
    rn = rn + 1
    if is_game_finished(players) then
        return
    end
    print("Press enter for next round")
    io.read()
end
