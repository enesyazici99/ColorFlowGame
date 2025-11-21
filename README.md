# 🎮 Color Flow Game

Minimalist ve görsel olarak çarpıcı bir iOS bulmaca oyunu. SwiftUI ile geliştirilmiştir.

## 🎯 Oyun Mekaniği

- **Amaç:** Tüm renkli çubukları grid'den çıkararak seviyeyi tamamla
- **Kontrol:** Bir çubuğa dokun, otomatik olarak yönüne doğru sonuna kadar kayar
- **Çarpışma:** Eğer başka bir çubuğa çarparsa, hafif titrer ve eski konumuna döner
- **Çıkış:** Grid dışına çıkan çubuklar kaybolur
- **Hedef:** Minimum hamle ile tüm çubukları grid'den temizle

## 🛠 Teknik Özellikler

### Tech Stack
- **Language:** Swift 5.9+
- **UI Framework:** SwiftUI
- **Minimum iOS:** 16.0
- **Architecture:** MVVM + Clean Architecture

### Dosya Yapısı

```
ColorFlow/
├── App/
│   └── ColorFlowApp.swift          # Ana entry point
├── Managers/
│   └── LevelManager.swift          # Seviye yönetimi
├── Models/
│   ├── GridPosition.swift          # Grid koordinatları
│   ├── StickType.swift             # Çubuk tipleri
│   ├── Stick.swift                 # Çubuk modeli
│   └── Level.swift                 # Seviye modeli
├── ViewModels/
│   └── GameEngine.swift            # Oyun mantığı ve collision logic
└── Views/
    ├── Game/
    │   ├── GameView.swift          # Ana oyun ekranı
    │   ├── StickView.swift         # İnce çubuk görselleştirmesi
    │   └── HUDView.swift           # Üst bar (hamle, butonlar)
    └── Menu/
        ├── MainMenuView.swift      # Ana menü
        └── LevelSelectView.swift   # Seviye seçim
```

## 🎨 Tasarım Özellikleri

### Çubuk Görselleştirmesi
- **İnce çizgiler:** Kalın bloklar yerine minimalist çubuklar
- **Ok işaretleri:** Her çubuğun hareket yönünü gösteren SF Symbols
- **Renk gradyanları:** Her çubuk benzersiz bir renge sahip
- **Glow efektleri:** Çubuklar etrafında yumuşak shadow/glow

### Animasyonlar
- **Hareket:** Spring animasyonları ile akıcı kayma
- **Çarpışma:** Shake efekti ile geçersiz hamle bildirimi
- **Çıkış:** Scale ve opacity ile kaybolma efekti
- **Haptic Feedback:** Her etkileşimde dokunsal geri bildirim

## 🚀 Kurulum

### Xcode ile

1. Projeyi klonla:
```bash
git clone <repo-url>
cd ColorFlowGame
```

2. Xcode ile aç:
```bash
open ColorFlow.xcodeproj
```

3. Simulator seç ve Cmd+R ile çalıştır

### Gereksinimler

- Xcode 15.0+
- iOS 16.0+
- macOS 13.0+ (geliştirme için)

## 🎮 Oyun Özellikleri

### Mevcut
- ✅ 10 örnek seviye (kolay → uzman)
- ✅ Dinamik grid boyutları (5x5'den 11x11'e kadar)
- ✅ Sezgisel dokunmatik kontrol
- ✅ Çarpışma algoritması
- ✅ Undo özelliği
- ✅ Hamle sayacı
- ✅ Seviye tamamlama ekranı (yıldız sistemi)
- ✅ Akıcı animasyonlar

### Gelecek Özellikler (TODO)
- 🔄 Özel çubuk tipleri (Golden, Ice, Bomb)
- 🔄 Ses efektleri
- 🔄 Coin sistemi ve ekonomi
- 🔄 Hint sistemi
- 🔄 AdMob entegrasyonu
- 🔄 IAP (Reklamsız sürüm)
- 🔄 Seviye ilerlemesi kaydı (FileManager)
- 🔄 Tema seçimi (Neon, Pastel, Dark)
- 🔄 Leaderboard

## 🎯 Seviye Tasarımı

Seviyeler şu an hardcoded olarak `LevelManager.swift` içinde tanımlı. İleride `Levels.json` dosyasından yüklenebilir.

### Seviye Yapısı

```swift
Level(
    id: 1,
    name: "Başlangıç",
    gridRows: 5,
    gridCols: 5,
    sticks: [
        Stick(
            position: GridPosition(2, 1),
            length: 3,
            direction: .right,
            orientation: .horizontal,
            color: "#4ECDC4"
        )
    ],
    optimalMoves: 1,
    difficulty: .easy
)
```

## 🧩 Oyun Mantığı

### Hareket Algoritması

1. Kullanıcı çubuğa dokunur
2. `GameEngine.attemptMove()` çağrılır
3. Hedef pozisyon hesaplanır (sonuna kadar git)
4. Çarpışma kontrolü yapılır
5. Eğer çarpışma varsa → Shake animasyonu + geri dön
6. Eğer yol açıksa → Hareket et
7. Grid dışına çıkarsa → Çubuğu kaldır
8. Tüm çubuklar çıktıysa → Seviye tamamlandı!

### Çarpışma Algoritması

```swift
// Her çubuğun kapladığı hücreleri kontrol et
let movedPositions = Set(movedStick.occupiedPositions())

for otherStick in sticks {
    let otherPositions = Set(otherStick.occupiedPositions())
    if !movedPositions.isDisjoint(with: otherPositions) {
        return true // Çarpışma var
    }
}
```

## 📱 Desteklenen Cihazlar

- iPhone (Portrait mode)
- iPad (Tüm yönler)

## 🤝 Katkıda Bulunma

1. Fork'la
2. Feature branch oluştur (`git checkout -b feature/amazing-feature`)
3. Commit'le (`git commit -m 'feat: Add amazing feature'`)
4. Push'la (`git push origin feature/amazing-feature`)
5. Pull Request aç

## 📄 Lisans

Bu proje şu an lisanssızdır.

## 📞 İletişim

Proje hakkında sorularınız için issue açabilirsiniz.

---

**Versiyon:** 1.0.0 (İlk oynanabilir versiyon)
**Durum:** ✅ Oynanabilir
**Son Güncelleme:** 2025
