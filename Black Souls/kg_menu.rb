# encoding: utf-8
module KGMod
  OPT = {
    :god => false, :mp => false, :ap => false, :gold => false, :ohk => false,
    :noenc => false, :wall => false, :speed => false, :gspeed => false,
    :savea => false, :menua => false, :auto => false
  }
  CFG = { :lang => 0, :key => 0, :color => 0, :spd => 2 }
  KEYS = [['Insert', 0x2D], ['Home', 0x24], ['End', 0x23], ['Delete', 0x2E],
          ['F6', 0x75], ['F7', 0x76], ['F8', 0x77]]
  HOT = [[:god, 0x31], [:mp, 0x32], [:gold, 0x33], [:ohk, 0x34],
         [:noenc, 0x35], [:wall, 0x36], [:speed, 0x37], [:gspeed, 0x38]]
  PAL = [
    ['Default', [0, 0, 0], [80, 140, 255]],
    ['Blue', [0, 0, 70], [80, 140, 255]],
    ['Red', [70, -20, -20], [255, 90, 90]],
    ['Green', [-20, 50, -20], [80, 220, 120]],
    ['Purple', [50, -10, 70], [190, 110, 255]],
    ['Orange', [70, 30, -40], [255, 170, 70]],
    ['Dark', [-70, -70, -70], [160, 160, 160]],
    ['Pink', [60, -30, 20], [255, 120, 190]],
    ['Cyan', [-40, 30, 60], [80, 230, 255]],
    ['Yellow', [60, 50, -60], [255, 230, 80]],
    ['Teal', [-40, 40, 20], [60, 200, 180]],
    ['Lime', [10, 60, -50], [170, 240, 70]],
    ['Brown', [40, 10, -30], [190, 130, 80]],
    ['Indigo', [10, -20, 90], [120, 110, 255]],
    ['Gray', [-30, -30, -30], [200, 200, 200]],
    ['White', [50, 50, 50], [255, 255, 255]]
  ]
  LANGS = ['English', 'Türkçe', 'Русский']
  FILE = 'kg_menu.cfg'
  MAX_GOLD = 99999999
  MAX_SPEED = 100

  TR_TR = {
    'Player' => 'Oyuncu', 'Economy' => 'Ekonomi', 'Items' => 'Eşyalar',
    'Combat' => 'Savaş', 'Movement' => 'Hareket', 'World' => 'Dünya', 'Settings' => 'Ayarlar',
    'God Mode' => 'God Modu', 'Infinite MP' => 'Sınırsız MP', 'Infinite AP' => 'Sınırsız AP',
    'Save Position' => 'Konumu Kaydet', 'Load Position' => 'Konuma Dön',
    'Position saved' => 'Konum kaydedildi', 'Position loaded' => 'Konuma dönüldü',
    'No saved position' => 'Kayıtlı konum yok', 'Only on map' => 'Sadece haritada',
    'AP not found' => 'AP değeri bulunamadı',
    'Level Up Party (+1)' => 'Takımı Yükselt (+1)',
    'Level Up Party (+10)' => 'Takımı Yükselt (+10)',
    'Max All Stats' => 'Tüm Statları Maksimuma Çıkar',
    'Learn All Skills' => 'Tüm Yetenekleri Öğren', 'Remove All States' => 'Tüm Durumları Kaldır',
    'Infinite Gold' => 'Sınırsız Altın', 'Set Gold' => 'Altını Ayarla',
    'Give Item' => 'Eşya Ver', 'Add 99 All Items' => 'Tüm Eşyalardan 99 Ekle',
    'Add 99 All Weapons/Armor' => 'Tüm Silah/Zırhtan 99 Ekle',
    'Reset Inventory' => 'Envanteri Sıfırla', 'One Hit Kill' => 'Tek Vuruşta Öldür',
    'No Encounters' => 'Rastgele Savaş Yok',
    'Kill Enemies (In Battle)' => 'Düşmanları Öldür (Savaşta)', 'Instant Win' => 'Anında Kazan',
    'Noclip (Walk Through Walls)' => 'Duvardan Geç (Noclip)',
    'Fast Walk' => 'Hızlı Yürüme', 'Game Speed' => 'Oyun Hızı',
    'Set Game Speed' => 'Oyun Hızını Ayarla', 'Save Anywhere' => 'Her Yerde Kaydet',
    'Menu Anywhere' => 'Her Yerde Menü', 'Language' => 'Dil', 'Menu Key' => 'Menü Tuşu',
    'Menu Color' => 'Menü Rengi', 'Auto Config Save' => 'Otomatik Config Kaydı',
    'Hotkeys (Ctrl + 1-8)' => 'Kısayollar (Ctrl + 1-8)',
    'Default' => 'Varsayılan', 'Blue' => 'Mavi', 'Red' => 'Kırmızı', 'Green' => 'Yeşil',
    'Purple' => 'Mor', 'Orange' => 'Turuncu', 'Dark' => 'Koyu',
    'Pink' => 'Pembe', 'Cyan' => 'Camgöbeği', 'Yellow' => 'Sarı', 'Teal' => 'Turkuaz', 'Lime' => 'Limon Yeşili',
    'Brown' => 'Kahverengi', 'Indigo' => 'Çivit', 'Gray' => 'Gri', 'White' => 'Beyaz',
    'ON' => 'AÇIK', 'OFF' => 'KAPALI',
    'Left/Right: section   Enter: use   Close: ' => 'Sol/Sağ: bölüm   Enter: kullan   Kapat: ',
    'Stats increased' => 'Statlar arttı', 'Party leveled up by ' => 'Takım seviye atladı: +',
    'Added ' => 'Eklendi: ', ' items' => ' eşya', ' weapons and armor' => ' silah ve zırh',
    'Press again to reset inventory' => 'Envanteri sıfırlamak için tekrar bas',
    'Inventory cleared' => 'Envanter temizlendi', 'Gold set to ' => 'Altın ayarlandı: ',
    'Speed set to ' => 'Hız ayarlandı: ', 'Speed' => 'Hız',
    'Type digits   Enter: confirm   Esc: cancel' => 'Rakam yaz   Enter: onayla   Esc: iptal',
    'Max: ' => 'En fazla: ',
    'Gold' => 'Altın', 'Category' => 'Kategori', 'Weapons' => 'Silahlar', 'Armors' => 'Zırhlar',
    'Qty' => 'Adet', 'Owned' => 'Sahip',
    'Up/Down: item  Left/Right: qty  Q/W: qty 10  Shift: category  Enter: give' =>
      'Yukarı/Aşağı: eşya  Sol/Sağ: adet  Q/W: 10 adet  Shift: kategori  Enter: ver',
    'Given: ' => 'Verildi: ',
    'Hotkeys: Ctrl+1 God  2 MP  3 Gold  4 OHK  5 Enc  6 Noclip  7 Walk  8 Speed' =>
      'Kısayollar: Ctrl+1 God  2 MP  3 Altın  4 OHK  5 Savaş  6 Noclip  7 Yürü  8 Hız',
    'Skills learned' => 'Yetenekler öğrenildi', 'States removed' => 'Durumlar kaldırıldı',
    'Only in battle' => 'Sadece savaşta', 'Enemies killed: ' => 'Öldürülen düşman: ',
    'Error: ' => 'Hata: '
  }

  TR_RU = {
    'Player' => 'Игрок', 'Economy' => 'Экономика', 'Items' => 'Предметы',
    'Combat' => 'Бой', 'Movement' => 'Движение', 'World' => 'Мир', 'Settings' => 'Настройки',
    'God Mode' => 'Режим бога', 'Infinite MP' => 'Бесконечная мана', 'Infinite AP' => 'Бесконечные AP',
    'Save Position' => 'Сохранить позицию', 'Load Position' => 'Вернуться на позицию',
    'Position saved' => 'Позиция сохранена', 'Position loaded' => 'Возвращено на позицию',
    'No saved position' => 'Нет сохранённой позиции', 'Only on map' => 'Только на карте',
    'AP not found' => 'AP не найдены',
    'Level Up Party (+1)' => 'Повысить уровень (+1)',
    'Level Up Party (+10)' => 'Повысить уровень (+10)',
    'Max All Stats' => 'Макс. все параметры',
    'Learn All Skills' => 'Выучить все навыки', 'Remove All States' => 'Снять все состояния',
    'Infinite Gold' => 'Бесконечное золото', 'Set Gold' => 'Задать золото',
    'Give Item' => 'Выдать предмет', 'Add 99 All Items' => 'Добавить по 99 всех предметов',
    'Add 99 All Weapons/Armor' => 'Добавить по 99 оружия и брони',
    'Reset Inventory' => 'Очистить инвентарь', 'One Hit Kill' => 'Убийство с одного удара',
    'No Encounters' => 'Без случайных боёв',
    'Kill Enemies (In Battle)' => 'Убить врагов (в бою)', 'Instant Win' => 'Мгновенная победа',
    'Noclip (Walk Through Walls)' => 'Ноклип (сквозь стены)',
    'Fast Walk' => 'Быстрая ходьба', 'Game Speed' => 'Скорость игры',
    'Set Game Speed' => 'Задать скорость игры', 'Save Anywhere' => 'Сохранение везде',
    'Menu Anywhere' => 'Меню везде', 'Language' => 'Язык', 'Menu Key' => 'Клавиша меню',
    'Menu Color' => 'Цвет меню', 'Auto Config Save' => 'Автосохранение настроек',
    'Hotkeys (Ctrl + 1-8)' => 'Горячие клавиши (Ctrl + 1-8)',
    'Default' => 'По умолчанию', 'Blue' => 'Синий', 'Red' => 'Красный', 'Green' => 'Зелёный',
    'Purple' => 'Фиолетовый', 'Orange' => 'Оранжевый', 'Dark' => 'Тёмный',
    'Pink' => 'Розовый', 'Cyan' => 'Голубой', 'Yellow' => 'Жёлтый', 'Teal' => 'Бирюзовый', 'Lime' => 'Лаймовый',
    'Brown' => 'Коричневый', 'Indigo' => 'Индиго', 'Gray' => 'Серый', 'White' => 'Белый',
    'ON' => 'ВКЛ', 'OFF' => 'ВЫКЛ',
    'Left/Right: section   Enter: use   Close: ' => 'Влево/Вправо: раздел   Enter: выбрать   Закрыть: ',
    'Stats increased' => 'Параметры увеличены', 'Party leveled up by ' => 'Уровень повышен: +',
    'Added ' => 'Добавлено: ', ' items' => ' предметов', ' weapons and armor' => ' оружия и брони',
    'Press again to reset inventory' => 'Нажмите ещё раз, чтобы очистить инвентарь',
    'Inventory cleared' => 'Инвентарь очищен', 'Gold set to ' => 'Золото задано: ',
    'Speed set to ' => 'Скорость задана: ', 'Speed' => 'Скорость',
    'Type digits   Enter: confirm   Esc: cancel' => 'Введите цифры   Enter: ок   Esc: отмена',
    'Max: ' => 'Максимум: ',
    'Gold' => 'Золото', 'Category' => 'Категория', 'Weapons' => 'Оружие', 'Armors' => 'Броня',
    'Qty' => 'Кол-во', 'Owned' => 'Есть',
    'Up/Down: item  Left/Right: qty  Q/W: qty 10  Shift: category  Enter: give' =>
      'Вверх/Вниз: предмет  Влево/Вправо: кол-во  Q/W: 10  Shift: категория  Enter: выдать',
    'Given: ' => 'Выдано: ',
    'Hotkeys: Ctrl+1 God  2 MP  3 Gold  4 OHK  5 Enc  6 Noclip  7 Walk  8 Speed' =>
      'Клавиши: Ctrl+1 Бог  2 Мана  3 Золото  4 OHK  5 Бои  6 Ноклип  7 Ходьба  8 Скорость',
    'Skills learned' => 'Навыки изучены', 'States removed' => 'Состояния сняты',
    'Only in battle' => 'Только в бою', 'Enemies killed: ' => 'Убито врагов: ',
    'Error: ' => 'Ошибка: '
  }

  TRS = { 1 => TR_TR, 2 => TR_RU }

  GetKey = Win32API.new('user32', 'GetAsyncKeyState', 'i', 'i')
  @states = {}
  @thru = false
  @frame = -1
  @focus = true
  @note = nil
  @modal = 0
  @ui = 0
  @win_pending = false
  @numreq = :gold

  def self.numreq
    @numreq
  end

  def self.numreq=(v)
    @numreq = v
  end

  def self.win_pending
    @win_pending
  end

  def self.win_pending=(v)
    @win_pending = v
  end

  def self.ui_enter
    @ui += 1
  end

  def self.ui_leave
    @ui -= 1 if @ui > 0
  end

  def self.speed_mult
    return 1 if !OPT[:gspeed] || @ui > 0
    m = CFG[:spd]
    m = 1 if m < 1
    m = MAX_SPEED if m > MAX_SPEED
    m
  end

  def self.modal?
    @modal > 0
  end

  class KGForce < Exception
  end

  def self.start_dog
    return if @dog
    @beat = Time.now.to_f
    @forced = false
    @dog = Thread.new do
      held = 0
      loop do
        begin
          sleep 0.1
          if @modal > 0 && down?(menu_vk)
            held += 1
          else
            held = 0
          end
          if held >= 20
            held = 0
            if @modal > 0 && Time.now.to_f - @beat > 0.8
              @forced = true
              Thread.main.raise(KGForce, 'watchdog')
            end
          end
        rescue Exception
        end
      end
    end
  end

  def self.run_modal(cls)
    start_dog
    sc = cls.new
    sc.modal = true
    @modal += 1
    @forced = false
    begin
      sc.start
      until sc.done? || @forced
        @beat = Time.now.to_f
        f = Graphics.frame_count
        pk = down?(menu_vk)
        sc.update
        kd = down?(menu_vk)
        if kd && !pk && !sc.done? && Graphics.frame_count - f <= 1
          sc.finish
        end
        if Graphics.frame_count == f
          Graphics.update
          Input.update
        end
      end
    rescue KGForce
      log(RuntimeError.new('watchdog forced close'))
    ensure
      @forced = false
      begin
        sc.terminate
      rescue Exception => e
        log(e)
      end
      @modal -= 1
    end
  end

  def self.note
    n = @note
    @note = nil
    n
  end

  def self.note=(v)
    @note = v
  end

  def self.t(s)
    h = TRS[CFG[:lang]]
    h && h[s] ? h[s] : s
  end

  def self.menu_vk
    KEYS[CFG[:key]][1]
  end

  def self.menu_name
    KEYS[CFG[:key]][0]
  end

  def self.tint(w)
    begin
      c = PAL[CFG[:color]][1]
      w.tone = Tone.new(c[0], c[1], c[2])
    rescue
    end
  end

  def self.hl
    c = PAL[CFG[:color]][2]
    Color.new(c[0], c[1], c[2], 130)
  end

  def self.down?(vk)
    (GetKey.call(vk) & 0x8000) != 0
  end

  def self.edge?(vk, tag = 0)
    d = down?(vk)
    key = [tag, vk]
    h = @states[key]
    @states[key] = d
    d && !h
  end

  def self.focused?
    f = Graphics.frame_count
    return @focus if f == @frame
    @frame = f
    begin
      fg = Win32API.new('user32', 'GetForegroundWindow', 'v', 'l').call
      pid = [0].pack('L')
      Win32API.new('user32', 'GetWindowThreadProcessId', 'lp', 'l').call(fg, pid)
      mine = Win32API.new('kernel32', 'GetCurrentProcessId', 'v', 'l').call
      @focus = (pid.unpack('L')[0] == mine)
    rescue
      @focus = true
    end
    @focus
  end

  def self.menu_pressed?
    e = edge?(menu_vk, :menu)
    e && focused?
  end

  def self.menu_down?
    down?(menu_vk) && focused?
  end

  def self.save(force = false)
    return unless OPT[:auto] || force
    begin
      File.open(FILE, 'w') do |f|
        OPT.each { |k, v| f.puts(k.to_s + '=' + (v ? '1' : '0')) }
        f.puts('lang=' + CFG[:lang].to_s)
        f.puts('key=' + CFG[:key].to_s)
        f.puts('color=' + CFG[:color].to_s)
        f.puts('spd=' + CFG[:spd].to_s)
      end
    rescue
    end
  end

  def self.load_cfg
    begin
      return unless File.exist?(FILE)
      h = {}
      File.readlines(FILE).each do |l|
        k, v = l.strip.split('=')
        h[k] = v if k && v
      end
      return unless h['auto'] == '1'
      OPT.each_key { |k| OPT[k] = (h[k.to_s] == '1') if h.has_key?(k.to_s) }
      n = h['lang'].to_i
      CFG[:lang] = n if n >= 0 && n < LANGS.size
      n = h['key'].to_i
      CFG[:key] = n if n >= 0 && n < KEYS.size
      n = h['color'].to_i
      CFG[:color] = n if n >= 0 && n < PAL.size
      n = h['spd'].to_i
      CFG[:spd] = n if n >= 1 && n <= MAX_SPEED
    rescue
    end
  end

  def self.log(e)
    begin
      File.open('kg_error.txt', 'a') do |f|
        f.puts(e.class.to_s + ': ' + e.message.to_s)
        f.puts(e.backtrace.first(6))
      end
    rescue
    end
  end

  def self.toggle(k)
    OPT[k] = !OPT[k]
    save(k == :auto)
  end

  def self.hotkeys
    ctrl = down?(0x11) && focused?
    HOT.each do |k, vk|
      if edge?(vk, :hot) && ctrl
        toggle(k)
        OPT[k] ? Sound.play_ok : Sound.play_cancel
      end
    end
  end

  AP_MAX = [:max_ap, :mmap, :ap_max, :mxap, :maxap, :mapp]

  def self.fill_ap
    found = false
    $game_party.members.each do |a|
      begin
        cur = nil
        if a.respond_to?(:ap)
          cur = a.ap
        elsif a.instance_variable_defined?(:@ap)
          cur = a.instance_variable_get(:@ap)
        end
        next unless cur.is_a?(Numeric)
        found = true
        mx = nil
        AP_MAX.each do |m|
          if a.respond_to?(m)
            v = a.send(m)
            if v.is_a?(Numeric) && v > 0
              mx = v
              break
            end
          end
        end
        if mx.nil?
          [:@max_ap, :@ap_max, :@mmap, :@maxap].each do |iv|
            if a.instance_variable_defined?(iv)
              v = a.instance_variable_get(iv)
              if v.is_a?(Numeric) && v > 0
                mx = v
                break
              end
            end
          end
        end
        mx = 100 if mx.nil?
        next if cur >= mx
        if a.respond_to?(:ap=)
          a.ap = mx
        else
          a.instance_variable_set(:@ap, mx)
        end
      rescue Exception => ex
        log(ex)
      end
    end
    found
  end

  def self.ap_found?
    return false unless $game_party
    $game_party.members.any? do |a|
      begin
        (a.respond_to?(:ap) && a.ap.is_a?(Numeric)) ||
          (a.instance_variable_defined?(:@ap) && a.instance_variable_get(:@ap).is_a?(Numeric))
      rescue Exception
        false
      end
    end
  end

  def self.map_ready?
    begin
      return false unless $game_player && $game_map
      return false if battle_scene?
      true
    rescue Exception
      false
    end
  end

  def self.save_pos
    return false unless map_ready?
    @pos = [$game_map.map_id, $game_player.x, $game_player.y, $game_player.direction]
    true
  end

  def self.load_pos
    return false unless @pos && map_ready?
    mid, x, y, d = @pos
    if mid == $game_map.map_id
      $game_player.moveto(x, y)
      $game_player.set_direction(d)
      if $game_player.respond_to?(:followers) && $game_player.followers.respond_to?(:synchronize)
        $game_player.followers.synchronize(x, y, d)
      end
      $game_player.straighten if $game_player.respond_to?(:straighten)
    else
      $game_player.reserve_transfer(mid, x, y, d)
    end
    true
  end

  def self.kill_enemies
    n = 0
    return 0 unless battle_scene?
    $game_troop.alive_members.each do |e|
      begin
        e.hp = 0
        e.perform_collapse_effect if e.respond_to?(:perform_collapse_effect)
        n += 1
      rescue Exception => ex
        log(ex)
      end
    end
    n
  end

  def self.battle_scene?
    begin
      return false unless Object.const_defined?(:Scene_Battle)
      return false unless SceneManager.scene.is_a?(Scene_Battle)
      return false unless $game_party && $game_party.in_battle
      return false unless $game_troop && $game_troop.alive_members.size > 0
      true
    rescue Exception
      false
    end
  end

  def self.do_win
    @win_pending = false
    return unless battle_scene?
    kill_enemies
    BattleManager.process_victory
  end

  def self.tick
    return unless $game_party
    hotkeys
    if OPT[:god] || OPT[:mp]
      $game_party.members.each do |a|
        a.hp = a.mhp if OPT[:god] && a.hp < a.mhp
        if OPT[:mp]
          a.mp = a.mmp if a.mp < a.mmp
          a.tp = a.max_tp if a.respond_to?(:max_tp) && a.tp < a.max_tp
        end
      end
    end
    if OPT[:ap] && @modal == 0
      @apc = (@apc || 0) + 1
      if @apc >= 10
        @apc = 0
        run = false
        begin
          run = $game_map && $game_map.interpreter.running?
        rescue Exception
        end
        fill_ap unless run
      end
    end
    if OPT[:gold]
      g = MAX_GOLD - $game_party.gold
      $game_party.gain_gold(g) if g > 0
    end
    if $game_system
      $game_system.save_disabled = false if OPT[:savea]
      $game_system.menu_disabled = false if OPT[:menua]
    end
    if $game_player
      if @thru
        $game_player.instance_variable_set(:@through, false)
        @thru = false
      end
    end
  end

  load_cfg
