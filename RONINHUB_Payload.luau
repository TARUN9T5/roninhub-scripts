-- RONINHUB Loadstring Stub (Host RONINHUB_Payload.luau at PAYLOAD_URL)
local PAYLOAD_URL = "https://your-host.example.com/RONINHUB_Payload.luau"

local function runRemotePayload(url)
	assert(type(url) == "string" and url:match("^https?://"), "Invalid PAYLOAD_URL")

	local okHttp, bodyOrErr = pcall(function()
		return game:HttpGet(url)
	end)
	assert(okHttp and type(bodyOrErr) == "string" and #bodyOrErr > 0, "HttpGet failed: " .. tostring(bodyOrErr))

	local fn, compileErr = loadstring(bodyOrErr)
	assert(type(fn) == "function", "loadstring failed: " .. tostring(compileErr))

	return fn()
end

return runRemotePayload(PAYLOAD_URL)
