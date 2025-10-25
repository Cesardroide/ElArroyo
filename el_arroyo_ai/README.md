# 🐓 El Arroyo AI

**Tu asistente inteligente para gestión de postura de gallos de pelea**

---

## 📱 Acerca del Proyecto

El Arroyo AI es una aplicación móvil diseñada para ayudar a los galleros a gestionar el proceso de postura (preparación) de sus gallos de pelea. La app incluye:

- ✅ **Calendarios inteligentes de postura** con recordatorios
- 🤖 **Asistente AI con RAG** basado en tu conocimiento personal
- 💊 **Inventario de medicamentos** con alertas de stock
- 📚 **Biblioteca de conocimiento** (chats, videos, notas)
- 📊 **Tracking de progreso** día a día
- 🎯 **Generación automática de calendarios** mediante conversación

---

## 🎨 Diseño

**Estilo:** Glassmorphism (efecto vidrio) + Colores vibrantes
**Colores principales:**
- Azul brillante (#3B82F6) - Acciones principales
- Azul oscuro (#1E293B) - Fondo
- Naranja (#F97316) - Acentos
- Verde/Rojo - Estados

**Referencia:** Ver carpeta `/mockups` para diseños completos en HTML

---

## 🚀 Setup del Proyecto

### Prerequisitos

Antes de comenzar, asegúrate de tener instalado:

1. **Flutter SDK** (versión 3.0.0 o superior)
   ```bash
   # Verificar instalación
   flutter --version
   ```

2. **Dart SDK** (viene con Flutter)

3. **Android Studio** o **VS Code** con extensiones de Flutter

4. **Android SDK** (para compilar Android)

5. **Git** (para control de versiones)

---

### Instalación

#### 1. Clonar el repositorio (cuando esté en GitHub)

```bash
git clone https://github.com/tu-usuario/el_arroyo_ai.git
cd el_arroyo_ai
```

#### 2. Instalar dependencias

```bash
flutter pub get
```

#### 3. Generar código (para Hive y JSON)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 4. Verificar que todo esté correcto

```bash
flutter doctor
```

Debes ver algo como:
```
[✓] Flutter (Channel stable, 3.x.x)
[✓] Android toolchain
[✓] Android Studio
[✓] VS Code (opcional)
[✓] Connected device
```

---

### Ejecutar la App

#### En un emulador Android:

1. Abrir Android Studio
2. Iniciar un emulador (AVD Manager)
3. En la terminal:

```bash
flutter run
```

#### En un dispositivo físico:

1. Habilitar "Depuración USB" en tu Android
2. Conectar el dispositivo por USB
3. Verificar conexión:

```bash
flutter devices
```

4. Ejecutar:

```bash
flutter run
```

---

## 📁 Estructura del Proyecto

```
el_arroyo_ai/
├── lib/
│   ├── main.dart                 # Punto de entrada
│   ├── core/                     # Núcleo de la app
│   │   ├── constants/           # Constantes (colores, estilos)
│   │   │   ├── app_colors.dart
│   │   │   └── app_styles.dart
│   │   ├── theme/               # Tema de la app
│   │   │   └── app_theme.dart
│   │   ├── utils/               # Utilidades
│   │   └── services/            # Servicios (API, DB)
│   ├── features/                 # Funcionalidades por módulo
│   │   ├── home/                # Pantalla principal
│   │   ├── chat/                # Chat con IA
│   │   ├── calendar/            # Calendarios
│   │   ├── inventory/           # Inventario
│   │   ├── library/             # Biblioteca
│   │   └── settings/            # Configuración
│   └── shared/                   # Compartido
│       ├── widgets/             # Widgets reutilizables
│       │   ├── glass_card.dart
│       │   └── primary_button.dart
│       └── models/              # Modelos de datos
├── assets/                       # Assets (imágenes, iconos)
│   ├── images/
│   ├── icons/
│   └── animations/
├── test/                         # Tests
├── pubspec.yaml                  # Dependencias
└── README.md                     # Este archivo
```

---

## 🔧 Dependencias Principales

### UI & Diseño
- `flutter` - Framework principal
- `cupertino_icons` - Iconos iOS style
- `flutter_svg` - SVG support
- `lottie` - Animaciones

### State Management
- `provider` - Gestión de estado

### Navegación
- `go_router` - Routing declarativo

### Storage Local
- `shared_preferences` - Preferencias simples
- `hive` - Base de datos local NoSQL

### Backend & API
- `http` / `dio` - Peticiones HTTP
- `firebase_core` - Firebase base
- `firebase_auth` - Autenticación
- `cloud_firestore` - Base de datos
- `firebase_storage` - Almacenamiento

### Utils
- `intl` - Internacionalización y fechas
- `uuid` - Generación de IDs únicos
- `path_provider` - Rutas del sistema

---

## 🎨 Componentes Reutilizables

### GlassCard
Card con efecto glassmorphism (vidrio difuminado):

```dart
GlassCard(
  child: Text('Contenido'),
  onTap: () => print('Tap!'),
)
```

### PrimaryButton
Botón con gradiente y efecto glass:

```dart
PrimaryButton(
  text: 'Consultar IA',
  icon: Icons.chat,
  onPressed: () => navigateToChat(),
)
```

### GlassFAB
Floating Action Button con animación:

```dart
GlassFAB(
  icon: Icons.add,
  onPressed: () => createNew(),
)
```

---

## 🔥 Firebase Setup (Para Backend)

### 1. Crear proyecto en Firebase Console
1. Ir a [Firebase Console](https://console.firebase.google.com/)
2. Crear nuevo proyecto: "El Arroyo AI"
3. Habilitar Google Analytics (opcional)

### 2. Añadir app Android
1. En Firebase Console → "Agregar app" → Android
2. Package name: `com.elarroyoai.app` (o el que elijas)
3. Descargar `google-services.json`
4. Colocar en: `android/app/google-services.json`

### 3. Habilitar servicios
En Firebase Console, habilitar:
- ✅ **Authentication** (Email/Password)
- ✅ **Cloud Firestore** (Base de datos)
- ✅ **Storage** (Archivos)

### 4. Configurar reglas de Firestore
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /calendars/{calendarId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

---

## 🤖 Integración de IA (Próximamente)

La app utilizará:

1. **Claude API** o **OpenAI API** para el chatbot
2. **Pinecone** o **Supabase** para embeddings (RAG)
3. **LangChain Dart** para orquestación

### Variables de entorno necesarias:
```dart
// lib/core/constants/api_keys.dart (NO SUBIR A GIT)
class ApiKeys {
  static const String claudeApiKey = 'TU_API_KEY_AQUI';
  static const String pineconeApiKey = 'TU_API_KEY_AQUI';
}
```

**IMPORTANTE:** Añadir `api_keys.dart` al `.gitignore`

---

## 📝 Convenciones de Código

### Naming
- **Archivos:** `snake_case.dart`
- **Clases:** `PascalCase`
- **Variables:** `camelCase`
- **Constantes:** `UPPER_SNAKE_CASE` o `lowerCamelCase`

### Formato
```bash
# Formatear código
flutter format .

# Analizar código
flutter analyze
```

### Commits
```
feat: Agregar pantalla de chat
fix: Corregir error en calendario
docs: Actualizar README
style: Mejorar UI de inventario
refactor: Reorganizar estructura
```

---

## 🧪 Testing

### Ejecutar tests
```bash
# Todos los tests
flutter test

# Test específico
flutter test test/home_test.dart

# Con coverage
flutter test --coverage
```

---

## 📦 Build para Producción

### Android APK
```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release

# APK se genera en:
# build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (para Play Store)
```bash
flutter build appbundle --release
```

---

## 🐛 Troubleshooting

### Error: "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Error: "SDK not found"
```bash
flutter doctor
flutter config --android-sdk /path/to/android-sdk
```

### Error: "Pub get failed"
```bash
flutter clean
rm pubspec.lock
flutter pub get
```

---

## 📚 Recursos

- [Documentación Flutter](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Firebase Flutter](https://firebase.google.com/docs/flutter/setup)
- [Material Design](https://m3.material.io/)

---

## 👥 Equipo

- **Desarrollador Principal:** Pastor (con asistencia de Claude AI)
- **Diseño:** Glassmorphism + Vibrante y Tech
- **Plataforma:** Flutter (Android primero, iOS después)

---

## 📄 Licencia

Este proyecto es privado y de uso personal.

---

## 🎯 Roadmap

### ✅ Semana 1 (Completada)
- [x] Procesamiento de conocimiento
- [x] Diseño completo (mockups)
- [x] Setup de proyecto Flutter
- [x] Constantes y tema
- [x] Widgets base

### ⏳ Semana 2-3
- [ ] Pantallas principales (Home, Calendar, Inventory)
- [ ] Navegación completa
- [ ] CRUD básico
- [ ] Storage local

### ⏳ Semana 4-5
- [ ] Integración Firebase
- [ ] Autenticación
- [ ] Sync en la nube

### ⏳ Semana 6-7
- [ ] Integración IA (Chat)
- [ ] RAG con Pinecone
- [ ] Generador de calendarios

### ⏳ Semana 8-9
- [ ] Testing completo
- [ ] Optimización
- [ ] Pulido UI/UX

### ⏳ Semana 10
- [ ] Build final
- [ ] Deploy
- [ ] Documentación

---

**Última actualización:** 22 Octubre 2024
**Versión:** 1.0.0 (desarrollo)
**Estado:** 🚧 En construcción