end

class << Graphics
  alias kg_graphics_update update
  def update
    m = KGMod.speed_mult
    if m > 1
      @kg_cnt = (@kg_cnt || 0) + 1
      return if @kg_cnt < m
      @kg_cnt = 0
    end
    kg_graphics_update
  end
end

class Scene_Base
  alias kg_update_basic update_basic
  def update_basic
    kg_update_basic
    begin
      KGMod.tick
      if !@kg_main && !KGMod.modal? && (is_a?(Scene_Map) || (Object.const_defined?(:Scene_Battle) && is_a?(Scene_Battle)))
        if KGMod.menu_pressed?
          Sound.play_ok
          KGMod.run_modal(Scene_KGMod)
        end
      end
    rescue Exception => e
      KGMod.log(e)
    end
  end
end

class Scene_Map
  if method_defined?(:update_call_menu) || private_method_defined?(:update_call_menu)
    alias kg_update_call_menu update_call_menu
    def update_call_menu
      if KGMod.menu_down?
        @menu_calling = false
        return
      end
      kg_update_call_menu
    end
  end
  alias kg_map_update update
  def update
    @kg_main = true
    begin
      kg_map_update
    ensure
      @kg_main = false
    end
    begin
      if KGMod.menu_pressed? && SceneManager.scene == self
        Sound.play_ok
        SceneManager.call(Scene_KGMod)
      end
    rescue Exception => e
      KGMod.log(e)
    end
  end
