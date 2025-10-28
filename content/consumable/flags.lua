SMODS.Atlas {
    key = "flags",
    path = "flags.png",
    px = 71,
    py = 95,
}

SMODS.Consumable {
    key = "bisexual",
    set = "woke_Flag",
    pos = { x = 0, y = 0 },
    atlas = "flags",
    unlocked = true,
    discovered = true,

    can_use = function(self, card)
        return G.jokers and #G.jokers.cards >= 2
    end
}
