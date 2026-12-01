local config = require 'config'

local activeElevator
local menuOpen = false
local busy = false

local function closeMenu()
    if not menuOpen then return end
    menuOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

local function travel(elevator, index)
    local floor = elevator.floors[index]
    if busy or not floor then return end
    busy = true

    closeMenu()

    if config.sound then
        SendNUIMessage({ action = 'sound', volume = config.volume })
    end

    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do Wait(0) end

    local ped = cache.ped
    local coords = floor.coords

    FreezeEntityPosition(ped, true)
    RequestCollisionAtCoord(coords.x, coords.y, coords.z)
    SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, false)
    if type(coords) == 'vector4' then SetEntityHeading(ped, coords.w) end

    local timeout = GetGameTimer() + 5000
    while not HasCollisionLoadedAroundEntity(ped) and GetGameTimer() < timeout do Wait(0) end

    Wait(config.travelTime)
    FreezeEntityPosition(ped, false)
    DoScreenFadeIn(500)

    busy = false
end

local function openMenu(elevator, current)
    if busy or cache.vehicle then return end
    activeElevator = elevator

    if config.menu == 'nui' then
        local floors = {}
        for i, floor in ipairs(elevator.floors) do
            floors[i] = {
                label = floor.label,
                description = floor.description,
                button = floor.button or tostring(#elevator.floors - i + 1),
            }
        end

        menuOpen = true
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = 'open',
            title = elevator.name,
            current = current,
            currentText = config.text.current,
            floors = floors,
        })
        return
    end

    local options = {}
    for i, floor in ipairs(elevator.floors) do
        local here = i == current
        options[i] = {
            title = floor.label,
            description = here and config.text.current or floor.description,
            icon = here and 'location-dot' or 'elevator',
            disabled = here,
            onSelect = function() travel(elevator, i) end,
        }
    end

    lib.registerContext({ id = 'reluctant_elevator', title = elevator.name, options = options })
    lib.showContext('reluctant_elevator')
end

RegisterNUICallback('select', function(data, cb)
    cb(1)
    if activeElevator then travel(activeElevator, tonumber(data.floor)) end
end)

RegisterNUICallback('close', function(_, cb)
    cb(1)
    closeMenu()
end)

local useTarget = config.interact == 'target' and GetResourceState('ox_target') == 'started'

for e, elevator in ipairs(config.elevators) do
    for i, floor in ipairs(elevator.floors) do
        local pos = floor.interact or floor.coords
        local coords = vec3(pos.x, pos.y, pos.z)

        if useTarget then
            exports.ox_target:addSphereZone({
                coords = coords,
                radius = config.distance,
                options = {
                    {
                        name = ('reluctant_elevator_%s_%s'):format(e, i),
                        label = config.text.target,
                        icon = 'fa-solid fa-elevator',
                        onSelect = function() openMenu(elevator, i) end,
                    }
                }
            })
        else
            lib.points.new({
                coords = coords,
                distance = config.distance,
                onEnter = function()
                    lib.showTextUI(config.text.prompt, { icon = 'elevator' })
                end,
                onExit = function()
                    lib.hideTextUI()
                end,
                nearby = function()
                    if IsControlJustReleased(0, 38) and not menuOpen then
                        openMenu(elevator, i)
                    end
                end,
            })
        end
    end
end

if config.coordsCommand then
    RegisterCommand(config.coordsCommand, function()
        local c = GetEntityCoords(cache.ped)
        lib.setClipboard(('vec4(%.4f, %.4f, %.4f, %.4f)'):format(c.x, c.y, c.z, GetEntityHeading(cache.ped)))
        lib.notify({ description = config.text.copied, type = 'success' })
    end, false)
end

AddEventHandler('onResourceStop', function(resource)
    if resource ~= cache.resource then return end
    closeMenu()
    lib.hideTextUI()
    if busy then
        FreezeEntityPosition(cache.ped, false)
        DoScreenFadeIn(0)
    end
end)
