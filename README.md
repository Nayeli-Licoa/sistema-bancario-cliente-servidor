# Sistema Bancario Cliente-Servidor (Java)

Proyecto individual iniciado en la materia **Programación Orientada a Objetos II**
(Universidad de Guayaquil), que continúo desarrollando de forma autónoma como
proyecto personal para profundizar en la tecnología.

## Descripción

Sistema bancario con arquitectura **cliente-servidor de tres niveles** (Cliente,
Servidor, Base de Datos/Persistencia), diseñado bajo el patrón **Boundary-Control-Entity
(BCE)** aplicando Programación Orientada a Objetos.

## Alcance funcional

- Gestión de cuentas de usuario (CRUD)
- Operaciones de cajero automático: consulta de saldo, depósitos, retiros
- Transferencias internas y a bancos externos
- Control de historial de transacciones

*Fuera de alcance: créditos, préstamos y hardware físico.*

## Tenologías y componentes técnicos

- **Java** — Programación Orientada a Objetos, con clases estructuradas
  (`Cliente`, `Cuenta`, `Movimiento`) aplicando encapsulamiento y relaciones de
  multiplicidad.
- **MySQL** — capa de persistencia para almacenamiento permanente y procesamiento
  de consultas según los diagramas de secuencia del sistema.
- **Multihilos (Threads)** — mecanismo en el servidor para gestionar múltiples
  conexiones y solicitudes concurrentes de varios clientes de forma simultánea,
  sin bloquear el sistema.

## Arquitectura

Arquitectura cliente-servidor de tres capas bajo el patrón **Boundary-Control-Entity (BCE)**:

`Cliente (Boundary)` → `Servidor (Control)` → `Base de Datos (Entity/Persistencia)`

El **Cliente (Boundary)** recibe la interacción del usuario (ej. una solicitud de
depósito). El **Servidor (Control)** aplica la lógica y las reglas de negocio
(ej. valida que la cuenta exista y tenga saldo suficiente). La **Base de Datos
(Entity/Persistencia)** almacena y actualiza la información de forma permanente.

## 🚧 Estado actual del proyecto

**En desarrollo activo.** Fase de diseño completada: diagrama de clases, casos de uso,
arquitectura de componentes y diagramas de secuencia para los flujos principales
(login, consultas, retiros y transferencias). Base de datos MySQL ya creada.
Actualmente en proceso de codificación de la lógica del servidor y construcción
de la interfaz de cliente.

## Evidencia del diseño y arquitectura

### Diagrama de clases (UML)
![Diagrama de clases](images/Diagrama-de-clase.png)

### Casos de uso y arquitectura
* **Casos de Uso:**
  ![Casos de uso](images/Diagrama-caso-de-uso.png)
* **Arquitectura / Componentes:**
  ![Arquitectura](images/diagrama-de-componentes-o-arquitectura.png)

### Diagramas de secuencia

<details>
<summary>🔍 Haz clic aquí para ver todos los diagramas de secuencia</summary>

<br>

| | |
|:---:|:---:|
| **Inicio de sesión** | **Consultar saldo** |
| <img src="images/diagrama-de-secuencia-inicio%20de%20seccion.png" width="380"/> | <img src="images/diagrama-de-secuencia-Consultar-saldo.png" width="380"/> |
| **Consultar movimientos** | **Retirar dinero** |
| <img src="images/diagrama-de-secuencia-consultar-movimientos.png" width="380"/> | <img src="images/diagrama-de-secuencia-retirar-dinero.png" width="380"/> |
| **Transferencia interna** | **Transferencia a banco externo** |
| <img src="images/diagrama-de-secuencia-transferencia-interna.png" width="380"/> | <img src="images/diagrama-de-secuencia-transferencia-a-banco-externo.png" width="380"/> |

> **Nota:** la transferencia a banco externo se diseñó como flujo simulado dentro del
> alcance académico del proyecto, sin integración real con sistemas bancarios externos.

</details>

### Script de base de datos
El script de creación de la base de datos MySQL está disponible en el archivo [script-base-datos.sql](./script-base-datos.sql).

## Aprendizajes

Diseño orientado a objetos aplicado a un caso real de dominio bancario, arquitectura
cliente-servidor en capas, modelado de bases de datos relacionales, y manejo de
concurrencia mediante programación multihilo.