end

if Object.const_defined?(:Scene_Battle)
  class Scene_Battle
    alias kg_battle_update update
    def update
      @kg_main = true
      begin
        kg_battle_update
      ensure
        @kg_main = false
      end
      begin
        KGMod.run_modal(Scene_KGMod) if KGMod.menu_pressed?
        KGMod.do_win if KGMod.win_pending
      rescue Exception => e
        KGMod.log(e)
      end
    end
  end
end

class Game_Player
  alias kg_encounter encounter
  def encounter
    return false if KGMod::OPT[:noenc]
    kg_encounter
  end
  alias kg_passable passable?
  def passable?(x, y, d)
    if KGMod::OPT[:wall]
      begin
        x2 = $game_map.round_x_with_direction(x, d)
        y2 = $game_map.round_y_with_direction(y, d)
        return true if $game_map.valid?(x2, y2)
      rescue
      end
    end
    kg_passable(x, y, d)
  end
  alias kg_real_move_speed real_move_speed
  def real_move_speed
    s = kg_real_move_speed
    KGMod::OPT[:speed] ? s + 1.5 : s
  end
end

class Game_Party
  if method_defined?(:encounter_none?)
    alias kg_encounter_none encounter_none?
    def encounter_none?
      return true if KGMod::OPT[:noenc]
      kg_encounter_none
    end
  end
  alias kg_lose_gold lose_gold
  def lose_gold(amount)
    return if KGMod::OPT[:gold]
    kg_lose_gold(amount)
  end
