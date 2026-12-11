


# Sprint 1 · Montaje

Grupo 4 · VM gráfica: Debian · VM consola: AlmaLinux

## 1. VM gráfica (g04-grafica)

Creamos la máquina virtual g04-grafica en VirtualBox usando la imagen ISO de Debian 13 y un disco duro virtual de 25 GB (desactivando la instalación automática). Dentro del instalador configuramos el idioma en español, el nombre del equipo (g04-grafica), la clave de administrador (root) y el usuario laura. Por último, entramos al particionado manual y dividimos el disco (sda) en tres partes: el sistema (/), la  memoria de intercambio (swap) y los archivos personales (/home).

| Partición | Tamaño | Por qué |
|---|---|---|
| / | 15 G | Almacena el sistema operativos base Debian 13, los paquetes del sistema y el entorno gráfico  |
| swap | 2 G  | Respalda la memoria RAM cuando aumenta la carga |
| /home | 9.8 G | Separa los archivos y configuraciones del usuario en este caso Laura |


Anexos:
Particiones
<img width="800" height="600" alt="image" src="https://github.com/user-attachments/assets/a1dce653-748b-4675-a27c-3318f79cccf5" />


Comandos: `lsblk`, `df -h`, `cat /etc/fstab`

<img width="1280" height="800" alt="image" src="https://github.com/user-attachments/assets/7831d53a-4a28-4977-a8bd-cbd70eb58433" />
Date
<img width="1280" height="800" alt="g04" src="https://github.com/user-attachments/assets/22ea51e1-10c9-4968-97e2-bd02f2cc4aae" />

Primero iniciamos en el usuario que ingresamos manualmente, despues inicilizamos la termminal para ingresar los comandos, primero ingresamos clear && lsblk && echo "--- df -h ---" && df -h / /home && echo "--- /etc/fstab ---" && grep -v '^#' /etc/fstab para ejecutar todos de primero, pero nos falto el date entonces lo ejecutamos por si solo 

<img width="1280" height="800" alt="g04" src="https://github.com/user-attachments/assets/22ea51e1-10c9-4968-97e2-bd02f2cc4aae" />
Instalamos los navegadores y editores con el siguiente comando (sudo apt update && sudo apt install -y chromium geany) y el prompt root@g04-grafica
<img width="1280" height="800" alt="image" src="https://github.com/user-attachments/assets/54470570-f437-4d13-b482-80826a47946d" />

También verificamos que quedaran instaladas las herramientas básicas pedidas para el proyecto (`make`, `rsync`, `curl`, `git` y `wget`):
<img width="1280" height="800" alt="04-g04-grafica-entorno-paquetes" src="https://github.com/user-attachments/assets/6afd16c6-12f7-4445-8147-e7db888b9e00" />



## 2. VM de consola (g04-consola)

Creamos la máquina virtual `g04-consola` en VirtualBox usando la imagen ISO minimal de AlmaLinux 9. La dejamos únicamente en modo texto (sin pantalla gráfica) para que gaste menos recursos del computador. Durante la instalación pusimos el idioma en español, le dimos el nombre `g04-consola`, creamos la clave de administrador (`root`) y nuestro usuario `lguetio`. Al final entramos al particionado manual para dividir el disco en cuatro partes bien organizadas:

| Partición | Tamaño | Por qué |
|---|---|---|
| / | 10 G | Guarda el sistema operativo base AlmaLinux 9 y los programas principales |
| /var | 5 G | Separa los registros y archivos que cambian seguido para no llenar el sistema |
| swap | 2 G | Ayuda a la memoria RAM cuando el equipo tiene mucho trabajo |
| /home | 8 G | Guarda los archivos y carpetas personales del usuario `lguetio` |

Herramientas: make, rsync, curl, git y wget.

Comandos: `lsblk`, `df -h`, `cat /etc/fstab`, `make --version`, `rsync --version`, `curl --version`, `git --version`, `wget --version`

<img width="1280" height="800" alt="Image 2026-12-02 at 2 13 15 PM" src="https://github.com/user-attachments/assets/d85b657d-3bc3-48a1-8aec-647078d5fdcc" />


