return {
    descriptions = {
        Back={},
        Blind={},
        Edition={},
        Enhanced={},
        Joker={
            j_woke_estradiol = {
                name = "Estradiol",
                text = {
                    "All scored {C:attention}face cards{}",
                    "become {C:w_gender}Women{}.",
                }
            },
            j_woke_testosterone = {
                name = "Testosterone",
                text = {
                    "All scored {C:attention}face cards{}",
                    "become {C:w_gender}Men{}.",
                }
            },


            j_woke_genderfluid = {
                name = "Genderfluid",
                text = {
                    "Each played card that",
                    "is {C:w_gender}#2#{} gives",
                    "{C:gold}$#1#{} when scored,",
                    "{s:0.8}gender changes at end of round{}"
                }
            },

            j_woke_boykisser = {
                name = "Boykisser",
                text = {
                    "Gains {C:red}+#2#{} Mult if played hand",
                    "contains {C:attention}at least 2{} {C:w_gender}Man{} cards.",
                    "(Currently giving {C:mult}+#1#{} Mult)",
                    "{s:0.8}Resets if played hand is a {C:attention,s:0.8}Straight{}"
                }
            },

            j_woke_yuri = {
                name = "Yuri",
                text = {
                    "If played hand is a {C:attention}Pair{}",
                    "of {C:w_gender}Women{}, destroy all other",
                    "cards in the played hand."
                }
            },

            j_woke_uwu_self_insert = {
                name = "Self-Insert",
                text = {
                    "This joker gains {X:mult,C:white}X#2#{} Mult",
                    "for each {C:discard}Discard{} remaining",
                    "at the end of the round.",
                    "{s:0.8}Currently giving {s:0.8,X:mult,C:white}X#1#{}",
                    "{s:0.8}Hey look it's Existence{}"
                }
            }
        },
        Other={
            woke_st_enby = {
                name = "Nonbinary",
                text = {
                    "the extra-woke gender",
                    "of many people who exist"
                }
            },
            woke_st_woman = {
                name = "Woman",
                text = {
                    "the gender of many people",
                    "who exist"
                }
            },
            woke_st_man = {
                name = "Man",
                text = {
                    "the gender of many people",
                    "who exist"
                }
            }
        },
        Planet={},
        Spectral={},
        Stake={},
        Tag={},
        Tarot={},
        Voucher={},
    },
    misc = {
        achievement_descriptions={},
        achievement_names={},
        blind_states={},
        challenge_names={},
        collabs={},
        dictionary={
            k_wokelatro_flag_name = "Flags",
            k_boykisser_trigger = "Mwah!",
            k_boykisser_reset = "NOO!"
        },
        high_scores={},
        labels={
            woke_st_enby = "Nonbinary",
            woke_st_woman = "Woman",
            woke_st_man = "Man",
        },
        poker_hand_descriptions={},
        poker_hands={},
        quips={},
        ranks={},
        suits_plural={},
        suits_singular={},
        tutorial={},
        v_dictionary={},
        v_text={},
        genders_singular={
            enby = "Nonbinary",
            woman = "a Woman",
            man = "a Man"
        },
        genders_plural = {
            enby = "Nonbinary",
            woman = "Women",
            man = "Men"
        }
    },
}
