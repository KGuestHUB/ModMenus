# encoding: utf-8
unless defined?(KGMod_Loaded)
KGMod_Loaded = true
module KGMod
  OPT = {
    :god => false, :mp => false, :ap => false, :gold => false, :ohk => false,
    :noenc => false, :wall => false, :speed => false, :gspeed => false,
    :savea => false, :menua => false, :auto => false,
    :eap => false, :escape => false, :chant => false,
    :atb => false, :enatb => false, :nosym => false, :dash => false
  }
  CFG = { :lang => 0, :key => 0, :color => 0, :spd => 2,
          :atbm => 3, :enm => 20, :psize => 0, :mv => 0 }
  NUMK = [[:atbm, 1, 20], [:enm, 1, 100], [:psize, 0, 8], [:mv, 0, 10]]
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
    'Error: ' => 'Hata: ',
    'Party' => 'Takım',
    'In Party' => 'Takımda', 'Playing' => 'Oynatılıyor', 'Event is running' => 'Başka bir olay çalışıyor',
    'Loading...' => 'Yükleniyor...', 'Search' => 'Ara', 'Cutscene' => 'Ara Sahne', 'Play Cutscene' => 'Ara Sahne Oynat', 'Play Animated Cutscene' => 'Animasyonlu Ara Sahne Oynat',
    'Up/Down: select  Enter: add' => 'Yukarı/Aşağı: seç  Enter: ekle',
    'Up/Down: select  Enter: remove' => 'Yukarı/Aşağı: seç  Enter: çıkar',
    'Type to search   Up/Down: select   Enter: play   Esc: back' => 'Yazarak ara   Yukarı/Aşağı: seç   Enter: oynat   Esc: geri',
    'Heal Party' => 'Takımı İyileştir', 'Give EXP' => 'EXP Ver',
    'Add Party Member' => 'Takıma Üye Ekle', 'Remove Party Member' => 'Takımdan Üye Çıkar',
    'Party Size Limit' => 'Takım Boyutu Sınırı', 'Set Stat (All Members)' => 'Stat Ayarla (Tüm Üyeler)',
    'Set Sins' => 'Sins Ayarla', 'Give All Key Items' => 'Tüm Anahtar Eşyaları Ver',
    'Add 99 Candy' => '99 Candy Ekle', 'Cheap Synthesis' => 'Ucuz Sentez',
    'Enemy AP Lock' => 'Düşman AP Kilidi', 'Full AP At Battle Start' => 'Savaş Başında Tam AP',
    'Always Escape' => 'Her Zaman Kaçış', 'Instant Chant' => 'Anında Büyü',
    'ATB Speed Boost' => 'ATB Hız Artışı', 'ATB Speed Multiplier' => 'ATB Hız Çarpanı',
    'Slow Enemy ATB' => 'Düşman ATB Yavaşlat', 'Enemy ATB Speed %' => 'Düşman ATB Hızı %',
    'Enemies HP To 1' => 'Düşman Canı 1 Yap', 'Reward Multiplier' => 'Ödül Çarpanı',
    'Ignore Enemy Symbols' => 'Düşman Sembollerini Yoksay', 'Always Dash' => 'Hep Koş',
    'Move Speed Bonus' => 'Hareket Hızı Bonusu', 'Teleport To Map' => 'Haritaya Işınlan',
    'Set Variable' => 'Değişken Ayarla', 'Set Switch' => 'Anahtar Ayarla',
    'Sins' => 'Sins', 'EXP' => 'EXP', 'Actor ID' => 'Aktör ID', 'Size (0 = Default)' => 'Boyut (0 = Varsayılan)',
    'Stat ID' => 'Stat ID', 'Value' => 'Değer', 'Multiplier' => 'Çarpan', 'Percent' => 'Yüzde',
    'Multiplier (1 = Default)' => 'Çarpan (1 = Varsayılan)', 'Bonus (0 = Default)' => 'Bonus (0 = Varsayılan)',
    'Map ID' => 'Harita ID', 'Variable ID' => 'Değişken ID', 'Switch ID' => 'Anahtar ID',
    'Value (0 Off, 1 On)' => 'Değer (0 Kapalı, 1 Açık)',
    'Max HP' => 'Maks HP', 'Max MP' => 'Maks MP', 'Attack' => 'Saldırı', 'Defense' => 'Savunma',
    'Magic' => 'Büyü', 'Magic Def' => 'Büyü Savunma', 'Agility' => 'Çeviklik', 'Luck' => 'Şans',
    'Sins set to ' => 'Sins ayarlandı: ', 'EXP given: ' => 'EXP verildi: ', 'Added: ' => 'Eklendi: ',
    'Removed: ' => 'Çıkarıldı: ', 'Invalid ID' => 'Geçersiz ID', 'Party needs 1 member' => 'Takımda en az 1 üye olmalı',
    'Stat set' => 'Stat ayarlandı', 'Map not found' => 'Harita bulunamadı', 'Teleporting' => 'Işınlanıyor',
    'Party healed' => 'Takım iyileşti', 'Fix Black Screen' => 'Siyah Ekranı Düzelt', 'Screen fixed' => 'Ekran düzeltildi', 'Enemy HP set to 1' => 'Düşman canı 1 yapıldı',
    'Key items given: ' => 'Anahtar eşya verildi: ', 'Candy added' => 'Candy eklendi',
    'Synthesis made cheap' => 'Sentez ucuzlatıldı', 'Not found' => 'Bulunamadı', 'Saved' => 'Kaydedildi',
    'Variable set' => 'Değişken ayarlandı', 'Switch set' => 'Anahtar ayarlandı', 'Setting saved' => 'Ayar kaydedildi'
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
    'Error: ' => 'Ошибка: ',
    'Party' => 'Отряд',
    'In Party' => 'В отряде', 'Playing' => 'Воспроизведение', 'Event is running' => 'Событие уже идёт',
    'Loading...' => 'Загрузка...', 'Search' => 'Поиск', 'Cutscene' => 'Сцены', 'Play Cutscene' => 'Запуск сцены', 'Play Animated Cutscene' => 'Запуск анимированной сцены',
    'Up/Down: select  Enter: add' => 'Вверх/Вниз: выбор  Enter: добавить',
    'Up/Down: select  Enter: remove' => 'Вверх/Вниз: выбор  Enter: убрать',
    'Type to search   Up/Down: select   Enter: play   Esc: back' => 'Введите для поиска   Вверх/Вниз: выбор   Enter: запуск   Esc: назад',
    'Heal Party' => 'Лечить отряд', 'Give EXP' => 'Дать опыт',
    'Add Party Member' => 'Добавить в отряд', 'Remove Party Member' => 'Убрать из отряда',
    'Party Size Limit' => 'Размер отряда', 'Set Stat (All Members)' => 'Задать стат (все)',
    'Set Sins' => 'Задать Sins', 'Give All Key Items' => 'Все ключевые предметы',
    'Add 99 Candy' => '99 Candy', 'Cheap Synthesis' => 'Дешёвый синтез',
    'Enemy AP Lock' => 'Блок AP врагов', 'Full AP At Battle Start' => 'Полное AP в начале боя',
    'Always Escape' => 'Всегда побег', 'Instant Chant' => 'Мгновенное заклинание',
    'ATB Speed Boost' => 'Ускорение ATB', 'ATB Speed Multiplier' => 'Множитель ATB',
    'Slow Enemy ATB' => 'Замедлить ATB врагов', 'Enemy ATB Speed %' => 'ATB врагов %',
    'Enemies HP To 1' => 'HP врагов = 1', 'Reward Multiplier' => 'Множитель наград',
    'Ignore Enemy Symbols' => 'Игнор символов врагов', 'Always Dash' => 'Всегда бег',
    'Move Speed Bonus' => 'Бонус скорости', 'Teleport To Map' => 'Телепорт на карту',
    'Set Variable' => 'Задать переменную', 'Set Switch' => 'Задать переключатель',
    'Sins' => 'Sins', 'EXP' => 'Опыт', 'Actor ID' => 'ID героя', 'Size (0 = Default)' => 'Размер (0 = по умолчанию)',
    'Stat ID' => 'ID стата', 'Value' => 'Значение', 'Multiplier' => 'Множитель', 'Percent' => 'Процент',
    'Multiplier (1 = Default)' => 'Множитель (1 = обычный)', 'Bonus (0 = Default)' => 'Бонус (0 = обычный)',
    'Map ID' => 'ID карты', 'Variable ID' => 'ID переменной', 'Switch ID' => 'ID переключателя',
    'Value (0 Off, 1 On)' => 'Значение (0 выкл, 1 вкл)',
    'Max HP' => 'Макс HP', 'Max MP' => 'Макс MP', 'Attack' => 'Атака', 'Defense' => 'Защита',
    'Magic' => 'Магия', 'Magic Def' => 'Защита от магии', 'Agility' => 'Ловкость', 'Luck' => 'Удача',
    'Sins set to ' => 'Sins задано: ', 'EXP given: ' => 'Опыт выдан: ', 'Added: ' => 'Добавлен: ',
    'Removed: ' => 'Убран: ', 'Invalid ID' => 'Неверный ID', 'Party needs 1 member' => 'Нужен хотя бы 1 герой',
    'Stat set' => 'Стат задан', 'Map not found' => 'Карта не найдена', 'Teleporting' => 'Телепорт',
    'Party healed' => 'Отряд вылечен', 'Fix Black Screen' => 'Исправить чёрный экран', 'Screen fixed' => 'Экран исправлен', 'Enemy HP set to 1' => 'HP врагов = 1',
    'Key items given: ' => 'Ключевых предметов: ', 'Candy added' => 'Candy добавлено',
    'Synthesis made cheap' => 'Синтез удешевлён', 'Not found' => 'Не найдено',
    'Variable set' => 'Переменная задана', 'Switch set' => 'Переключатель задан'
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
  @actmode = :add
  @close_req = false
  @cuts = nil

  def self.cutmode
    @cutmode
  end

  def self.cutmode=(v)
    @cutmode = v
  end

  def self.actmode
    @actmode
  end

  def self.actmode=(v)
    @actmode = v
  end

  def self.close_req
    @close_req
  end

  def self.close_req=(v)
    @close_req = v
  end

  def self.clean_text(t)
    x = t.to_s.gsub(/\\[Nn]\[\d+\]/, '[Name]').gsub(/\\[A-Za-z]+\[\d+\]/, '').gsub(/\\[\.\|\!\>\<\^\$\{\}]/, '').gsub(/\\[A-Za-z]/, '')
    x = x.gsub("\u300C", '').gsub("\u300D", '').strip
    x
  end

  def self.visual?(list)
    return false if list.size < 8
    pic = 0
    ani = 0
    mv = 0
    list.each do |q|
      c = q.code
      pic += 1 if c == 231 || c == 232
      ani += 1 if c == 212
      mv += 1 if c == 205
    end
    pic > 0 || ani > 0 || mv >= 2
  end

  def self.cut_list
    return @cuts if @cuts
    r = []
    begin
      ce = $data_common_events
      ce.each do |c|
        next if c.nil?
        txt = c.list.select { |q| q.code == 401 }
        vis = visual?(c.list)
        next if txt.empty? && !vis
        first = txt.empty? ? '' : clean_text(txt[0].parameters[0])
        nm = c.name.to_s
        lab = 'Common ' + sprintf('%03d', c.id) + ' | ' + (nm.empty? ? '' : nm + ' | ') + first
        r.push([lab, :ce, c.id, nil, vis, 0, 0, 0])
      end
    rescue Exception => e
      log(e)
    end
    begin
      infos = load_data('Data/MapInfos.rvdata2')
      infos.keys.sort.each do |mid|
        begin
          m = load_data(sprintf('Data/Map%03d.rvdata2', mid))
        rescue Exception
          next
        end
        mn = m.display_name.to_s
        mn = infos[mid].name.to_s if mn.empty?
        m.events.keys.sort.each do |eid|
          ev = m.events[eid]
          ev.pages.each_with_index do |pg, pi|
            txt = pg.list.select { |q| q.code == 401 }
            vis = visual?(pg.list)
            next if txt.empty? && !vis
            next if pg.list.size < 4 && txt.size < 2
            first = txt.empty? ? '' : clean_text(txt[0].parameters[0])
            first = clean_text(txt[1].parameters[0]) if first.empty? && txt.size > 1
            en = ev.name.to_s
            lab = mn + ' | ' + en + ' #' + eid.to_s + ' p' + (pi + 1).to_s + ' | ' + first
            r.push([lab, :ev, eid, pg.list, vis, mid, ev.x, ev.y])
          end
        end
      end
    rescue Exception => e
      log(e)
    end
    @cuts = r
  end

  def self.anim_list
    @anims ||= cut_list.select { |it| it[4] }
  end

  def self.pend
    @pend
  end

  def self.scr
    return $game_map.screen if $game_map && $game_map.respond_to?(:screen)
    $game_screen
  end

  def self.fix_screen
    s = scr
    if s
      s.clear_fade
      s.clear_flash
      s.clear_shake
      s.clear_tone
      s.clear_pictures
    end
    Graphics.brightness = 255
    @watch = nil
  end

  def self.snap_tone
    tn = scr.tone
    [tn.red, tn.green, tn.blue, tn.gray]
  rescue Exception
    nil
  end

  def self.watch_tick
    return unless @watch
    return if @pend
    @watch[1] += 1
    if @watch[1] > 36000
      @watch = nil
      return
    end
    return if @watch[1] < 40
    return unless $game_map && $game_player && $game_message
    return if $game_map.interpreter.running? || $game_message.busy? || $game_player.transfer?
    tone = @watch[0]
    @watch = nil
    s = scr
    s.clear_fade
    s.clear_flash
    s.clear_shake
    s.clear_pictures
    s.tone.set(Tone.new(tone[0], tone[1], tone[2], tone[3])) if tone
    Graphics.brightness = 255
  end

  def self.pend_tick
    return unless @pend
    @pend[3] += 1
    if @pend[3] > 900
      @pend = nil
      return
    end
    return unless $game_player && $game_map
    return if $game_player.transfer?
    return unless $game_map.map_id == @pend[0]
    ip = $game_map.interpreter
    return if ip.running?
    list = @pend[1]
    eid = @pend[2]
    @pend = nil
    ip.setup(list, eid)
  end

  def self.play_cut(it)
    return t('Only on map') unless map_ready?
    if it[1] == :ce
      $game_temp.reserve_common_event(it[2])
      @watch = [snap_tone, 0]
      return t('Playing')
    end
    ip = $game_map.interpreter
    return t('Event is running') if ip.running?
    @watch = [snap_tone, 0]
    if $game_map.map_id == it[5]
      ip.setup(it[3], it[2])
    else
      @pend = [it[5], it[3], it[2], 0]
      $game_player.reserve_transfer(it[5], it[6], it[7], 2)
    end
    t('Playing')
  end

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

  def self.run_modal(cls)
    sc = cls.new
    sc.modal = true
    @modal += 1
    n = 0
    begin
      sc.start
      until sc.done?
        f = Graphics.frame_count
        pk = down?(menu_vk)
        n += 1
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
    ensure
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
        NUMK.each { |k, a, b| f.puts(k.to_s + '=' + CFG[k].to_s) }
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
      NUMK.each do |k, a, b|
        n = h[k.to_s].to_i
        CFG[k] = n if h.has_key?(k.to_s) && n >= a && n <= b
      end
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

  def self.fill_ap
    return false unless Object.const_defined?(:ATB) && ATB.const_defined?(:MAX_AP)
    return false unless $game_party && $game_party.in_battle
    mx = ATB::MAX_AP
    $game_party.members.each do |a|
      begin
        next unless a.alive?
        a.ap = mx if a.ap.is_a?(Numeric) && a.ap < mx
      rescue Exception => ex
        log(ex)
      end
    end
    true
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

  NUMS = {
    :gold => ['Set Gold', [['Gold', MAX_GOLD, 0]]],
    :speed => ['Set Game Speed', [['Speed', MAX_SPEED, 1]]],
    :sins => ['Set Sins', [['Sins', 99999999, 0]]],
    :exp => ['Give EXP', [['EXP', 99999999, 0]]],
    :psize => ['Party Size Limit', [['Size (0 = Default)', 8, 0]]],
    :setstat => ['Set Stat (All Members)', [['Stat ID', 7, 0], ['Value', 999999, 0]]],
    :atbm => ['ATB Speed Multiplier', [['Multiplier', 20, 1]]],
    :enm => ['Enemy ATB Speed %', [['Percent', 100, 1]]],
    :mv => ['Move Speed Bonus', [['Bonus (0 = Default)', 10, 0]]],
    :tp => ['Teleport To Map', [['Map ID', 999, 1], ['X', 999, 0], ['Y', 999, 0]]]
  }
  NUMACT = { :setgold => :gold, :setspeed => :speed, :setsins => :sins, :exp => :exp,
             :psize => :psize,
             :setstat => :setstat, :setatb => :atbm, :setenatb => :enm,
             :setmv => :mv, :tp => :tp }
  SINS_VAR = 38
  STAT_NAMES = ['Max HP', 'Max MP', 'Attack', 'Defense', 'Magic', 'Magic Def', 'Agility', 'Luck']

  def self.num_init(kind, fi, vals)
    begin
      case kind
      when :gold then return $game_party.gold
      when :speed then return CFG[:spd]
      when :sins then return $game_variables[SINS_VAR].to_i
      when :atbm then return CFG[:atbm]
      when :enm then return CFG[:enm]
      when :mv then return CFG[:mv]
      when :psize then return CFG[:psize]
      when :tp
        return $game_map.map_id if fi == 0
        return $game_player.x if fi == 1
        return $game_player.y
      when :setstat
        return 0 if fi == 0
        a = $game_party.members[0]
        return a ? a.param(vals[0]) : 0
      end
    rescue Exception
    end
    0
  end

  def self.num_preview(kind, fi, n)
    begin
      case kind
      when :setstat
        return fi == 0 && n >= 0 && n < 8 ? t(STAT_NAMES[n]) : ''
      end
    rescue Exception
    end
    ''
  end

  def self.apply_num(kind, v)
    case kind
    when :gold
      $game_party.instance_variable_set(:@gold, v[0])
      return t('Gold set to ') + v[0].to_s
    when :speed
      CFG[:spd] = v[0]
      save
      return t('Speed set to ') + v[0].to_s + 'x'
    when :sins
      $game_variables[SINS_VAR] = v[0]
      return t('Sins set to ') + v[0].to_s
    when :exp
      $game_party.members.each { |a| a.gain_exp(v[0]) }
      return t('EXP given: ') + v[0].to_s
    when :setstat
      $game_party.members.each do |a|
        cur = a.param(v[0])
        a.add_param(v[0], v[1] - cur)
        a.refresh
      end
      return t('Stat set')
    when :tp
      return t('Only on map') unless map_ready?
      ok = true
      begin
        load_data(sprintf('Data/Map%03d.rvdata2', v[0]))
      rescue Exception
        ok = false
      end
      return t('Map not found') unless ok
      $game_player.reserve_transfer(v[0], v[1], v[2], 2)
      return t('Teleporting')
    else
      CFG[kind] = v[0]
      save
      return t('Setting saved')
    end
  end

  def self.heal_party
    $game_party.members.each { |a| a.recover_all }
  end

  def self.give_keys
    n = 0
    $data_items.each do |it|
      next if it.nil? || it.name.nil? || it.name.empty?
      next unless it.itype_id == 2
      next if $game_party.item_number(it) > 0
      $game_party.gain_item(it, 1)
      n += 1
    end
    n
  end

  def self.give_candy
    it = $data_items[49]
    return false unless it
    $game_party.gain_item(it, 99)
    true
  end

  def self.cheap_synth
    return false unless Object.const_defined?(:WD_itemsynthesis_ini)
    m = WD_itemsynthesis_ini
    [:I_recipe, :W_recipe, :A_recipe].each do |c|
      next unless m.const_defined?(c)
      m.const_get(c).each do |r|
        next unless r.is_a?(Array)
        r[0] = 0 if r[0].is_a?(Integer)
        r[1..-1].each { |x| x[2] = 1 if x.is_a?(Array) && x[2].is_a?(Integer) }
      end
    end
    true
  end

  def self.lock_enemy_ap
    return unless $game_party && $game_party.in_battle && $game_troop
    $game_troop.members.each do |e|
      begin
        e.ap = 0 if e.ap.is_a?(Numeric) && e.ap > 0
      rescue Exception
      end
    end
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
    if @modal == 0
      fill_ap if OPT[:ap]
      lock_enemy_ap if OPT[:eap]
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
      if !KGMod.modal? && ((!@kg_main && is_a?(Scene_Map)) || (Object.const_defined?(:Scene_Battle) && is_a?(Scene_Battle)))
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
      KGMod.pend_tick
      KGMod.watch_tick
    rescue Exception => e
      KGMod.log(e)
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
    s += 1.5 if KGMod::OPT[:speed]
    s += KGMod::CFG[:mv] * 0.5 if KGMod::CFG[:mv] > 0
    s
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

  def terminate
    if @modal
      dispose_all_windows
      dispose_main_viewport
    else
      super
    end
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
    ['Player', [[:god, 'God Mode'], [:mp, 'Infinite MP'], [:ap, 'Infinite AP'],
                [:stats, 'Max All Stats'], [:skills, 'Learn All Skills'], [:states, 'Remove All States']]],
    ['Party', [[:heal, 'Heal Party'], [:lvup, 'Level Up Party (+1)'], [:lvup10, 'Level Up Party (+10)'],
               [:exp, 'Give EXP'], [:addactor, 'Add Party Member'],
               [:delactor, 'Remove Party Member'], [:psize, 'Party Size Limit'],
               [:setstat, 'Set Stat (All Members)']]],
    ['Economy', [[:gold, 'Infinite Gold'], [:setgold, 'Set Gold'], [:setsins, 'Set Sins']]],
    ['Items', [[:give, 'Give Item'], [:items, 'Add 99 All Items'],
               [:equips, 'Add 99 All Weapons/Armor'], [:candy, 'Add 99 Candy'],
               [:keys, 'Give All Key Items'], [:synth, 'Cheap Synthesis'], [:reset, 'Reset Inventory']]],
    ['Combat', [[:ohk, 'One Hit Kill'], [:noenc, 'No Encounters'],
                [:kill, 'Kill Enemies (In Battle)'], [:win, 'Instant Win'],
                [:eap, 'Enemy AP Lock'],
                [:escape, 'Always Escape'], [:chant, 'Instant Chant'],
                [:atb, 'ATB Speed Boost'], [:setatb, 'ATB Speed Multiplier'],
                [:enatb, 'Slow Enemy ATB'], [:setenatb, 'Enemy ATB Speed %']]],
    ['Movement', [[:wall, 'Noclip (Walk Through Walls)'], [:speed, 'Fast Walk'],
                  [:dash, 'Always Dash'], [:setmv, 'Move Speed Bonus'],
                  [:nosym, 'Ignore Enemy Symbols'], [:tp, 'Teleport To Map'],
                  [:savepos, 'Save Position'], [:gopos, 'Load Position']]],
    ['World', [[:gspeed, 'Game Speed'], [:setspeed, 'Set Game Speed'],
               [:savea, 'Save Anywhere'], [:menua, 'Menu Anywhere'],
               [:fixscreen, 'Fix Black Screen']]],
    ['Cutscene', [[:cutscene, 'Play Cutscene'], [:animcut, 'Play Animated Cutscene']]],
    ['Settings', [[:lang, 'Language'], [:key, 'Menu Key'], [:color, 'Menu Color'],
                  [:auto, 'Auto Config Save'], [:hot, 'Hotkeys (Ctrl + 1-8)']]]
  ]
  VIS = 10

  def initialize
    w = [580, Graphics.width - 16].min
    h = LH * (VIS + 1) + 32
    super((Graphics.width - w) / 2, (Graphics.height - h) / 2, w, h)
    @sec = 0
    @index = 0
    @top = 0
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
    @top = @index if @index < @top
    @top = @index - VIS + 1 if @index >= @top + VIS
    @top = 0 if @top < 0
    refresh
  end

  def switch(d)
    @sec = (@sec + d) % SECTIONS.size
    @index = 0
    @top = 0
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
    elsif sym == :setatb
      t + ': ' + KGMod::CFG[:atbm].to_s + 'x'
    elsif sym == :setenatb
      t + ': ' + KGMod::CFG[:enm].to_s + '%'
    elsif sym == :setmv
      t + ': ' + KGMod::CFG[:mv].to_s
    elsif sym == :psize
      t + ': ' + (KGMod::CFG[:psize] > 0 ? KGMod::CFG[:psize].to_s : KGMod.t('Default'))
    else
      t
    end
  end

  def refresh
    contents.clear
    cw = contents.width / SECTIONS.size
    contents.font.size = SECTIONS.size > 8 ? 13 : (SECTIONS.size > 7 ? 14 : 16)
    SECTIONS.each_with_index do |sc, i|
      if i == @sec
        contents.fill_rect(i * cw + 2, 0, cw - 4, LH, KGMod.hl)
      end
      contents.draw_text(i * cw, 0, cw, LH, KGMod.t(sc[0]), 1)
    end
    contents.fill_rect(0, LH + 2, contents.width, 1, Color.new(255, 255, 255, 120))
    contents.font.size = 18
    entries.each_with_index do |it, i|
      next if i < @top || i >= @top + VIS
      y = (i - @top + 1) * LH + 6
      if i == @index
        contents.fill_rect(0, y, contents.width, LH, Color.new(255, 255, 255, 70))
      end
      contents.draw_text(6, y, contents.width - 12, LH, label(it[0], it[1]))
    end
    if entries.size > VIS
      contents.font.size = 12
      contents.draw_text(0, LH + 4, contents.width - 6, 14, (@index + 1).to_s + '/' + entries.size.to_s, 2)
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
      if KGMod.close_req
        KGMod.close_req = false
        finish
        return
      end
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
    if KGMod::NUMACT[k]
      if k == :tp && !KGMod.map_ready?
        say(KGMod.t('Only on map'))
        return
      end
      KGMod.numreq = KGMod::NUMACT[k]
      push(Scene_KGNumber)
      @win.refresh
      refresh_note
      return
    end
    case k
    when :addactor
      KGMod.actmode = :add
      push(Scene_KGActor)
      refresh_note
    when :delactor
      KGMod.actmode = :del
      push(Scene_KGActor)
      refresh_note
    when :cutscene
      if in_battle?
        say(KGMod.t('Only on map'))
      else
        KGMod.cutmode = :all
        push(Scene_KGCut)
        refresh_note
      end
    when :animcut
      if in_battle?
        say(KGMod.t('Only on map'))
      else
        KGMod.cutmode = :anim
        push(Scene_KGCut)
        refresh_note
      end
    when :fixscreen
      KGMod.fix_screen
      say(KGMod.t('Screen fixed'))
    when :heal
      KGMod.heal_party
      say(KGMod.t('Party healed'))
    when :keys
      say(KGMod.t('Key items given: ') + KGMod.give_keys.to_s)
    when :candy
      say(KGMod.give_candy ? KGMod.t('Candy added') : KGMod.t('Not found'))
    when :synth
      say(KGMod.cheap_synth ? KGMod.t('Synthesis made cheap') : KGMod.t('Not found'))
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
    @spec = KGMod::NUMS[@kind]
    @fields = @spec[1]
    @fi = 0
    @vals = []
    w = [420, Graphics.width - 16].min
    @win = Window_Base.new((Graphics.width - w) / 2, (Graphics.height - 140) / 2, w, 140)
    @win.create_contents
    KGMod.tint(@win)
    set_field
  end

  def set_field
    f = @fields[@fi]
    @max = f[1]
    @min = f[2]
    @buf = KGMod.num_init(@kind, @fi, @vals).to_s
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
    c.draw_text(4, 0, c.width - 8, 24, KGMod.t(@spec[0]))
    v = @buf.empty? ? '0' : @buf
    f = @fields[@fi]
    pre = KGMod.num_preview(@kind, @fi, v.to_i)
    c.draw_text(4, 32, c.width - 8, 24, KGMod.t(f[0]) + ': ' + v + '_' + (pre.empty? ? '' : '   ' + pre))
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
        n = [[@buf.to_i, @max].min, @min].max
        @vals.push(n)
        Sound.play_ok
        if @fi + 1 < @fields.size
          @fi += 1
          set_field
        else
          KGMod.note = KGMod.apply_num(@kind, @vals)
          finish
        end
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