end

class Game_BattlerBase
  alias kg_set_hp hp=
  def hp=(v)
    begin
      if KGMod::OPT[:god] && @hp && v < @hp && self.is_a?(Game_Actor)
        v = @hp
      end
    rescue
    end
    kg_set_hp(v)
  end
end

class Game_Battler
  if method_defined?(:add_state) || private_method_defined?(:add_state)
    alias kg_add_state add_state
    def add_state(state_id)
      begin
        if KGMod::OPT[:god] && self.is_a?(Game_Actor) && state_id == death_state_id
          return
        end
      rescue
      end
      kg_add_state(state_id)
    end
  end
  if method_defined?(:item_hit) || private_method_defined?(:item_hit)
    alias kg_item_hit item_hit
    def item_hit(user, item)
      begin
        return 1.0 if KGMod::OPT[:ohk] && user.is_a?(Game_Actor) && self.is_a?(Game_Enemy)
      rescue
      end
      kg_item_hit(user, item)
    end
  end
  if method_defined?(:item_eva) || private_method_defined?(:item_eva)
    alias kg_item_eva item_eva
    def item_eva(user, item)
      begin
        return 0.0 if KGMod::OPT[:ohk] && user.is_a?(Game_Actor) && self.is_a?(Game_Enemy)
      rescue
      end
      kg_item_eva(user, item)
    end
  end
  if method_defined?(:execute_damage)
    alias kg_execute_damage execute_damage
    def execute_damage(user)
      begin
        if KGMod::OPT[:ohk] && user && user.actor? && self.enemy? && @result.hp_damage > 0
          @result.hp_damage = self.hp
        end
      rescue
      end
      kg_execute_damage(user)
    end
  elsif method_defined?(:make_damage_value)
    alias kg_make_damage_value make_damage_value
    def make_damage_value(user, item)
      kg_make_damage_value(user, item)
      begin
        if KGMod::OPT[:ohk] && user.actor? && self.enemy? && @result.hp_damage > 0
          @result.hp_damage = self.hp
        end
      rescue
      end
    end
  end
