# Moonlight Android Project Guide (AGENTS)

Bu hujjat loyiha ichida kod yozish, refaktor qilish va yangi funksiyalarni
qo'shish jarayonini bir xil standartda olib borish uchun yozilgan.

## 1) Project Goals

- Asosiy maqsad: barqaror, tezkor, past latency game streaming.
- Kodni modulga ajratib, keyingi o'zgarishlarni xavfsiz qilish.
- UI/UX yangilanishlarini streaming yadrosidan mustaqil rivojlantirish.
- Android native yo'nalishni birinchi o'ringa qo'yish.

## 2) Current Architecture (High Level)

- `app/src/main/java/com/limelight/*`:
  Android app logic (Activity, Service, UI, settings, discovery, network).
- `app/src/main/jni/moonlight-core/*`:
  Native streaming bridge va low-level ishlov.
- `app/src/main/jni/moonlight-core/moonlight-common-c/*`:
  Stream protokoli uchun common C kutubxona (submodule).
- `app/src/main/jni/evdev_reader/*`:
  Root flavor uchun input capture native qismi.
- `app/src/root` va `app/src/nonRoot`:
  Flavor-specific Android manifest va kod.
- `flutter-shell/*`:
  Flutter UI shell (Android+iOS), native bridge orqali Moonlight app bilan gaplashadi.

## 3) Layering Rules

- UI layer (`Activity`, `Fragment`, adapterlar):
  faqat rendering, user interaction, navigation.
- Domain/Service layer (`computers`, `discovery`, stream orchestration):
  business logic shu qatlamda bo'ladi.
- Data/Transport layer (`nvstream/http`, DB managerlar):
  tashqi manbalar bilan ishlash (network, db, discovery).
- Native bridge layer (`jni`, `MoonBridge`):
  C/JNI interop, decode/input/audio pipeline.

Qat'iy qoida:
- `Activity` ichida network, DB yoki murakkab stream qaror logikasi bo'lmasin.
- UI -> Service/UseCase -> Data/Bridge yo'nalishi saqlansin.

## 4) Refactor Principles

- Katta refaktorni kichik PR/commitlarga bo'ling.
- Har bir o'zgarish bitta maqsadga xizmat qilsin.
- Public behavior o'zgarsa, README yoki changelog yangilansin.
- Legacy classni bir zumda o'chirmang, avval adapter/bridge qatlami kiriting.
- Naming aniq bo'lsin: `*Manager`, `*Repository`, `*Controller`, `*Bridge`.

## 5) API Integration Rules

- API clientlar bitta joyda bo'lsin (`data` yoki `network` qatlami).
- Timeout, retry, error mapping markazlashgan bo'lsin.
- UI qatlamiga xom exception chiqmasin, typed result chiqsin.
- Konfiguratsiya (`baseUrl`, feature flags) markazlashgan bo'lsin.

## 6) Code Organization Targets (Incremental)

Yangi kod qo'shilganda quyidagi yo'nalishga yaqinlashtiring:

- `com.limelight.features.*` - feature-level UI/domain
- `com.limelight.core.*` - umumiy utility, logging, threading
- `com.limelight.data.*` - network/db/repository
- `com.limelight.streaming.*` - stream session va playback orchestration
- `com.limelight.platform.*` - Android specific bindinglar

Eslatma: mavjud paketlarni birdaniga ko'chirmang; bosqichma-bosqich migratsiya qiling.

## 7) Change Workflow (Must Follow)

1. O'zgarish scope va riskni yozib oling.
2. Tegishli qatlamda interface yarating (agar kerak bo'lsa).
3. Implementation qo'shing.
4. Mavjud kodni yangi implementationga ulab, eski yo'lni fallback qiling.
5. Minimal test (manual yoki automated) bilan tekshiring.
6. Hujjatni yangilang (README yoki shu fayl bo'limi).

## 8) Testing Baseline

- Build check: `./gradlew assemble`
- Lint check: `./gradlew lint`
- Imkon bo'lsa: `./gradlew test`

Har katta refaktordan keyin kamida `assemble + lint` o'tishi kerak.

## 9) Flutter Strategy (If Needed Later)

- Flutter faqat UI shell sifatida ishlatiladi.
- Streaming core native qoladi (Android JNI, iOS native bridge).
- Shared business logic kerak bo'lsa platform-neutral layerga ajratiladi.
- Touch/gamepad stream input native qatlamda qoladi.

## 10) Definition of Done

- Kod arxitekturaga mos qatlamga joylashtirilgan.
- Yangi kod oldingi behaviorni buzmagan.
- Build/lint o'tgan.
- O'zgarish hujjatlangan.
