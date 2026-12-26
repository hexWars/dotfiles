-- ShortcutPanel • MIT License • local only
-- Only modifier states are sampled. No key events, files or network.
local panel, items, owner, name, start, shifted
local epoch, page = 0, 1
local function close()
  epoch = epoch + 1
  if panel then panel:delete() end
  panel, items, owner, name, start, shifted = nil,nil,nil,nil,nil,nil
  page = 1
end
local function collect(nodes, group)
  if type(nodes) ~= "table" then return end
  for _,n in ipairs(nodes) do
    local title = n.AXTitle or ""
    if n.AXChildren then
      collect(n.AXChildren, n.AXRole=="AXMenuBarItem" and title or group)
    elseif n.AXRole=="AXMenuItem" and title~="" then
      local k = hs.application.menuGlyphs[n.AXMenuItemCmdGlyph] or n.AXMenuItemCmdChar or ""
      if k~="" then
        local m={}
        for _,v in pairs(n.AXMenuItemCmdModifiers or {}) do m[v]=true end
        local combo=(m.ctrl and "⌃" or "")..(m.alt and "⌥" or "")..
          (m.shift and "⇧" or "")..(m.cmd and "⌘" or "")..(k==" " and "空格" or k:upper())
        items[#items+1]={group,title,combo,n.AXEnabled==false or n.AXEnabled==0}
      end
    elseif not n.AXRole then collect(n,group) end
  end
end
local function draw()
  local f=hs.screen.mainScreen():frame()
  local w=math.min(1380,f.w-54)
  local cols=math.max(1,math.floor(w/354))
  local rows=math.min(math.max(2,math.ceil(#items/cols)),math.max(1,math.floor((f.h-172)/26)))
  local count=rows*cols
  local pages=math.max(1,math.ceil(#items/count))
  page=(page-1)%pages+1
  local h=108+26*rows
  local dark=hs.host.interfaceStyle()=="Dark"
  local ink={white=dark and 0.96 or 0.10}
  local dim={white=dark and 0.66 or 0.37}
  local accent={hex=dark and "#86CEFF" or "#005CAC"}
  if panel then panel:delete() end
  panel=hs.canvas.new{x=f.x+(f.w-w)/2,y=f.y+(f.h-h)/2,w=w,h=h}
  panel:level("overlay")
  panel[1]={type="rectangle",action="fill",roundedRectRadii={xRadius=18,yRadius=18},
    fillColor={white=dark and 0.10 or 0.985,alpha=0.99}}
  local function label(x,y,width,s,color,size,align)
    panel:appendElements({type="text",text=s,textSize=size or 14,textColor=color,
      textAlignment=align or "left",textLineBreak="truncateTail",
      frame={x=x,y=y,w=width,h=28}})
  end
  label(22,14,w-195,name.."   /   菜单快捷键",ink,18)
  label(w-166,17,144,#items.." 项    "..page.." / "..pages,dim,14,"right")
  if #items==0 then label(22,58,w-44,"未读到快捷键，请检查无障碍授权或切换到访达重试。",dim) end
  local cw=(w-20)/cols
  for i=0,count-1 do
    local v=items[(page-1)*count+i+1]
    if not v then break end
    local x,y=22+math.floor(i/rows)*cw,52+(i%rows)*26
    label(x,y+1,58,v[1],dim,12)
    label(x+62,y,cw-182,v[2],v[4] and dim or ink)
    label(x+cw-116,y,90,v[3],v[4] and dim or accent,15,"right")
  end
  panel:appendElements({type="rectangle",action="fill",fillColor={white=0.5,alpha=0.28},frame={x=22,y=h-46,w=w-44,h=1}})
  label(22,h-34,w-44,(pages>1 and "轻按 Shift 翻页     ·     " or "").."松开 ⌘ 关闭     ·     灰色项当前不可用",dim,13)
  panel:show()
end
local function focused()
  local app=hs.application.frontmostApplication()
  return app and app:pid()==owner
end
-- 轻按一次 ⌘，松开后 0.4 秒内再按住 0.35 秒。
local first, released, down
local function tick()
  local m=hs.eventtap.checkKeyboardModifiers()
  local now=hs.timer.absoluteTime()
  if m.alt or m.ctrl or m.fn or (m.shift and not panel) then
    first,released,down=nil,nil,m.cmd
    if start then close() end
    return
  end
  if not m.cmd then
    if down then
      released=first and now-first<=300000000 and now or nil
      first,down=nil,false
      if start then close() end
    end
    return
  end
  if not down then
    down=true
    if released and now-released<=400000000 then start=now else first=now end
    released=nil
  end
  if not start or now-start<350000000 then return end
  if owner then
    if not focused() then close(); return end
    if panel and m.shift and not shifted then page=page+1; draw() end
    shifted=m.shift
    return
  end
  local app=hs.application.frontmostApplication()
  if not app then close(); return end
  owner,name=app:pid(),app:name() or "当前应用"
  local token=epoch
  app:getMenuItems(function(tree)
    if token~=epoch or not focused() or not hs.eventtap.checkKeyboardModifiers().cmd then return end
    items={}
    collect(tree,"")
    draw()
  end)
end
if not hs.settings.get("shortcutPanelSetup1") then
  hs.automaticallyCheckForUpdates(false)
  hs.autoLaunch(true)
  hs.settings.set("shortcutPanelSetup1",true)
end
shortcutPanelTimer=hs.timer.doEvery(0.025,tick)

-- 登录后静默运行，保留手动打开控制台的能力。
hs.dockIcon(false)
hs.menuIcon(false)
hs.closeConsole()