end

module KGScene
  attr_writer :modal

  def done?
    @done
  end

  def finish
    return if @done
    @done = true
    SceneManager.return unless @modal
  end

  def kg_hold_close
    d = KGMod.down?(KGMod.menu_vk)
    if !d
      @kg_armed = true
      @kg_hold = 0
      return false
    end
    return false unless @kg_armed
    @kg_hold = (@kg_hold || 0) + 1
    @kg_hold >= 30
  end

  def push(cls)
    if @modal
      KGMod.run_modal(cls)
    else
      SceneManager.call(cls)
    end
  end

  def kg_background
    begin
      return if @modal
      @bg = Sprite.new
      @bg.bitmap = SceneManager.background_bitmap
      @bg.color.set(16, 16, 16, 128)
    rescue
    end
  end
end

class Window_KGMod < Window_Base
  LH = 24
  SECTIONS = [
    ['Player', [[:god, 'God Mode'], [:mp, 'Infinite MP'], [:ap, 'Infinite AP'], [:lvup, 'Level Up Party (+1)'],
                [:lvup10, 'Level Up Party (+10)'], [:stats, 'Max All Stats'],
                [:skills, 'Learn All Skills'], [:states, 'Remove All States']]],
    ['Economy', [[:gold, 'Infinite Gold'], [:setgold, 'Set Gold']]],
    ['Items', [[:give, 'Give Item'], [:items, 'Add 99 All Items'],
               [:equips, 'Add 99 All Weapons/Armor'], [:reset, 'Reset Inventory']]],
    ['Combat', [[:ohk, 'One Hit Kill'], [:noenc, 'No Encounters'],
                [:kill, 'Kill Enemies (In Battle)'], [:win, 'Instant Win']]],
    ['Movement', [[:wall, 'Noclip (Walk Through Walls)'], [:speed, 'Fast Walk'],
                   [:savepos, 'Save Position'], [:gopos, 'Load Position']]],
    ['World', [[:gspeed, 'Game Speed'], [:setspeed, 'Set Game Speed'],
               [:savea, 'Save Anywhere'], [:menua, 'Menu Anywhere']]],
    ['Settings', [[:lang, 'Language'], [:key, 'Menu Key'], [:color, 'Menu Color'],
                  [:auto, 'Auto Config Save'], [:hot, 'Hotkeys (Ctrl + 1-8)']]]
  ]

  def initialize
    w = [580, Graphics.width - 16].min
    h = LH * 9 + 32
    super((Graphics.width - w) / 2, (Graphics.height - h) / 2, w, h)
    @sec = 0
    @index = 0
    create_contents
    KGMod.tint(self)
    refresh
  end

  def entries
    SECTIONS[@sec][1]
  end

  def symbol
    entries[@index][0]
  end

  def move(d)
    @index = (@index + d) % entries.size
    refresh
  end

  def switch(d)
    @sec = (@sec + d) % SECTIONS.size
    @index = 0
    refresh
  end

  def label(sym, en)
    t = KGMod.t(en)
    if KGMod::OPT.has_key?(sym)
      t + ': ' + KGMod.t(KGMod::OPT[sym] ? 'ON' : 'OFF')
    elsif sym == :lang
      t + ': ' + KGMod::LANGS[KGMod::CFG[:lang]]
    elsif sym == :key
      t + ': ' + KGMod.menu_name
    elsif sym == :color
      t + ': ' + KGMod.t(KGMod::PAL[KGMod::CFG[:color]][0])
    elsif sym == :setspeed
      t + ': ' + KGMod::CFG[:spd].to_s + 'x'
    else
      t
    end
  end

  def refresh
    contents.clear
    cw = contents.width / SECTIONS.size
    contents.font.size = 16
    SECTIONS.each_with_index do |sc, i|
      if i == @sec
        contents.fill_rect(i * cw + 2, 0, cw - 4, LH, KGMod.hl)
      end
      contents.draw_text(i * cw, 0, cw, LH, KGMod.t(sc[0]), 1)
    end
    contents.fill_rect(0, LH + 2, contents.width, 1, Color.new(255, 255, 255, 120))
    contents.font.size = 18
    entries.each_with_index do |it, i|
      y = (i + 1) * LH + 6
      if i == @index
        contents.fill_rect(0, y, contents.width, LH, Color.new(255, 255, 255, 70))
      end
      contents.draw_text(6, y, contents.width - 12, LH, label(it[0], it[1]))
    end
  end
