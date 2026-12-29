-- Kasumi Hub: link này đã chuyển sang Luarmor. Giữ tệp này trên GitHub để link cũ và các bản cũ vẫn chạy.
local url = "https://api.luarmor.net/files/v4/loaders/7b139e3645909022d5b7a70becacc39e.lua"
for i = 1, 6 do
	local ok, src = pcall(function()
		-- Lần lẻ thêm #v= để không dính bản nhớ đệm. Đừng dùng ?v=, Luarmor sẽ từ chối.
		return game:HttpGet(i % 2 == 1 and url .. "#v=" .. os.time() or url)
	end)
	local fn = ok and type(src) == "string" and #src > 0 and loadstring(src)
	if fn then
		return fn()
	end
	task.wait(math.min(i, 3))
end
warn("[KasumiHub] Khong tai duoc script, thu lai sau.")
