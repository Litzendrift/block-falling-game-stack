function love.load()
    GameAreaStartPointX = 50
    GameAreaStartPointY = 50

    GameAreaTileMap = {}

    TileSize = 40
    TileFade1 = 2
    TileFade2 = 5

    GameAreaTileWidth = 10
    GameAreaTileHeight = 18
    
    GameAreaWidth = GameAreaTileWidth * TileSize
    GameAreaHeight = GameAreaTileHeight * TileSize

    UiAnchorStartPointX = GameAreaStartPointX + GameAreaWidth + 30
    UiAnchorStartPointY = GameAreaStartPointY + 200

    TileColors = {
        black = {
            69 / 255, 69 / 255, 69 / 255
        },
        blue = {
            primaryColor = {2 / 255, 60 / 255, 221 / 255},
            secondaryColor = {2 / 255, 47 / 255, 178 / 255},
            thirdColor = {2 / 255, 35 / 255, 137 / 255},
        },
        red = {
            221 / 255, 2 / 255, 5 / 255
        },
        yellow = {
            221 / 255, 203 / 255, 2 / 255
        },
    }

    local function initGameArea()
        for x = 0, GameAreaTileWidth - 1 do
            GameAreaTileMap[x] = {}

            for y = 0, GameAreaTileHeight - 1 do
                local tile = {
                    tileX = x,
                    tileY = y,
                    color = "blue",
                }
                tile.x = (tile.tileX) * TileSize + GameAreaStartPointX
                tile.y = (tile.tileY) * TileSize + GameAreaStartPointY
                
                GameAreaTileMap[x][y] = tile
            end
        end
    end

    function ResetGame()
        GameRunning = false

        GameScore = 0

        initGameArea()
    end

    ResetGame()

end

function love.update(dt)

end

function love.draw()

    local function drawTile(tile)
        local color = TileColors[tile.color]

        love.graphics.setColor(color.primaryColor)
        love.graphics.rectangle("fill", tile.x, tile.y, TileSize, TileSize)

        love.graphics.setColor(color.secondaryColor)
        love.graphics.rectangle("fill", tile.x + TileFade1, tile.y + TileFade1, TileSize - TileFade1 * 2, TileSize - TileFade1 * 2)
        love.graphics.setColor(color.thirdColor)
        love.graphics.rectangle("fill", tile.x + TileFade2, tile.y + TileFade2, TileSize - TileFade2 * 2, TileSize - TileFade2 * 2)
    end

    local function drawGameArea()
        for x = 0, (GameAreaTileWidth - 1) do
            for y = 0, (GameAreaTileHeight - 1) do
                drawTile(GameAreaTileMap[x][y])
            end
        end
    end

    drawGameArea()

    -- love.graphics.setColor({1, 1, 1, 1})
    -- love.graphics.points(GameAreaStartPointX, GameAreaStartPointY)
    -- love.graphics.rectangle("fill", GameAreaStartPointX, GameAreaStartPointY, GameAreaWidth, GameAreaHeight)

    love.graphics.setColor({1, 0, 0, 1})
    love.graphics.print("gello", UiAnchorStartPointX, UiAnchorStartPointY)
end