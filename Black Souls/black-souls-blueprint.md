# Black Souls - K.G Mod Menu Blueprint (v5)

Oyun: BLACK SOULS (RPG Maker VX Ace, Steam AppID 3755860, Game.rgss3a, RGSS301)
Tur: Internal (oyunun icinde calisan Ruby scripti)
Kurulum (bagimsiz paket): 1_INSTALL.bat (Windows'un kendi PowerShell'i + C#; Python, .NET SDK, Java gerekmez). Yedek: Game.rgss3a.kgbak. Kaldirma: 2_UNINSTALL.bat (yedegi geri yukler, yedek yoksa veya yedek de yamaliysa Game.rgss3a icinden KG Mod Menu scriptini siler). Yedek yol: 1B_INSTALL_dotnet.bat (sadece .NET 8 SDK varsa)
KG Trainer PC 1.28.0: Steam kutuphanelerinde otomatik yol bulma, Open'da otomatik patch + oyunu baslatma, Trash/Remove'da orijinal Game.rgss3a geri yuklenir, "Remove mods on exit" acikken cikista geri yuklenir
Tus: Insert (menuden degistirilebilir: Insert, Home, End, Delete, F6, F7, F8)
Kontrol: Yukari/Asagi sec, Sol/Sag bolum, Enter/Z kullan, Insert/X kapat (Insert'i 0.5 sn basili tutmak her ekranda zorla kapatir; (bekci thread kaldirildi, savasta donmayi artiriyor olabilir); sayi giris ekrani da Insert ile kapanir)
Dil: English / Turkce / Russkiy
Savas, harita ve cutscene/olay beklemelerinde acilir ve kapanir (menu artik her zaman kendi dongusunde calisir, sahne yigininda beklemez). Savasta menu savas baslangic mesajinda (Appeared) acilmaz, savas ana dongusune gecince acilir (baslangic mesajinda acilinca donuyordu). Script iki kez yuklenirse ikinci yukleme yok sayilir.
Hata kaydi: kg_error.txt (sadece hata olursa, oyun klasorunde Game.exe'nin yaninda). Gecici teshis: kg_trace.txt (menu her acildiginda ilk adimlari yazar; savasta donma sebebi bulununca kaldirilacak)
Durum: Menu acilisi kullanici tarafindan dogrulandi. Diger tum ozellikler oyunda DENENMEDI; sahte oyun ortaminda (stub) test edildi. Yuzdeler "oyunda calisma ihtimali"dir. KG Trainer WPF entegrasyonu bu ortamda derlenemedi/denenemedi (Core.cs ve patcher derlendi).

## Ozellikler

### Player
- God Mode (toggle): HP dusmesi hp= kancasiyla engellenir, olum durumu eklenemez. %90
- Infinite MP (toggle). %85
- Level Up Party +1 / +10. %80
- Max All Stats: tum parametrelere +500, HP/MP full. %75
- Infinite AP (toggle): AP degerini 10 karede bir maksimumda tutar (menu aciksa ve olay/cutscene calisirken dokunmaz); oyundaki AP'nin ismi bilinmedigi icin ap/max_ap/mmap gibi olasi adlara bakar, bulamazsa 'AP not found' yazar. %60
- Learn All Skills. %70
- Remove All States. %85

### Economy
- Infinite Gold (toggle): 99,999,999'da tutulur, lose_gold da engellenir. %88
- Set Gold: rakam yazarak (en fazla 99,999,999). %85
  Not: ekrandaki "Sins" ayri sistemse etkilenmez.

### Items
- Give Item: kategori, esya, adet (1-99). %85
- Add 99 All Items / All Weapons and Armor. %80
- Reset Inventory (onayli): takili ekipman kalir. %85

### Combat
- One Hit Kill (toggle): isabet %100, kacinma %0, hasar dusman canina esitlenir. Oyunun kendi ozel kacinma/parry sistemi varsa tam calismayabilir. %78
- No Encounters (toggle): encounter ve encounter_none? kancalari. %82
- Kill Enemies (In Battle). %80
- Instant Win. %75

### Movement
- Noclip (toggle): player passable? true doner; @through ayarlanmaz, boylece dusmanlar/olaylar oyuncuya dokunup savas/olay tetikleyebilir. %85
- Fast Walk (toggle). %80
- Save Position / Load Position: haritada konum (harita, x, y, yon) kaydeder; ayni haritada aninda, baska haritadan reserve_transfer ile doner; savasta calismaz, oyun kapaninca silinir. %78

### World
- Game Speed (toggle) + Set Game Speed (1x - 100x, yazarak): Graphics.update atlanarak hizlanir; menu acikken devre disi. Cok yuksek degerde ekran/ses takilabilir. %75
- Save Anywhere. %80
- Menu Anywhere. %80

### Settings
- Language: English / Turkce / Russkiy. %75
- Menu Key. %85
- Menu Color: 16 renk (Default, Blue, Red, Green, Purple, Orange, Dark, Pink, Cyan, Yellow, Teal, Lime, Brown, Indigo, Gray, White). %82
- Auto Config Save (toggle, varsayilan KAPALI): kapaliyken kg_menu.cfg yazilmaz. %85
- Hotkeys: Ctrl+1 God, 2 MP, 3 Gold, 4 OHK, 5 No Encounters, 6 Noclip, 7 Fast Walk, 8 Game Speed (sadece oyun penceresi odaktayken). %78

## Eklenebilecek ozellikler (menude yok)
- Heal Party (HP/MP full + durumlar). %85
- Gain EXP (+1000 / +100000). %75
- Stat editoru (tek tek). %70
- Switch / Variable editoru. %65
- Teleport (harita ve koordinat). %60
- Gold / EXP / Drop carpani. %45-55
- Encounter rate ayari. %70
