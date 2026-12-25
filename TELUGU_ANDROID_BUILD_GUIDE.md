# అక్షర బుటిక్ – తెలుగు Android యాప్

ఈ ప్రాజెక్ట్ తెలుగు UIతో Android APKగా build చేయడానికి సిద్ధం చేసిన Capacitor project.

## అవసరాలు
- Windows PCలో Node.js LTS
- Android Studio (Android SDKతో)

## APK తయారీ
1. ZIP extract చేయండి.
2. `Akshara_Boutique` folderను తెరవండి.
3. `BUILD_ANDROID.bat` పై double-click చేయండి. లేదా terminalలో `npm install`, `npx cap add android`, `npm run android:sync`, `npx cap open android` అమలు చేయండి.
4. Android Studioలో Gradle sync పూర్తయ్యాక **Build > Build Bundle(s) / APK(s) > Build APK(s)** ఎంచుకోండి.
5. APK సాధారణంగా `android/app/build/outputs/apk/debug/app-debug.apk` లో వస్తుంది.
6. APKని ఫోన్‌కు పంపి install చేయండి.

## ముఖ్య గమనిక
ఈ వాతావరణంలో Android SDK/Android Studio లేదు; అందువల్ల ఇక్కడ నేరుగా APK compile చేసి పరీక్షించలేకపోయాం. ఈ ZIP Android Studioలో APK build చేయడానికి source project మాత్రమే.

ప్రస్తుత డేటా ఈ పరికరంలోని app/browser storageలో ఉంటుంది. App uninstall లేదా app data clear చేస్తే డేటా పోవచ్చు. నిజమైన షాప్ వినియోగానికి ముందు backup/cloud sync అమర్చండి.
