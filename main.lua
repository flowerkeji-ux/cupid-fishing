math.randomseed(os.time())


local function pickCatch()

end

local function loadAssets()

goldFish = love.graphics.newImage("sprites/GoldFish.png")
goldFish:setFilter("nearest", "nearest")

greenFish = love.graphics.newImage("sprites/GreenFish.png")
greenFish:setFilter("nearest", "nearest")

blueFish = love.graphics.newImage("sprites/BlueFish.png")
blueFish:setFilter("nearest", "nearest")
catches = {
  { name = "Gold Fish", points = 30, image = goldFish },
   { name = "Green Fish", points = 10, image = greenFish },
   { name = "Blue Fish", points = 10, image = blueFish }
}
end


function loadBackground()

    love.graphics.clear(0.53, 0.81, 0.98)


     love.graphics.setColor(0.02, 0.4, 1)
    love.graphics.rectangle("fill", 0, 320, 800, 280)


  love.graphics.setColor(0.32, 0.78, 0.44)
    love.graphics.rectangle("fill", 0, 290, 800, 120)


end

function love.draw()
    loadBackground()
end

function love.load()
    loadAssets()
end

local function wait(seconds)
    local stop = os.clock() + seconds
    while os.clock() < stop_time do
    end
end


local function pickCatch()
    local total = 0
    for _, item in ipairs(catches) do
        total = total + item.points
    end

    local roll = math.random(1, total)

end


