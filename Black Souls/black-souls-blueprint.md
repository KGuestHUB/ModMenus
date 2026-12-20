# Black Souls - K.G Mod Menu Blueprint (v5)

Oyun: BLACK SOULS (RPG Maker VX Ace, Steam AppID 3755860, Game.rgss3a, RGSS301)
Tur: Internal (oyunun icinde calisan Ruby scripti)
Kurulum (bagimsiz paket): 1_INSTALL.bat (Windows'un kendi PowerShell'i + C#; Python, .NET SDK, Java gerekmez). Yedek: Game.rgss3a.kgbak. Kaldirma: 2_UNINSTALL.bat (yedegi geri yukler, yedek yoksa veya yedek de yamaliysa Game.rgss3a icinden KG Mod Menu scriptini siler). Yedek yol: 1B_INSTALL_dotnet.bat (sadece .NET 8 SDK varsa)
KG Trainer PC 1.28.0: Steam kutuphanelerinde otomatik yol bulma, Open'da otomatik patch + oyunu baslatma, Trash/Remove'da orijinal Game.rgss3a geri yuklenir, "Remove mods on exit" acikken cikista geri yuklenir
Tus: Insert (menuden degistirilebilir: Insert, Home, End, Delete, F6, F7, F8)
Kontrol: Yukari/Asagi sec, Sol/Sag bolum, Enter/Z kullan, Insert/X kapat (Insert'i 0.5 sn basili tutmak her ekranda zorla kapatir; menu modal kapanirken Scene_Base#terminate'in Graphics.freeze'i atlanir (ekran donuk kaliyordu, donma sebebi buydu); sayi giris ekrani da Insert ile kapanir)
Dil: English / Turkce / Russkiy
Savas, harita ve cutscene/olay beklemelerinde acilir ve kapanir (menu artik her zaman kendi dongusunde calisir, sahne yigininda beklemez). Savasta menu ATB bekleme dongusunun icinde de acilir. Script iki kez yuklenirse ikinci yukleme yok sayilir.
Hata kaydi: kg_error.txt (sadece hata olursa, oyun klasorunde Game.exe'nin yaninda).
Durum: Menu acilisi kullanici tarafindan dogrulandi. Diger tum ozellikler oyunda DENENMEDI; sahte oyun ortaminda (stub) test edildi. Yuzdeler "oyunda calisma ihtimali"dir. KG Trainer WPF entegrasyonu bu ortamda derlenemedi/denenemedi (Core.cs ve patcher derlendi).

## Ozellikler

### Player
- God Mode (toggle): HP dusmesi hp= kancasiyla engellenir, olum durumu eklenemez. %90
- Infinite MP (toggle). %85
- Max All Stats: tum parametrelere +500, HP/MP full. %75
- Infinite AP (toggle): oyun ATB savas sistemi kullanir (AP 0..ATB::MAX_AP=4000, Game_Battler#ap); savasta her karede takim uyelerinin AP'si 4000'e (%100) cekilir. Menu aciksa dokunmaz. %80
- Learn All Skills. %70
- Remove All States. %85

### Party
- Heal Party: recover_all. %85
- Level Up Party +1 / +10. %80
- Give EXP: yazilan miktar tum uyelere gain_exp. %80
- Add Party Member / Remove Party Member: isimli liste (Actor ID + isim), Enter ile ekler/cikarir, listede kalip birden fazla islem yapilabilir; son uye cikarilamaz. %80
- Party Size Limit: max_battle_members kancasi (0 = varsayilan). Savas ekraninin duzeni 4'ten fazlayi tasimayabilir. %60
- Set Stat (All Members): stat ID (0 MaxHP, 1 MaxMP, 2 Atk, 3 Def, 4 Mag, 5 MagDef, 6 Agi, 7 Luck) + deger, add_param ile. %72

### Economy
- Infinite Gold (toggle): 99,999,999'da tutulur, lose_gold da engellenir. %88
- Set Gold: rakam yazarak (en fazla 99,999,999). %85
- Set Sins: oyun degiskeni 38 (Prico::Var_Num) yazilir. %80

### Items
- Give Item: kategori, esya, adet (1-99). %85
- Add 99 All Items / All Weapons and Armor. %80
- Add 99 Candy (esya 49, sentez malzemesi). %85
- Give All Key Items (itype_id 2). %78
- Cheap Synthesis: WD_itemsynthesis_ini tariflerinde ucret 0, malzeme adedi 1. Oyun tarifleri baska yerde okuyorsa etkisiz kalabilir. %60
- Reset Inventory (onayli): takili ekipman kalir. %85

### Combat
- One Hit Kill (toggle): isabet %100, kacinma %0, hasar dusman canina esitlenir. Oyunun kendi ozel kacinma/parry sistemi varsa tam calismayabilir. %78
- No Encounters (toggle): encounter ve encounter_none? kancalari. %82
- Kill Enemies (In Battle). %80
- Instant Win. %75
- Enemy AP Lock (toggle): dusman AP'si her karede 0, dusman hareket edemez. %72
- Always Escape (toggle): make_escape_ratio sonrasi 1.0. %78
- Instant Chant (toggle): set_chant sonrasi buyu sayaci tam. %68
- ATB Speed Boost + ATB Speed Multiplier (1-20x): ap_gain_point carpani. %72
- Slow Enemy ATB + Enemy ATB Speed % (1-100): dusman AP kazanimi yuzdesi. %72

### Movement
- Noclip (toggle): player passable? true doner; @through ayarlanmaz, boylece dusmanlar/olaylar oyuncuya dokunup savas/olay tetikleyebilir. %85
- Fast Walk (toggle). %80
- Always Dash (toggle): dash? kancasi. %78
- Move Speed Bonus (0-10): real_move_speed'e +0.5 x deger. %72
- Ignore Enemy Symbols (toggle): active_symbol_encount? false, sembol dusmanlar seni fark etmez. %70
- Teleport To Map: Map ID, X, Y; harita dosyasi yoksa uyarir. Sadece haritada. %75
- Save Position / Load Position: haritada konum (harita, x, y, yon) kaydeder; ayni haritada aninda, baska haritadan reserve_transfer ile doner; savasta calismaz, oyun kapaninca silinir. %78

### World
- Game Speed (toggle) + Set Game Speed (1x - 100x, yazarak): Graphics.update atlanarak hizlanir; menu acikken devre disi. Cok yuksek degerde ekran/ses takilabilir. %75
- Save Anywhere. %80
- Menu Anywhere. %80

### Cutscene
- Play Cutscene: arama cubugu + liste. Yazdikca filtrelenir (kelimeler ve harita/olay adi/ilk metin satiri uzerinde), Yukari/Asagi sec, Sol/Sag 10 satir atla, Enter oynat, Esc geri. Liste: metin iceren ortak olaylar (Common) ve harita olaylari (Harita | Olay #id sayfa | ilk satir). Menu kapanir, olay hemen baslar. Sadece haritada; baska olay calisiyorsa uyarir. Harita olaylari baska bir haritadan oynatildigi icin bazi olay komutlari (kendi-anahtar, karakter hareketi) beklendigi gibi calismayabilir. Oyunun haritasinda olmayan olay isimleri Japonca kalabilir. %65

### Settings
- Language: English / Turkce / Russkiy. %75
- Menu Key. %85
- Menu Color: 16 renk (Default, Blue, Red, Green, Purple, Orange, Dark, Pink, Cyan, Yellow, Teal, Lime, Brown, Indigo, Gray, White). %82
- Auto Config Save (toggle, varsayilan KAPALI): kapaliyken kg_menu.cfg yazilmaz. %85
- Hotkeys: Ctrl+1 God, 2 MP, 3 Gold, 4 OHK, 5 No Encounters, 6 Noclip, 7 Fast Walk, 8 Game Speed (sadece oyun penceresi odaktayken). %78

Not: Combat bolumu 10 satirdan uzun olabilir, ok tuslariyla kayar. Hicbir ozellik gercek oyunda denenmedi, yuzdeler tahmindir.
