# Cinemate

Aplicación de catálogo de cine construida con Flutter como práctica final del módulo de nichos de mercado.

---

## Características

| Área | Detalle |
|------|---------|
| **Catálogo asíncrono** | Carga simulada con retardo de 1–2 s y fallo aleatorio (~25 %). Spinner, mensaje de error y botón **Reintentar**. |
| **Detalle de película** | Póster en color, título, año, nota, género y sinopsis. Animación **Hero** al abrir desde el catálogo. |
| **Favoritos** | Toggle desde la ficha y desde el detalle. Badge con el contador en la pestaña. |
| **Búsqueda en tiempo real** | Campo de texto que filtra el catálogo por título vía composición de providers (sin lógica en el widget). |
| **Navegación por pestañas** | Tres pestañas (Catálogo / Favoritos / Perfil) con `StatefulShellRoute.indexedStack`; cada una conserva su estado de scroll. |
| **Deep links** | `/catalog/movie/:id` abre directamente una ficha. IDs inválidos redirigen a `/catalog`. |
| **Login & guard** | `/profile` redirige a `/login` si no hay sesión. Tras el login se vuelve a la ruta original. |
| **Batería (MethodChannel)** | Tarjeta *Mi dispositivo* en Perfil con el nivel real de batería obtenido de `BatteryManager` en Kotlin. Degrada con elegancia en emulador/web. |
| **Batería en tiempo real (EventChannel)** | Banner reactivo en Perfil que se actualiza cada 30 s desde un `EventChannel` nativo. La suscripción se cancela automáticamente al salir. |
| **Modo oscuro** | Interruptor en Perfil gestionado con un `ThemeNotifier`. Arranca en tema oscuro. |
| **Rutas tipadas** | `go_router_builder` v4 genera los mixins `$CatalogRoute`, `$MovieDetailRoute`, etc. Navegación con `MovieDetailRoute(id: id).push(context)`. |

---

## Arquitectura

```
lib/
├── data/           # Modelos (Movie, Genre) y repositorio simulado
├── providers/      # Notifiers de Riverpod (movies, favorites, auth, theme, battery)
├── router/         # app_router.dart + rutas tipadas (app_routes.dart / .g.dart)
├── screens/        # CatalogScreen, MovieDetailScreen, FavoritesScreen, ProfileScreen, LoginScreen
├── services/       # CineNativo — encapsula MethodChannel y EventChannel
└── widgets/        # MovieCard, MovieTile, RatingBadge, GenreChip, MainShell
```

**Decisiones de diseño**

- **`LayoutBuilder`** en el catálogo para elegir `GridView` (≥ 600 px) o `ListView` (< 600 px) según las restricciones del padre, no del dispositivo.
- **`refreshListenable`** de `GoRouter` apunta a un `ChangeNotifier` singleton (`authNotifier`) que el provider de auth delega, manteniendo la reactividad del router sin acoplar Riverpod a go_router.
- **`AsyncNotifier`** para el catálogo, **`Notifier`** para búsqueda, favoritos, auth y tema — sin `StateNotifier` ni `ChangeNotifierProvider`.

---

## Dependencias principales

| Paquete | Versión |
|---------|---------|
| `flutter_riverpod` | ^3.0.0 |
| `go_router` | ^17.3.0 |
| `go_router_builder` | ^4.3.0 (dev) |
| `build_runner` | ^2.4.0 (dev) |

---

## Cómo ejecutar

```bash
# Instalar dependencias
flutter pub get

# Regenerar rutas tipadas (solo si se modifican app_routes.dart)
dart run build_runner build --delete-conflicting-outputs

# Ejecutar en Android (necesario para batería nativa)
flutter run
```

> El canal nativo de batería sólo funciona en Android. En web y escritorio la UI muestra "No disponible en esta plataforma" y el banner no aparece.

