# 🛠️ TWRP Device Tree para Motorola Moto E22 (`borag`)

Este repositorio contiene la estructura completa del árbol de dispositivos (Device Tree) para compilar la recuperación personalizada **TWRP (Team Win Recovery Project)** para el **Motorola Moto E22** (nombre en clave: `borag`).

---

## 📱 Especificaciones del Dispositivo

| Característica | Detalle |
| :--- | :--- |
| **Procesador** | MediaTek Helio G37 (MT6765H) |
| **Arquitectura** | 64-bit (arm64-v8a) |
| **Pantalla** | IPS LCD 6.5 pulgadas (720 x 1600 píxeles, 90Hz) |
| **SO Stock de Lanzamiento**| Android 12 (con esquema de partición dinámica / Super) |
| **Particiones** | Sistema Dinámico A/B |

---

## 📂 Estructura del Proyecto

El árbol está organizado con los archivos clave que requiere el compilador de Android (AOSP/OmniROM) para generar el archivo de recuperación final:

*   **`BoardConfig.mk`**: Contiene los parámetros críticos de hardware (pantalla, táctil, offsets del kernel MediaTek y flags de TWRP).
*   **`recovery.fstab`**: Tabla de montaje de las particiones (incluye `/system`, `/vendor`, `/product` lógicos y las físicas como `/boot`, `/recovery` y `/data`).
*   **`device.mk`** y **`twrp_borag.mk`**: Declaran las propiedades básicas del sistema y la configuración del producto.
*   **`.github/workflows/twrp.yml`**: Flujo de automatización para compilar la recuperación totalmente gratis en la nube a través de **GitHub Actions**.

---

## ☁️ ¿Cómo Compilar TWRP Gratis con GitHub Actions?

No necesitas tener instalado Linux ni una computadora súper potente. Sigue estos pasos para compilar TWRP en menos de 20 minutos:

1.  **Crea un repositorio nuevo en tu cuenta de GitHub** (por ejemplo, con el nombre `borag-twrp-tree`).
2.  **Sube todos los archivos de esta carpeta a tu repositorio:**
    ```bash
    git init
    git add .
    git commit -m "Estructura inicial del árbol de TWRP para borag"
    git branch -M main
    git remote add origin https://github.com/TU_USUARIO/TU_REPOSITORIO.git
    git push -u origin main
    ```
3.  Ve a la pestaña **Actions** en tu repositorio de GitHub.
4.  En la barra lateral izquierda, selecciona el workflow **"Compilar TWRP para Moto E22 (borag)"**.
5.  Haz clic en el menú desplegable **"Run workflow"** y presiona el botón verde.
6.  ¡Espera a que termine! Cuando finalice con éxito, podrás descargar la imagen `recovery.img` de la sección de **Artifacts** en la parte inferior de la página de ejecución.

---

## ⚡ Guía de Instalación y Pruebas (¡Solo para el Dispositivo Físico!)

### ⚠️ Requisito Previo Indispensable: Desbloquear el Bootloader
1. Habilita las **Opciones de desarrollador** en tu teléfono (tocando 7 veces el *Número de compilación* en Ajustes -> Acerca del teléfono).
2. Activa las opciones **Depuración USB** y **Desbloqueo de OEM**.
3. Reinicia tu dispositivo en modo fastboot:
   ```bash
   adb reboot bootloader
   ```
4. Obtén tu código de desbloqueo:
   ```bash
   fastboot oem get_unlock_data
   ```
5. Copia la cadena generada y pégala en la [Página Oficial de Desbloqueo de Motorola](https://motorola-global-portal.custhelp.com/app/standalone/bootloader/unlock-your-device-a).
6. Recibirás una clave por correo. Introduce el código en la consola:
   ```bash
   fastboot oem unlock TU_CODIGO_RECIBIDO
   ```
   *(Repite el comando una segunda vez si te lo solicita. Esto borrará todos tus datos).*

---

### 🛡️ Método Seguro de Prueba (Recomendado)
Antes de flashear el recovery permanentemente, pruébalo de forma temporal para asegurarte de que la pantalla táctil y el almacenamiento interno se monten correctamente:

1. Inicia en modo fastboot:
   ```bash
   adb reboot bootloader
   ```
2. Ejecuta la carga temporal de TWRP en memoria RAM sin modificar nada:
   ```bash
   fastboot boot recovery.img
   ```
3. Tu dispositivo se reiniciará automáticamente en la interfaz táctil de TWRP. Comprueba el correcto funcionamiento de los menús.

---

### 💾 Instalación Definitiva
Si la prueba temporal fue exitosa y quieres instalarlo permanentemente:

1. En modo fastboot, flashea la imagen en la partición correspondiente:
   ```bash
   fastboot flash recovery recovery.img
   ```
2. **IMPORTANTE (Anti-bootloop en Android 12):** Para evitar que el sistema original bloquee el inicio debido a las modificaciones de seguridad, debes desactivar la verificación de integridad de vbmeta. Consigue tu archivo `vbmeta.img` stock y flashéalo con estos flags:
   ```bash
   fastboot flash vbmeta --disable-verity --disable-verification vbmeta.img
   ```
3. ¡Listo! Ya puedes reiniciar normalmente.

---

## 🤝 Créditos y Agradecimientos
*   **Team Win Recovery Project** por la interfaz de recuperación líder en el mundo Android.
*   **SebaUbuntu** y la comunidad de desarrolladores de Android por las herramientas de generación automatizada de árboles de dispositivos (`twrpdtgen`).
