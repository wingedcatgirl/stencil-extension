STENCILX = SMODS.current_mod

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

SMODS.Joker:take_ownership("stencil", {
    name = "Joker Stencil (extended)",
    calculate = function (self, card, context)
        if context.joker_main or context.forcetrigger then
            card.ability.x_mult = stencil_count()
            return {
                x_mult = card.ability.x_mult
            }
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