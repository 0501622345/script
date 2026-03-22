-- 🔥 Ultra Loader (Obfuscated + Key + Webhook)

local _0xA={"h","t","t","p","s",":","/","/","r","a","w",".","g","i","t","h","u","b","u","s","e","r","c","o","n","t","e","n","t",".","c","o","m","/","0","5","0","1","6","2","2","3","4","5","/","myscript","/","main","/"}
local _0xB=table.concat(_0xA)

local _0xKeyURL=_0xB.."key.txt"
local _0xScriptURL=_0xB.."script.lua"

local _0xHttp=game:GetService("HttpService")
local _0xReq=request or http_request or (syn and syn.request)

-- ⚠️ حط Webhook الجديد هنا
local _0xWebhook="https://discord.com/api/webhooks/1485319586894319616/WhZ8HErNGsVYe9G6saPRSs33xk72sRItoI-V69ps8srLElHIv5U1-BlRpGlcO_lt_tWk"

-- 📡 إرسال ديسكورد
local function _0xSend(status,player)
    if not _0xReq then return end
    local data={
        ["content"]="",
        ["embeds"]={{
            ["title"]="🔐 Script Access",
            ["description"]="User: "..player.Name.."\nID: "..player.UserId.."\nStatus: "..status,
            ["color"]=status=="VALID" and 65280 or 16711680
        }}
    }
    pcall(function()
        _0xReq({
            Url=_0xWebhook,
            Method="POST",
            Headers={["Content-Type"]="application/json"},
            Body=_0xHttp:JSONEncode(data)
        })
    end)
end

-- 🔑 جلب المفتاح من GitHub
local _0xServerKey=game:HttpGet(_0xKeyURL)

-- 👤 اللاعب
local _0xPlayer=game.Players.LocalPlayer

-- 🔐 GUI
local _0xGui=loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
local _0xWin=_0xGui:CreateWindow({
    Name="Secure Loader",
    LoadingTitle="Checking Key...",
    ConfigurationSaving={Enabled=false}
})

local _0xTab=_0xWin:CreateTab("Key 🔑",nil)

_0xTab:CreateTextbox({
    Name="Enter Key",
    PlaceholderText="Type here...",
    Callback=function(input)

        if input==_0xServerKey then
            _0xSend("VALID",_0xPlayer)

            _0xGui:Notify({
                Title="✅ Success",
                Content="Loading Script...",
                Duration=3
            })

            -- 🔥 تحميل السكربت (مخفي)
            local _0xData=game:HttpGet(_0xScriptURL)

            local _0xEnc={}
            for i=1,#_0xData do
                _0xEnc[i]=string.char(string.byte(_0xData,i)~0x55)
            end

            local _0xStr=table.concat(_0xEnc)

            local function _0xRun(s)
                local t={}
                for i=1,#s do
                    t[i]=string.char(string.byte(s,i)~0x55)
                end
                loadstring(table.concat(t))()
            end

            pcall(function()
                _0xRun(_0xStr)
            end)

        else
            _0xSend("INVALID",_0xPlayer)

            _0xGui:Notify({
                Title="❌ Invalid Key",
                Content="Access Denied",
                Duration=3
            })
        end

    end
})