end

class Scene_KGMod < Scene_Base
  include KGScene

  def start
    super
    KGMod.ui_enter
    kg_background
    @win = Window_KGMod.new
    @msg = Window_Base.new(0, 0, Graphics.width, 56)
    @msg.create_contents
    KGMod.tint(@msg)
    @confirm = false
    n = KGMod.note
    say(n ? n : hint)
  end

  def refresh_note
    if @modal
      n = KGMod.note
      say(n) if n
    end
  end

  def hint
    'K.G Mod Menu   ' + KGMod.t('Left/Right: section   Enter: use   Close: ') + KGMod.menu_name
  end

  def terminate
    super
    KGMod.ui_leave
    @bg.dispose if @bg
    @win.dispose if @win
    @msg.dispose if @msg
  end

  def say(t)
    @msg.contents.clear
    @msg.contents.font.size = 18
    @msg.contents.draw_text(4, 0, @msg.contents.width - 8, 24, t)
  end

  def update
    super
    begin
      mp = KGMod.menu_pressed?
      if kg_hold_close
        finish
        return
      end
      if Input.repeat?(Input::DOWN)
        Sound.play_cursor
        @confirm = false
        @win.move(1)
      elsif Input.repeat?(Input::UP)
        Sound.play_cursor
        @confirm = false
        @win.move(-1)
      elsif Input.repeat?(Input::RIGHT)
        Sound.play_cursor
        @confirm = false
        @win.switch(1)
      elsif Input.repeat?(Input::LEFT)
        Sound.play_cursor
        @confirm = false
        @win.switch(-1)
      elsif Input.trigger?(Input::C)
        act(@win.symbol)
      elsif Input.trigger?(Input::B)
        close
      elsif mp
        close
      end
      @kg_errs = 0
    rescue Exception => e
      KGMod.log(e)
      say(KGMod.t('Error: ') + e.message.to_s[0, 60])
      @kg_errs = (@kg_errs || 0) + 1
      finish if @kg_errs >= 3
    end
  end

  def close
    Sound.play_cancel
    finish
  end

  def in_battle?
    KGMod.battle_scene?
  end

  def act(k)
    if KGMod::OPT.has_key?(k)
      KGMod.toggle(k)
      Sound.play_ok
      @win.refresh
      say(KGMod.t('AP not found')) if k == :ap && KGMod::OPT[:ap] && !KGMod.ap_found?
      return
    end
    Sound.play_ok
    @confirm = false unless k == :reset
    case k
    when :savepos
      if KGMod.save_pos
        say(KGMod.t('Position saved'))
      else
        say(KGMod.t('Only on map'))
      end
    when :gopos
      if !KGMod.map_ready?
        say(KGMod.t('Only on map'))
      elsif KGMod.load_pos
        say(KGMod.t('Position loaded'))
      else
        say(KGMod.t('No saved position'))
      end
    when :lang
      KGMod::CFG[:lang] = (KGMod::CFG[:lang] + 1) % KGMod::LANGS.size
      KGMod.save
      @win.refresh
      say(hint)
    when :key
      KGMod::CFG[:key] = (KGMod::CFG[:key] + 1) % KGMod::KEYS.size
      KGMod.save
      @win.refresh
      say(hint)
    when :color
      KGMod::CFG[:color] = (KGMod::CFG[:color] + 1) % KGMod::PAL.size
      KGMod.save
      KGMod.tint(@win)
      KGMod.tint(@msg)
      @win.refresh
    when :hot
      say(KGMod.t('Hotkeys: Ctrl+1 God  2 MP  3 Gold  4 OHK  5 Enc  6 Noclip  7 Walk  8 Speed'))
    when :setgold
      KGMod.numreq = :gold
      push(Scene_KGNumber)
      refresh_note
    when :setspeed
      KGMod.numreq = :speed
      push(Scene_KGNumber)
      @win.refresh
      refresh_note
    when :give
      push(Scene_KGGive)
      refresh_note
    when :reset
      if @confirm
        @confirm = false
        reset_inventory
      else
        @confirm = true
        say(KGMod.t('Press again to reset inventory'))
      end
    when :lvup
      level_up(1)
    when :lvup10
      level_up(10)
    when :stats
      $game_party.members.each do |a|
        8.times { |i| a.add_param(i, 500) }
        a.hp = a.mhp
        a.mp = a.mmp
      end
      say(KGMod.t('Stats increased'))
    when :skills
      $game_party.members.each do |a|
        $data_skills.each do |s|
          next if s.nil? || s.name.nil? || s.name.empty?
          a.learn_skill(s.id)
        end
      end
      say(KGMod.t('Skills learned'))
    when :states
      $game_party.members.each do |a|
        a.clear_states
        a.clear_buffs if a.respond_to?(:clear_buffs)
        a.refresh
      end
      say(KGMod.t('States removed'))
    when :kill
      if in_battle?
        say(KGMod.t('Enemies killed: ') + KGMod.kill_enemies.to_s)
      else
        say(KGMod.t('Only in battle'))
      end
    when :win
      if in_battle?
        KGMod.win_pending = true
        close
      else
        say(KGMod.t('Only in battle'))
      end
    when :items
      say(KGMod.t('Added ') + give($data_items).to_s + KGMod.t(' items'))
    when :equips
      n = give($data_weapons) + give($data_armors)
      say(KGMod.t('Added ') + n.to_s + KGMod.t(' weapons and armor'))
    end
  end

  def reset_inventory
    list = $game_party.items + $game_party.weapons + $game_party.armors
    list.each do |it|
      $game_party.lose_item(it, $game_party.item_number(it))
    end
    say(KGMod.t('Inventory cleared'))
  end

  def level_up(n)
    $game_party.members.each do |a|
      a.change_level([a.level + n, a.max_level].min, false)
    end
    say(KGMod.t('Party leveled up by ') + n.to_s)
  end

  def give(list)
    n = 0
    list.each do |it|
      next if it.nil? || it.name.nil? || it.name.empty?
      $game_party.gain_item(it, 99)
      n += 1
    end
    n
  end
