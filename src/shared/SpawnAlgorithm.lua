local SpawnAlgorithm = {}

function SpawnAlgorithm.GenerateBoard(rows, cols, colors)
    local board = {}

    for r = 1, rows do
        board[r] = {}
        for c = 1, cols do
            board[r][c] = colors[math.random(1, #colors)]
        end
    end

    return board
end

return SpawnAlgorithm