<img width="1280" height="800" alt="Image 2026-12-02 at 2 13 04 P" src="https://github.com/user-attachments/assets/79bdfb64-cbcd-43c3-9ce6-af66662f2afe" />



Una vez encendido el sistema, revisamos en la terminal que las particiones hubieran quedado bien creadas y montadas automáticamente al prender el equipo (`lsblk`, `df -h` y `cat /etc/fstab`). Después confirmamos el nombre de la máquina (`g04-consola`) e instalamos las cinco herramientas obligatorias (`make`, `rsync`, `curl`, `git` y `wget`), comprobando la versión de cada una para asegurarnos de que funcionaran bien.

## 3. Red

<img width="1025" height="637" alt="img 2026-12-02 160259" src="https://github.com/user-attachments/assets/43591dfc-507a-4458-ab39-b908725fedfa" />


<img width="1280" height="800" alt="I 2026-12-02 at 2 13 44 PM" src="https://github.com/user-attachments/assets/94476d5b-2ea2-470f-a95b-c6781a223a9b" />

Agregamos un segundo adaptador de red en modo **Adaptador solo-anfitrión (Host-Only)** en ambas maquinas virtuales dentro de VirtualBox (manteniendo el Adaptador 1 en NAT para salida a Internet). Al revisar con `ip a`, comprobamos que `g04-grafica` recibio la IP privada `192.168.56.101` y `g04-consola` recibio `192.168.56.102`, verificamos la conectividad bidireccional mediante pruebas de `ping` exitosas (0% perdida de paquetes) en ambos sentidos.

## 4. SSH

<img width="1280" height="800" alt="img2026-12-02 at 2 13 30 PM" src="https://github.com/user-attachments/assets/36553199-5340-4589-9684-9e4e44a6aeff" />

Activamos el servicio SSH en ambas máquinas (`ssh` en Debian y `sshd` en AlmaLinux) y comprobamos el acceso remoto abriendo una sesión SSH activa desde la terminal de `g04-grafica` hacia `g04-consola` (`ssh lguetio@192.168.56.102`), verificando dentro de la sesión remota la fecha (`date`), el nombre del equipo (`hostname`), el usuario (`whoami`) y el código del grupo (`ND04-6XQ7`).


## 5. Instantáneas:
<img width="1273" height="715" alt="Instantanea" src="https://github.com/user-attachments/assets/c1459dcb-f4bb-4258-bbf6-68be0caae974" />

Una vez verificadas las particiones, las herramientas, la red y el acceso SSH en ambas máquinas virtuales, las apagamos correctamente y guardamos las instantáneas con el nombre `instalacion-limpia` en tanto `g04-grafica1` como `g04-consola` para conservar un punto limpio de restauración.


## Código del sprint 1
Grafica
<img width="1280" height="800" alt="codigo-sprint1-grafica" src="https://github.com/user-attachments/assets/b969a025-2426-4bba-9c1a-93a225714f1c" />
Consola
<img width="1280" height="800" alt="codigo-sprint1-consola" src="https://github.com/user-attachments/assets/d0873a4c-f08b-400e-8186-4edda8111054" />

##  Video de evidencia – Sprint 1

A continuación, anexamos el video donde se evidencia el proceso realizado durante el Sprint 1, incluyendo la configuración de las máquinas virtuales, la instalación de los sistemas operativos y las verificaciones realizadas.



[ Ver video del Sprint 1 en YouTube](https://youtu.be/g-9nv0PGSKA)

```bash

# Comandos que usamos dentro de las máquinas para revisar discos, red y servicios
lsblk
df -h
cat /etc/fstab
ip a
systemctl status ssh --no-pager   # En Debian (g04-grafica)
systemctl status sshd --no-pager  # En AlmaLinux (g04-consola)

# Comandos de Git para subir y guardar los avances en el repositorio
git status

git add .
git commit -m "Documentacion y evidencias oficiales Sprint 1"
git push origin main