end

class Scene_KGNumber < Scene_Base
  include KGScene

  DIGITS = [[0x30, '0'], [0x31, '1'], [0x32, '2'], [0x33, '3'], [0x34, '4'],
            [0x35, '5'], [0x36, '6'], [0x37, '7'], [0x38, '8'], [0x39, '9'],
            [0x60, '0'], [0x61, '1'], [0x62, '2'], [0x63, '3'], [0x64, '4'],
            [0x65, '5'], [0x66, '6'], [0x67, '7'], [0x68, '8'], [0x69, '9']]

  def start
    super
    KGMod.ui_enter
    kg_background
    @kind = KGMod.numreq
    @max = @kind == :gold ? KGMod::MAX_GOLD : KGMod::MAX_SPEED
    w = [420, Graphics.width - 16].min
    @win = Window_Base.new((Graphics.width - w) / 2, (Graphics.height - 120) / 2, w, 120)
    @win.create_contents
    KGMod.tint(@win)
    @buf = (@kind == :gold ? $game_party.gold : KGMod::CFG[:spd]).to_s
    @fresh = true
    draw
  end

  def terminate
    super
    KGMod.ui_leave
    @bg.dispose if @bg
    @win.dispose if @win
  end

  def draw
    c = @win.contents
    c.clear
    c.font.size = 18
    c.draw_text(4, 0, c.width - 8, 24, KGMod.t(@kind == :gold ? 'Set Gold' : 'Set Game Speed'))
    v = @buf.empty? ? '0' : @buf
    lab = KGMod.t(@kind == :gold ? 'Gold' : 'Speed')
    c.draw_text(4, 32, c.width - 8, 24, lab + ': ' + v + '_')
    c.font.size = 14
    c.draw_text(4, 62, c.width - 8, 20,
                KGMod.t('Type digits   Enter: confirm   Esc: cancel') + '   ' + KGMod.t('Max: ') + @max.to_s)
  end

  def update
    super
    begin
      mp = KGMod.menu_pressed?
      if mp || kg_hold_close
        Sound.play_cancel
        finish
        return
      end
      DIGITS.each do |vk, ch|
        if KGMod.edge?(vk, :num)
          @buf = '' if @fresh
          @fresh = false
          @buf = @buf + ch if @buf.size < @max.to_s.size
          @buf = @buf.sub(/^0+(?=\d)/, '')
          draw
        end
      end
      if KGMod.edge?(0x08, :num)
        @fresh = false
        @buf = @buf[0, @buf.size - 1] if @buf.size > 0
        draw
      end
      if Input.trigger?(Input::C)
        n = [@buf.to_i, @max].min
        if @kind == :gold
          $game_party.instance_variable_set(:@gold, n)
          KGMod.note = KGMod.t('Gold set to ') + n.to_s
        else
          n = 1 if n < 1
          KGMod::CFG[:spd] = n
          KGMod.save
          KGMod.note = KGMod.t('Speed set to ') + n.to_s + 'x'
        end
        Sound.play_ok
        finish
      elsif Input.trigger?(Input::B)
        Sound.play_cancel
        finish
      end
    rescue Exception => e
      KGMod.log(e)
      finish
    end
  end
