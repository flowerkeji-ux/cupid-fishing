math.randomseed(os.time())

local cloudSize = 5
local fishSize = 3
local score = 0

local clouds = {
    { x = -200, y = 30, speed = 45 },
    { x = 180,  y = 75, speed = 35 },
    { x = 520,  y = 45, speed = 55 }
}

local characterPos = {
    x = 400,
    y = 240,
    scale = 5
}

local fishTypes = {}
local fishes = {}

local function loadAssets()
    cloud = love.graphics.newImage("sprites/clouds.png")
    cloud:setFilter("nearest", "nearest")

 character = love.graphics.newImage("sprites/character.png")
    character:setFilter("nearest", "nearest")

 fishingLineRest = love.graphics.newImage("sprites/FishingLineRest.png")
fishingLineRest:setFilter("nearest", "nearest")


 fishingLineUse = love.graphics.newImage("sprites/FishingLineUse.png")
fishingLineUse:setFilter("nearest", "nearest")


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

    fishTypes = {
        gold  = { name = "Gold Fish",  points = 30, image = goldFish },
        green = { name = "Green Fish", points = 10, image = greenFish },
        blue  = { name = "Blue Fish",  points = 10, image = blueFish }
    }

    fishes = {
        { x = -200, y = 340 + math.random(-40, 140), speed = 349,  kind = fishTypes.green },
        { x = 180,  y = 340 + math.random(-40, 140), speed = 413,  kind = fishTypes.blue },
        { x = 520,  y = 340 + math.random(-40, 140), speed = 600, kind = fishTypes.gold }
    }
end

function loadBackground()
    love.graphics.clear(0.53, 0.81, 0.98)
    love.graphics.setColor(0.02, 0.4, 1)
    love.graphics.rectangle("fill", 0, 320, 800, 280)

    love.graphics.setColor(0.32, 0.78, 0.44)
    love.graphics.rectangle("fill", 0, 290, 800, 120)
end


local box = {
    x = 390,
    y = 400,
    w = 30,
    h = 180
}

local function isFishInBox(f, box)
    local fw = f.kind.image:getWidth() * fishSize
    local fh = f.kind.image:getHeight() * fishSize
    return f.x < box.x + box.w
        and f.x + fw > box.x
        and f.y < box.y + box.h
        and f.y + fh > box.y
end

local usingLine = false
local lineTimer = 0
local coolDown = 0
local roundTime = 30
local timeLeft = roundTime
local roundEnded = false


local function resetRound()
    score = 0
    timeLeft = roundTime
    roundEnded = false
    usingLine = false
    lineTimer = 0
    coolDown = 0

    local screenWidth = love.graphics.getWidth()
    fishes = {
        { x = -200, y = 340 + math.random(-40, 140), speed = 349, kind = fishTypes.green },
        { x = 180,  y = 340 + math.random(-40, 140), speed = 413, kind = fishTypes.blue },
        { x = screenWidth * 0.65, y = 340 + math.random(-40, 140), speed = 600, kind = fishTypes.gold }
    }
end
local fishingBoxVisible = false

function love.keypressed(key)

if key == "r" and roundEnded then
    resetRound()
    return
end
if key == "b" then
    fishingBoxVisible = not fishingBoxVisible
end


    if key == "space" and coolDown <= 0 and not roundEnded then
        usingLine = true
        lineTimer = 0.35
    coolDown = 0.7

    local screenWidth = love.graphics.getWidth()
        for _, f in ipairs(fishes) do
            if isFishInBox(f, box) then
                score = score + f.kind.points
                local fw = f.kind.image:getWidth() * fishSize

        f.x = screenWidth
        f.y = 340 + math.random(40, 140)

            end
        end
    end
end



function love.update(dt)

if not roundEnded then
    timeLeft = timeLeft - dt
    if timeLeft <= 0 then
        timeLeft = 0
        roundEnded = true
    end
end

    local screenWidth = love.graphics.getWidth()
    local scaledCloudWidth = cloud:getWidth() * cloudSize
if lineTimer > 0 then
    lineTimer =  lineTimer - dt
    if lineTimer <= 0 then
      usingLine = false
    end
end

if coolDown > 0 then
    coolDown = coolDown - dt
    if coolDown < 0 then
        coolDown = 0
    end
end
    if coolDown > 0 then
    coolDown = coolDown - dt
    if coolDown < 0 then
        coolDown = 0
    end
end


    for _, cloudz in ipairs(clouds) do
        cloudz.x = cloudz.x + cloudz.speed * dt
        if cloudz.x > screenWidth then
            cloudz.x = -scaledCloudWidth
        end
    end
for _, f in ipairs(fishes) do
        local scaledFishWidth = f.kind.image:getWidth() * fishSize
        f.x = f.x - f.speed * dt
        if f.x < -scaledFishWidth then
            f.x = screenWidth
            f.y = 340 + math.random(40, 140)
        end
    end
end


function love.draw()
    loadBackground()

if fishingBoxVisible then
    love.graphics.setColor(1, 0.4, 0.75, 1)
    love.graphics.rectangle("line", box.x, box.y, box.w, box.h)
end
love.graphics.setColor(1, 1, 1)


  local hudFont = love.graphics.newFont(24)
local bannerFont = love.graphics.newFont(48)
  love.graphics.setFont(hudFont)


  love.graphics.setColor(1, 1, 1, 0.5)
    love.graphics.rectangle("fill", 16, 16, 190, 44, 8, 8)
    love.graphics.setColor(1, 0.5, 0.8, 1)
    love.graphics.print("SCORE: " .. score, 28, 24)

    love.graphics.setColor(1, 1, 1, 0.5)

love.graphics.rectangle("fill", 614, 16, 170, 44, 8, 8)
      love.graphics.setColor(1, 0.5, 0.8, 1)

love.graphics.print("TIME: " .. math.ceil(timeLeft), 628, 24)

  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(character, characterPos.x, characterPos.y, 0, characterPos.scale, characterPos.scale)

if usingLine and fishingLineUse then
    love.graphics.draw(fishingLineUse, 380, 330, 0, 4, 4)
else
    love.graphics.draw(fishingLineRest, 380, 300, 0, 4, 4)
end

  love.graphics.setColor(1, 1, 1)
    for _, cloudz in ipairs(clouds) do
        love.graphics.draw(cloud, cloudz.x, cloudz.y, 0, cloudSize, cloudSize)
    end
    love.graphics.setColor(1, 1, 1)
    for _, f in ipairs(fishes) do
        love.graphics.draw(f.kind.image, f.x, f.y, 0, fishSize, fishSize)

  if roundEnded then
        love.graphics.setColor(1, 1, 1, 0.52)
        love.graphics.rectangle("fill", 180, 185, 440, 185, 14, 14)

        love.graphics.setColor(1, 0.3, 0.9, 1)
        love.graphics.setFont(bannerFont)
        love.graphics.printf("ROUND OVER", 180, 205, 440, "center")

        love.graphics.setColor(0.6, 0.7, 1, 1)
        love.graphics.setFont(hudFont)
        love.graphics.printf("Final Score: " .. score, 180, 272, 440, "center")

        love.graphics.setColor(0.3, 0.9, 1, 1)
        love.graphics.printf("Press R to restart", 180, 315, 440, "center")
    end

  end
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
