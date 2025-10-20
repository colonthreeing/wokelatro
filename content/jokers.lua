SMODS.Atlas {
    key = "joker_none",
    path = "incomplete-2.png", --#2 is for jokers, #1 is for others
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "jokers_main",
    path = "jokers.png",
    px = 71,
    py = 95,
}

-- Estradiol
SMODS.Joker {
    key = "estradiol",
    pools = { ["wokelatro_jokers"] = true },
    pos = { x = 0, y = 0 },
    atlas = "jokers_main",
    cost = 7,
    rarity = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,

    calculate = function(self, card, context)
        if context.before and context.main_eval and not context.blueprint then
            local found = 0
            for _, scored_card in ipairs(context.scoring_hand) do
                if scored_card:is_face() then --and scored_card:num_genders() == 0 then
                    found = found + 1
                    -- assert(SMODS.change_base(scored_card, nil, "Queen"))
                    scored_card:add_sticker("woke_st_woman", true)

                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
            end
            if found > 0 then
                return {
                    message = "Transitioned!",
                    colour = G.C.GENDER
                }
            end
        end
    end,

    credits = {
        art = "colonthreeing",
        idea = "colonthreeing"
    }
}

-- Testosterone
SMODS.Joker {
    key = "testosterone",
    pools = { ["wokelatro_jokers"] = true },
    pos = { x = 0, y = 0 },
    atlas = "joker_none",
    cost = 7,
    rarity = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,

    calculate = function(self, card, context)
        if context.before and context.main_eval and not context.blueprint then
            local found = 0
            for _, scored_card in ipairs(context.scoring_hand) do
                if scored_card:is_face() then --and scored_card:num_genders() == 0 then
                    found = found + 1
                    -- assert(SMODS.change_base(scored_card, nil, "King"))
                    scored_card:add_sticker("woke_st_man", true)

                    G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))
                end
            end
            if found > 0 then
                return {
                    message = "Transitioned!",
                    colour = G.C.GENDER
                }
            end
        end
    end,

    credits = {
        idea = "three_6666"
    }
}

-- Genderfluid
SMODS.Joker {
    key = "genderfluid",
    pools = { ["wokelatro_jokers"] = true },
    pos = { x = 0, y = 0 },
    atlas = "joker_none",
    cost = 6,
    rarity = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { dollaridoos = 3 } },
    loc_vars = function(self, info_queue, card)
        local gender = G.GAME.current_round.woke_genderfluid_gender or "enby"
        return { vars = { card.ability.extra.dollaridoos, localize(gender, 'genders_singular') } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_gender(G.GAME.current_round.woke_genderfluid_gender) then
            print("[Wokelatro] found card")
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.dollaridoos
            return {
                dollars = card.ability.extra.dollaridoos,
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.dollar_buffer = 0
                            return true
                        end
                    }))
                end
            }
        end
    end,

    credits = {
        idea = "Existence_UwU"
    }
}

local function reset_genderfluid_gender()
    G.GAME.current_round.woke_genderfluid_gender =
        pseudorandom_element(G.WOKE.genders, pseudoseed("woke_genderfluid"))
end

SMODS.Joker {
    key = "boykisser",
    pools = { ["wokelatro_jokers"] = true },
    pos = { x = 0, y = 0 },
    atlas = "joker_none",
    cost = 4,
    rarity = 2,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = false,
    config = { extra = { mult_gain = 3, mult = 0 } },

    loc_vars = function(self, intro_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_gain } }
    end,

    calculate = function(self, card, context)
        if context.before and context.cardarea == G.play and context.no_blueprint then
            self.ability.mult = self.ability.mult + self.ability.mult_gain

            return {
                message = localize("k_boykisser_trigger")
            }
        end
    end
}




function SMODS.current_mod.reset_game_globals(run_start)
    reset_genderfluid_gender()
end
