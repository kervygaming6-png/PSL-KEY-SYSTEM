-- PSL HUB KEY SYSTEM
-- Valid keys for the script

local ValidKeys = {
    -- Format: ["key"] = "script_type" (either "paid" or "free")
    
    -- PAID KEYS
    ["psl2024premium"] = "paid",
    ["muscle_legends_pro"] = "paid",
    ["vip_access_001"] = "paid",
    ["kev_paid_key"] = "paid",
    ["psl_vip"] = "paid",
    ["premium123"] = "paid",
    
    -- FREE KEYS
    ["psl_free"] = "free",
    ["free_access"] = "free",
    ["try_free"] = "free",
    ["freescript"] = "free",
    ["test_free"] = "free",
    
    -- TESTING KEYS
    ["test123"] = "paid",
    ["demo456"] = "free",
}

-- Function to validate a key
local function ValidateKey(inputKey)
    if ValidKeys[inputKey] then
        return true, ValidKeys[inputKey]  -- Returns (isValid, scriptType)
    end
    return false, nil
end

return ValidateKey