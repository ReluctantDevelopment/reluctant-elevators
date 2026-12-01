return {
    -- 'nui' for the elevator panel, 'context' for the ox_lib menu
    menu = 'nui',

    -- 'textui' for press E, 'target' for ox_target
    interact = 'textui',

    -- how close you need to be to use an elevator
    distance = 1.5,

    -- time in ms the screen stays black while travelling
    travelTime = 1500,

    -- play the elevator sound on travel
    sound = true,
    volume = 0.4,

    -- command that copies your position as a vec4, set to false to disable
    coordsCommand = 'elevatorcoords',

    text = {
        prompt = '[E] Use Elevator',
        target = 'Use Elevator',
        current = 'Current Floor',
        copied = 'Coords copied to clipboard',
    },

    elevators = {
        {
            name = 'Medical Department',
            floors = {
                -- button = text on the keypad button (optional, numbers floors from the bottom if missing)
                -- coords = where you arrive, interact = where the button is (optional, uses coords if missing)
                { button = '8', label = 'Eighth Floor', description = 'Management & Conference Rooms', coords = vec4(-1829.3250, -336.9168, 84.0602, 143.8193), interact = vec3(-1827.6355, -336.3678, 84.0590) },
                { button = '2', label = 'Second Floor', description = 'Helipad & Offices', coords = vec4(-1835.7006, -339.2256, 58.1577, 142.9318), interact = vec3(-1834.0868, -338.9583, 58.1577) },
                { button = '1', label = 'First Floor', description = 'Treatment Rooms', coords = vec4(-1836.7583, -336.9813, 53.7801, 140.1876), interact = vec3(-1835.0479, -336.8818, 53.7801) },
                { button = 'G', label = 'Ground Floor', description = 'Main Entrance', coords = vec4(-1843.4381, -342.1761, 49.4526, 140.3787), interact = vec3(-1841.7339, -341.6407, 49.4529) },
            }
        },
        {
            name = 'Fleeca Office',
            floors = {
                { button = 'PH', label = 'Penthouse', description = 'Executive Floor', coords = vec4(-1031.5542, -438.0396, 72.4611, 301.7199) },
                { button = '1', label = 'Offices', description = 'Floor 1', coords = vec4(-1031.7924, -437.5609, 63.8613, 298.9546) },
                { button = 'L', label = 'Lobby', description = 'Main Entrance', coords = vec4(-1034.9430, -431.2753, 39.6160, 301.7117) },
            }
        },
    }
}
