
-- =========================================
-- TheRealNoPagers
-- PAYDAY 2 | SuperBLT
-- Author: lilo1st
-- Version: 1.1.4
-- =========================================

if not CopMovement then
    return
end

Hooks:PostHook(
    CopMovement,
    "post_init",
    "TheRealNoPagers_DisableGuardPagers",
    function(self)

        if not Network:is_server() then
            return
        end

        local unit = self._unit

        if alive(unit) then
            unit:unit_data().has_alarm_pager = false
        end

    end
)