end

class Scene_KGGive < Scene_Base
  include KGScene
  LH = 22

  def start
    super
    KGMod.ui_enter
    kg_background
    @cats = [['Items', $data_items], ['Weapons', $data_weapons], ['Armors', $data_armors]]
    @lists = @cats.map do |c|
      c[1].select { |it| !it.nil? && !it.name.nil? && !it.name.empty? }
    end
    @cat = 0
    @idx = 0
    @top = 0
    @qty = 1
    @msg = Window_Base.new(0, 0, Graphics.width, 56)
    @msg.create_contents
    h = [Graphics.height - 64, 300].min
    @rows = (h - 32) / LH - 2
    @win = Window_Base.new(0, 60, Graphics.width, h)
    @win.create_contents
    KGMod.tint(@msg)
    KGMod.tint(@win)
    say(KGMod.t('Up/Down: item  Left/Right: qty  Q/W: qty 10  Shift: category  Enter: give'))
    draw
  end

  def terminate
    super
    KGMod.ui_leave
    @bg.dispose if @bg
    @win.dispose if @win
    @msg.dispose if @msg
  end

  def say(t)
    @msg.contents.clear
    @msg.contents.font.size = 14
    @msg.contents.draw_text(4, 0, @msg.contents.width - 8, 24, t)
  end

  def list
    @lists[@cat]
  end

  def draw
    c = @win.contents
    c.clear
    c.font.size = 18
    c.draw_text(4, 0, c.width - 8, LH, KGMod.t('Category') + ': ' + KGMod.t(@cats[@cat][0]))
    list.each_with_index do |it, i|
      next if i < @top || i >= @top + @rows
      y = (i - @top + 1) * LH
      if i == @idx
        c.fill_rect(0, y, c.width, LH, Color.new(255, 255, 255, 70))
      end
      c.draw_text(6, y, c.width - 90, LH, it.id.to_s + '  ' + it.name)
      c.draw_text(0, y, c.width - 6, LH, 'x' + $game_party.item_number(it).to_s, 2)
    end
    y = (@rows + 1) * LH
    c.draw_text(6, y, c.width - 12, LH, KGMod.t('Qty') + ': ' + @qty.to_s)
  end

  def fix_scroll
    @top = @idx if @idx < @top
    @top = @idx - @rows + 1 if @idx >= @top + @rows
    @top = 0 if @top < 0
  end

  def change_qty(d)
    @qty += d
    @qty = 1 if @qty < 1
    @qty = 99 if @qty > 99
    draw
  end

  def update
    super
    begin
      mp = KGMod.menu_pressed?
      if kg_hold_close
        finish
        return
      end
      n = list.size
      if Input.repeat?(Input::DOWN) && n > 0
        @idx = (@idx + 1) % n
        fix_scroll
        draw
      elsif Input.repeat?(Input::UP) && n > 0
        @idx = (@idx - 1) % n
        fix_scroll
        draw
      elsif Input.repeat?(Input::RIGHT)
        change_qty(1)
      elsif Input.repeat?(Input::LEFT)
        change_qty(-1)
      elsif Input.repeat?(Input::R)
        change_qty(10)
      elsif Input.repeat?(Input::L)
        change_qty(-10)
      elsif Input.trigger?(Input::A)
        @cat = (@cat + 1) % @cats.size
        @idx = 0
        @top = 0
        draw
      elsif Input.trigger?(Input::C)
        if n > 0
          it = list[@idx]
          $game_party.gain_item(it, @qty)
          Sound.play_ok
          say(KGMod.t('Given: ') + it.name + ' x' + @qty.to_s)
          draw
        end
      elsif Input.trigger?(Input::B) || mp
        Sound.play_cancel
        finish
      end
    rescue Exception => e
      KGMod.log(e)
      finish
    end
  end
end
