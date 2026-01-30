# Cats App

**Cats** es una aplicación iOS de prueba que permite explorar diferentes razas de gatos, dar like a los favoritos y visualizar el detalle de cada uno.
La aplicación implementa una limitación de **3 likes gratuitos**; para continuar dando más likes, el usuario debe realizar una compra.

El proyecto está desarrollado siguiendo **Clean Architecture + MVVM**, priorizando escalabilidad, mantenibilidad y buenas prácticas.

---

## Funcionalidades

- Listado de gatos obtenido desde un servicio REST
- Vista de detalle de cada gato
- Sistema de likes con persistencia local
- Límite de 3 likes gratuitos
- Flujo de compra para desbloquear likes ilimitados
- Animación de carga mientras se obtienen los datos
- Almacenamiento local de favoritos
- Manejo seguro de datos sensibles

---

## Arquitectura

La app está estructurada utilizando Clean Architecture, separando claramente responsabilidades en tres capas principales.

---

### Presentation Layer

(UI, ViewModels, State)

Responsable de la interacción con el usuario.

Incluye:

- ViewControllers
- ViewModels
- Manejo de estados (loading, success, error)
- Navegación y eventos de UI

Responsabilidades:

- Mostrar el listado de gatos
- Gestionar acciones de like
- Navegar al detalle
- Mostrar animaciones de carga

---

### Domain Layer

(Use Cases, Entities, Repository Interfaces)

Contiene la lógica de negocio pura, independiente de frameworks o librerías externas.

Use Cases:

- GetCatListUseCase
- ToggleFavoriteUseCase
- TokenizePaymentMethodUseCase

Entities:

- Cat
- Favorite
- PaymentToken

Repository Interfaces:

- CatRepositoryProtocol
- FavoriteRepositoryProtocol
- PaymentRepositoryProtocol

Esta capa no depende de UIKit, Alamofire ni de mecanismos de persistencia.

---

### Data Layer

(Repositories, Data Sources)

Implementa los contratos definidos en el Domain Layer.

Repositories:

- CatRepository
- FavoriteRepository
- PaymentRepository

Data Sources:

Remote Data Source:

- The Cat API
- Mock Fintech API (tokenización de pagos)
- Networking implementado con Alamofire

Local Data Source:

- Persistencia de likes
- Almacenamiento cifrado
- Keychain / Keystore
- Base de datos local

---

### Flujo de Datos

```text
ViewController
   ↓
ViewModel
   ↓
UseCase
   ↓
Repository (Interface)
   ↓
Repository (Implementation)
   ↓
Remote / Local Data Source
```

---

## Lógica de Likes

- El usuario puede dar hasta 3 likes gratuitos
- La validación se realiza en el Domain Layer
- Al superar el límite:
  - Se bloquea la acción
  - Se solicita una compra
  - Tras la compra, se habilitan likes ilimitados

---

## Dependencias

La app utiliza Swift Package Manager (SPM).

Librerías integradas:

- Lottie
  Animaciones para mostrar un loading view mientras se cargan los datos.

- Alamofire
  Librería de networking para consumir servicios REST de forma segura y legible.

---

## Persistencia de Datos

- Los likes se almacenan localmente
- El estado se mantiene entre sesiones
- La información sensible se maneja de forma segura

---

## Instalación

1. Clonar el repositorio
2. Abrir el proyecto en Xcode
3. Esperar a que Swift Package Manager resuelva las dependencias
4. Ejecutar el proyecto en un simulador o dispositivo físico

---

## Opciones de Mejora

Algunas mejoras que pueden implementarse para evolucionar el proyecto:

### Unit Testing

- Agregar cobertura completa de tests en:
  - Use Cases
  - ViewModels

- Validar escenarios como:
  - Límite de likes alcanzado
  - Compra exitosa / fallida
  - Manejo de errores de red

### Observabilidad

- Logging centralizado
- Manejo estructurado de errores

---

## Notas Finales

- Proyecto de prueba / demo
- Enfocado en buenas prácticas de arquitectura
- Fácil de escalar y mantener
- Apto como base para aplicaciones productivas
