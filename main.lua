STENCILX = SMODS.current_mod

assert(SMODS.load_file("configui.lua"))()

SMODS.Attribute{
    key = "empty",
    keys = {
        "j_stencil",
        "j_entr_antireal"
    },
    alias = {
        "stencil", "hollow"
    }
}

---Count empty Joker slots, counting "empty" Jokers as an empty slot
---@param area? CardArea Area to be counted, default `G.jokers`
---@return integer count Amount of emptiness found
function STENCILX.stencil_count(area)
    if G.STAGE ~= G.STAGES.RUN then return 1 end

    area = area or G.jokers
    assert(area.is and area:is(CardArea), "Counting an area's size is for areas only!")
    local count = area.config.card_limit - #area.cards
    for i,v in ipairs(area.cards) do
        if v:has_attribute("empty") then
            count = count + 1
        end
    end
    return count
end

local stencil_count = STENCILX.stencil_count

--[[]]
SMODS.Joker:take_ownership("stencil", {
    name = "Joker Stencil (extended)",
    calculate = function (self, card, context)
        if context.joker_main or context.forcetrigger then
            local count = stencil_count()
            card.ability.x_mult = count
            if count > 1 then
                return {
                    x_mult = card.ability.x_mult
                }
            end
        end
    end,
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card.ability.x_mult
            }
        }
    end,
    update = function (self, card, dt)
        card.ability.x_mult = stencil_count()
    end
}, true)
--]]

SMODS.Joker{
    key = "stencil2",
    loc_txt = {
        name = "Stencil Joker 2",
        text = {
            "{C:chips}+#1#{} Chips per",
            "empty Joker slot",
            "{C:inactive}(Currently {C:chips}+#2#{C:inactive})"
        }
    },
    attributes = {
        "empty"
    },
    config = {
        extra = {
            chips_per_joker = 100
        }
    },
    loc_vars = function (self, info_queue, card)
        local count = stencil_count()
        return {
            vars = {
                card.ability.extra.chips_per_joker,
                card.ability.extra.chips_per_joker * count
            }
        }
    end,
    calculate = function (self, card, context)
        if context.joker_main or context.forcetrigger then
            local count = stencil_count()
            if count > 0 then
                return {
                    chips = count * card.ability.extra.chips_per_joker
                }
            end
        end
    end,
    no_collection = function (self, args)
        return not STENCILX.config.test_joker
    end,
    in_pool = function (self, args)
        return STENCILX.config.test_joker
    end
}