# 📱 Gestión de Personas - Flutter CRUD App

Una aplicación móvil moderna y elegante para gestionar personas, construida con Flutter y Supabase.

## ✨ Características

- **CRUD Completo**: Crear, Leer, Actualizar y Eliminar personas
- **Diseño Moderno**: UI/UX atractiva con Material Design 3
- **Búsqueda en Tiempo Real**: Filtrado por nombre o email
- **Base de Datos en la Nube**: Integración con Supabase
- **Navegación Fluida**: Routing con GoRouter
- **Estado Reactivo**: Gestión de estado con Provider
- **Validaciones**: Formularios con validación en tiempo real
- **Responsive**: Diseño adaptativo para diferentes tamaños de pantalla

## 🚀 Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo móvil
- **Supabase**: Backend como servicio (BaaS)
- **Provider**: Gestión de estado
- **GoRouter**: Navegación y routing
- **Material Design 3**: Sistema de diseño moderno

## 📋 Requisitos Previos

- Flutter SDK 3.9.0 o superior
- Dart SDK 3.0.0 o superior
- Cuenta en Supabase
- Android Studio / VS Code con extensiones Flutter

## 🛠️ Instalación

### 1. Clonar el Repositorio
```bash
git clone https://github.com/AngelMamani/crud-movil.git
cd crud-movil
```

### 2. Instalar Dependencias
```bash
flutter pub get
```

### 3. Configurar Supabase
La aplicación ya está configurada con las credenciales de Supabase proporcionadas:
- **URL**: `https://heotgeiywjoulfjriwoo.supabase.co`
- **API Key**: Configurado automáticamente

### 4. Ejecutar la Aplicación
```bash
flutter run
```

## 🗄️ Estructura de la Base de Datos

La aplicación utiliza la siguiente tabla en Supabase:

```sql
create table if not exists personas (
  id bigint generated always as identity primary key,
  nombre text not null,
  email text unique not null,
  created_at timestamp with time zone default now()
);
```

## 📱 Funcionalidades

### Pantalla Principal (Home)
- Lista de todas las personas registradas
- Barra de búsqueda en tiempo real
- Botón flotante para agregar nuevas personas
- Acciones rápidas (editar/eliminar) en cada tarjeta

### Formulario de Persona
- Crear nuevas personas
- Editar personas existentes
- Validación de campos en tiempo real
- Verificación de email único

### Detalle de Persona
- Información completa de la persona
- Estadísticas de registro
- Botones de acción (editar/eliminar)
- Navegación intuitiva

## 🎨 Características de Diseño

- **Paleta de Colores**: Esquema de colores moderno y profesional
- **Sombras y Elevación**: Efectos visuales sutiles y elegantes
- **Iconografía**: Iconos Material Design consistentes
- **Tipografía**: Jerarquía visual clara y legible
- **Animaciones**: Transiciones suaves y atractivas
- **Responsive**: Adaptación a diferentes tamaños de pantalla

## 🔧 Estructura del Proyecto

```
lib/
├── config/
│   └── supabase.config.dart      # Configuración de Supabase
├── models/
│   └── persona.model.dart         # Modelo de datos Persona
├── providers/
│   └── persona.provider.dart      # Gestión de estado
├── repositories/
│   └── persona.repository.dart    # Operaciones con Supabase
├── router/
│   └── app.router.dart           # Configuración de rutas
├── screens/
│   ├── home.screen.dart          # Pantalla principal
│   ├── persona_form.screen.dart  # Formulario de persona
│   └── persona_detail.screen.dart # Detalle de persona
├── widgets/
│   ├── persona_card.widget.dart   # Tarjeta de persona
│   ├── search_bar.widget.dart     # Barra de búsqueda
│   ├── custom_text_field.widget.dart # Campo de texto personalizado
│   ├── loading_indicator.widget.dart # Indicador de carga
│   └── error_dialog.widget.dart   # Diálogo de error
└── main.dart                     # Punto de entrada de la app
```

## 🚀 Uso de la Aplicación

### 1. **Ver Personas**
- Al abrir la app, se muestra la lista de personas registradas
- Usa la barra de búsqueda para filtrar resultados

### 2. **Agregar Persona**
- Toca el botón flotante "+" en la pantalla principal
- Completa el formulario con nombre y email
- Toca "Crear Persona" para guardar

### 3. **Editar Persona**
- Toca una tarjeta de persona para ver detalles
- Toca el botón "Editar" o el menú de opciones
- Modifica los campos y guarda los cambios

### 4. **Eliminar Persona**
- Desde la pantalla principal, usa el menú de opciones
- Desde el detalle, usa el botón "Eliminar"
- Confirma la acción en el diálogo

### 5. **Buscar Personas**
- Usa la barra de búsqueda en la parte superior
- Los resultados se filtran en tiempo real
- Busca por nombre o email

## 🔒 Seguridad

- **Row Level Security (RLS)**: Configurado en Supabase
- **Validación de Datos**: Verificación en frontend y backend
- **API Key Segura**: Uso de clave anónima pública

## 📊 Rendimiento

- **Lazy Loading**: Carga de datos bajo demanda
- **Caching**: Almacenamiento local de datos
- **Optimización de Consultas**: Consultas eficientes a Supabase
- **Gestión de Estado**: Actualizaciones reactivas y eficientes

## 🐛 Solución de Problemas

### Error de Conexión a Supabase
- Verifica tu conexión a internet
- Confirma que las credenciales de Supabase sean correctas
- Revisa la consola para mensajes de error detallados

### Problemas de Validación
- Asegúrate de que el email tenga formato válido
- Verifica que el nombre tenga al menos 2 caracteres
- Confirma que el email no esté duplicado

### Errores de Compilación
- Ejecuta `flutter clean` y luego `flutter pub get`
- Verifica que tengas la versión correcta de Flutter
- Revisa que todas las dependencias estén instaladas

## 🤝 Contribución

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 📞 Soporte

Si tienes alguna pregunta o problema:
- Abre un issue en GitHub
- Revisa la documentación de Flutter y Supabase
- Consulta la comunidad de desarrolladores

## 🎯 Roadmap

- [ ] Autenticación de usuarios
- [ ] Sincronización offline
- [ ] Notificaciones push
- [ ] Exportación de datos
- [ ] Temas personalizables
- [ ] Soporte para múltiples idiomas

---

**Desarrollado con ❤️ usando Flutter y Supabase**
