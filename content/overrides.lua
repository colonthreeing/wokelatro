function Card:is_man()
    return self:get_id() == 13 or self.ability.woke_st_man
end

function Card:is_woman()
    return self:get_id() == 12 or self.ability.woke_st_woman
end

function Card:is_enby()
    -- jacks are nonbinary in this mod
    -- deal with it
    return self:get_id() == 11 or self.ability.woke_st_enby
end

function Card:is_gender(gender)
    if gender == "enby" then return self:is_enby() end
    if gender == "woman" then return self:is_woman() end
    if gender == "man" then return self:is_man() end

    print("[Wokelatro] Unknown gender '" .. gender .. "' (via Card:is_gender())")
end

function Card:num_genders()
    -- bigender peeps
    return (self:is_man() and 1 or 0) + (self:is_woman() and 1 or 0) + (self:is_enby() and 1 or 0)
end