class Scene_KGActor < Scene_Base
  include KGScene
  LH = 22

  def start
    super
    KGMod.ui_enter
    kg_background
    @mode = KGMod.actmode
    @idx = 0
    @top = 0
    @msg = Window_Base.new(0, 0, Graphics.width, 56)
    @msg.create_contents
    h = [Graphics.height - 64, 300].min
    @rows = (h - 32) / LH
    @win = Window_Base.new(0, 60, Graphics.width, h)
    @win.create_contents
    KGMod.tint(@msg)
    KGMod.tint(@win)
    build
    say(KGMod.t(@mode == :add ? 'Up/Down: select  Enter: add' : 'Up/Down: select  Enter: remove'))
    draw
  end

  def terminate
    super
    KGMod.ui_leave
    @bg.dispose if @bg
    @win.dispose if @win
    @msg.dispose if @msg
  end

  def build
    if @mode == :add
      @list = $data_actors.select { |a| !a.nil? && !a.name.nil? && !a.name.empty? }
    else
      @list = $game_party.members.map { |m| $data_actors[m.id] }.compact
    end
    @idx = @list.size - 1 if @idx >= @list.size
    @idx = 0 if @idx < 0
  end

  def say(t)
    @msg.contents.clear
    @msg.contents.font.size = 14
    @msg.contents.draw_text(4, 0, @msg.contents.width - 8, 24, t)
  end

  def draw
    c = @win.contents
    c.clear
    c.font.size = 18
    @list.each_with_index do |a, i|
      next if i < @top || i >= @top + @rows
      y = (i - @top) * LH
      if i == @idx
        c.fill_rect(0, y, c.width, LH, Color.new(255, 255, 255, 70))
      end
      c.draw_text(6, y, c.width - 90, LH, a.id.to_s + '  ' + a.name.to_s)
      if @mode == :add && $game_party.members.any? { |m| m.id == a.id }
        c.draw_text(0, y, c.width - 6, LH, KGMod.t('In Party'), 2)
      end
    end
  end

  def fix_scroll
    @top = @idx if @idx < @top
    @top = @idx - @rows + 1 if @idx >= @top + @rows
    @top = 0 if @top < 0
  end

  def update
    super
    begin
      mp = KGMod.menu_pressed?
      if kg_hold_close
        finish
        return
      end
      n = @list.size
      if Input.repeat?(Input::DOWN) && n > 0
        @idx = (@idx + 1) % n
        fix_scroll
        draw
      elsif Input.repeat?(Input::UP) && n > 0
        @idx = (@idx - 1) % n
        fix_scroll
        draw
      elsif Input.trigger?(Input::C)
        if n > 0
          a = @list[@idx]
          if @mode == :add
            $game_party.add_actor(a.id)
            say(KGMod.t('Added: ') + a.name.to_s)
          elsif $game_party.members.size <= 1
            say(KGMod.t('Party needs 1 member'))
          else
            $game_party.remove_actor(a.id)
            say(KGMod.t('Removed: ') + a.name.to_s)
          end
          $game_player.refresh if $game_player
          Sound.play_ok
          build
          fix_scroll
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

