-- G.C.GENDER = HEX 'ac8fea'
-- G.ARGS.LOC_COLOURS.GENDER = G.C.GENDER

local function register_colour(name, hex)
    local colour = HEX(hex)
    G.C[name] = colour
    G.ARGS.LOC_COLOURS[string.lower(name)] = colour
end

register_colour("W_GENDER", 'ac8fea')
