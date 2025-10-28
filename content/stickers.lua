SMODS.Atlas({
	key = "stickers",
	path = "stickers.png",
	px = 71,
	py = 95,
})

WOKELATRO.genders = {
    "enby",
    "woman",
    "man"
}

for k,v in ipairs(WOKELATRO.genders) do
    SMODS.Sticker({
    	key = "st_" .. v,
    	atlas = "stickers",
    	pos = { x = k - 1, y = 0},
    	badge_colour = G.C.RED,
    })
end