class Scene_KGCut < Scene_Base
  include KGScene
  LH = 22
  KEYS = (0x30..0x39).to_a + (0x41..0x5A).to_a + [0x20, 0xBD, 0xBE, 0xBC]
  CH = { 0x20 => ' ', 0xBD => '-', 0xBE => '.', 0xBC => ',' }

  def start
    super
    KGMod.ui_enter
    kg_background
    @idx = 0
    @top = 0
    @q = ''
    @msg = Window_Base.new(0, 0, Graphics.width, 56)
    @msg.create_contents
    h = [Graphics.height - 64, 320].min
    @rows = (h - 32) / LH - 1
    @win = Window_Base.new(0, 60, Graphics.width, h)
    @win.create_contents
    KGMod.tint(@msg)
    KGMod.tint(@win)
    say(KGMod.t('Loading...'))
    Graphics.update
    @all = KGMod.cutmode == :anim ? KGMod.anim_list : KGMod.cut_list
    KEYS.each { |k| KGMod.edge?(k, :cut) }
    KGMod.edge?(0x0D, :cut)
    KGMod.edge?(0x1B, :cut)
    KGMod.edge?(0x08, :cut)
    filter
    say(KGMod.t('Type to search   Up/Down: select   Enter: play   Esc: back'))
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

  def filter
    q = @q.downcase
    if q.empty?
      @list = @all
    else
      ws = q.split(' ')
      @list = @all.select do |it|
        l = it[0].downcase
        ws.all? { |w| l.include?(w) }
      end
    end
    @idx = 0
    @top = 0
  end

  def draw
    c = @win.contents
    c.clear
    c.font.size = 18
    c.fill_rect(0, 0, c.width, LH, Color.new(0, 0, 0, 110))
    c.draw_text(6, 0, c.width - 90, LH, KGMod.t('Search') + ': ' + @q + '_')
    c.draw_text(0, 0, c.width - 6, LH, @list.size.to_s + '/' + @all.size.to_s, 2)
    c.font.size = 16
    @list.each_with_index do |it, i|
      next if i < @top || i >= @top + @rows
      y = (i - @top + 1) * LH
      if i == @idx
        c.fill_rect(0, y, c.width, LH, Color.new(255, 255, 255, 70))
      end
      c.draw_text(6, y, c.width - 12, LH, it[0])
    end
  end

  def fix_scroll
    @top = @idx if @idx < @top
    @top = @idx - @rows + 1 if @idx >= @top + @rows
    @top = 0 if @top < 0
  end

  def update
    super
    begin
      mp = KGMod.menu_pressed?
      if kg_hold_close
        finish
        return
      end
      changed = false
      KEYS.each do |vk|
        if KGMod.edge?(vk, :cut)
          ch = CH[vk] ? CH[vk] : vk.chr.downcase
          @q = @q + ch if @q.size < 40
          changed = true
        end
      end
      if KGMod.edge?(0x08, :cut) && @q.size > 0
        @q = @q[0, @q.size - 1]
        changed = true
      end
      if changed
        filter
        draw
        return
      end
      n = @list.size
      if Input.repeat?(Input::DOWN) && n > 0
        @idx = (@idx + 1) % n
        fix_scroll
        draw
      elsif Input.repeat?(Input::UP) && n > 0
        @idx = (@idx - 1) % n
        fix_scroll
        draw
      elsif Input.repeat?(Input::RIGHT) && n > 0
        @idx = [@idx + 10, n - 1].min
        fix_scroll
        draw
      elsif Input.repeat?(Input::LEFT) && n > 0
        @idx = [@idx - 10, 0].max
        fix_scroll
        draw
      elsif KGMod.edge?(0x0D, :cut)
        if n > 0
          r = KGMod.play_cut(@list[@idx])
          if r == KGMod.t('Playing')
            KGMod.close_req = true
            finish
          else
            say(r)
          end
        end
      elsif KGMod.edge?(0x1B, :cut) || mp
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

if Object.const_defined?(:ATB)
  class Game_Battler < Game_BattlerBase
    if method_defined?(:ap_gain_point)
      alias kg_ap_gain_point ap_gain_point
      def ap_gain_point
        r = kg_ap_gain_point
        begin
          if actor?
            r = r * KGMod::CFG[:atbm] if KGMod::OPT[:atb]
          elsif enemy?
            r = r * KGMod::CFG[:enm] / 100.0 if KGMod::OPT[:enatb]
          end
        rescue Exception
        end
        r
      end
    end
    if method_defined?(:set_chant)
      alias kg_set_chant set_chant
      def set_chant(object)
        kg_set_chant(object)
        begin
          @chant_count = @max_chant_count if KGMod::OPT[:chant] && actor? && @max_chant_count
        rescue Exception
        end
      end
    end
  end
end

class << BattleManager
  if method_defined?(:make_escape_ratio)
    alias kg_make_escape_ratio make_escape_ratio
    def make_escape_ratio
      kg_make_escape_ratio
      @escape_ratio = 1.0 if KGMod::OPT[:escape]
    end
  end
end

class Game_Party
  alias kg_max_battle_members max_battle_members
  def max_battle_members
    n = KGMod::CFG[:psize]
    n > 0 ? n : kg_max_battle_members
  end
end

class Game_Event < Game_Character
  if method_defined?(:active_symbol_encount?)
    alias kg_active_symbol_encount active_symbol_encount?
    def active_symbol_encount?
      return false if KGMod::OPT[:nosym]
      kg_active_symbol_encount
    end
  end
end

class Game_Player
  alias kg_dash_q dash?
  def dash?
    begin
      if KGMod::OPT[:dash] && !@move_route_forcing && !$game_map.disable_dash? && !vehicle
        return true
      end
    rescue Exception
    end
    kg_dash_q
  end
end
end
