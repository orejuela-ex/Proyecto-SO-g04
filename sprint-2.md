# Sprint 2 - Usuarios, Permisos, Firewall, Automatización, Procesos y Docker

Grupo 4 - VM gráfica: Debian (`g04-grafica`) - VM consola: AlmaLinux (`g04-consola`)

---

## 1. Usuarios, grupos y permisos compartidos (`/srv/proyecto`)

<img width="1280" height="800" alt="sprint2-01-usuarios-grupo" src="https://github.com/user-attachments/assets/b1c87858-584b-47c0-ae6e-8a604e8ba185" />

<img width="1280" height="800" alt="sprint2-02-sudo-permisos" src="https://github.com/user-attachments/assets/c1c22a33-68c3-4004-a850-d90cb14b8205" />




```bash
sudo groupadd proyecto
sudo useradd -m -G proyecto juanesteban
sudo useradd -m -G proyecto laura
sudo useradd -m -G proyecto luna
sudo useradd -m invitado
sudo mkdir -p /srv/proyecto
sudo chown root:proyecto /srv/proyecto
sudo chmod 2770 /srv/proyecto

sudo -u laura ls -l /srv/proyecto
sudo -u invitado ls /srv/proyecto
touch /tmp/demo.txt
chmod 750 /tmp/demo.txt
sudo chown laura /tmp/demo.txt && sudo chgrp proyecto /tmp/demo.txt
ls -l /tmp/demo.txt
```

Creamos el grupo `proyecto`, los usuarios del equipo (`juanesteban`, `laura`, `luna`) y el usuario externo (`invitado`) en `g04-consola`. Configuramos `/srv/proyecto` con propietario `root:proyecto` y permisos `2770` (bit SGID activo), verificando que los integrantes del grupo pueden listar y crear archivos (`ok.txt`, `prueba_laura.txt`), mientras que `invitado` recibe `Permission denied`. También comprobamos el aislamiento de privilegios `sudo` (`lguetio` en el grupo `wheel` frente a `invitado` fuera de `sudoers`) y ajustamos permisos y propiedad (`chmod 750`, `chown` y `chgrp`) sobre `/tmp/demo.txt`.

---

## 2. Administración remota vía SSH y paquetes (`dnf`)

<img width="1280" height="800" alt="sprint2-04-ssh-update" src="https://github.com/user-attachments/assets/efd06053-87e5-40f3-bc3c-78106c80f475" />


```bash
ssh lguetio@192.168.56.102
sudo dnf update -y
```

Desde `g04-grafica` establecimos conexión remota vía SSH hacia `g04-consola` (`192.168.56.102`) para ejecutar tareas administrativas con `sudo` y verificar la gestión de paquetes mediante `dnf`.

---

## 3. Firewall (`firewalld`) y servicio HTTP (`8080/tcp`)

<img width="1280" height="800" alt="sprint2-03-firewall-grafica" src="https://github.com/user-attachments/assets/11d14533-e938-404c-95a1-44db00d59d4e" />

<img width="1280" height="800" alt="sprint2-03-firewall-consola" src="https://github.com/user-attachments/assets/b705b75b-204b-4214-9724-bae4bbeacd05" />


```bash
python3 -m http.server 8080 &
sudo firewall-cmd --add-port=8080/tcp
sudo firewall-cmd --list-all

curl -I http://192.168.56.102:8080
```

Iniciamos un servidor web en `g04-consola` por el puerto `8080/tcp` y verificamos el bloqueo inicial del cortafuegos desde `g04-grafica` (`Failed to connect`). Luego habilitamos el puerto en la zona `public` con `sudo firewall-cmd --add-port=8080/tcp` y confirmamos el acceso desde la VM gráfica mediante `curl -I http://192.168.56.102:8080`, obteniendo `HTTP/1.0 200 OK`.

---

## 4. Automatización con script Bash (`organizar.sh`) y lanzador `.desktop`

<img width="1280" height="800" alt="sprint2-05-script-grafico-ejecucion" src="https://github.com/user-attachments/assets/78b36e38-9620-468f-89a2-620f92f6c96c" />


```bash
chmod +x /home/laura/organizar.sh
cat /home/laura/.local/share/applications/miscript.desktop
cat /home/laura/organizar.sh
```

Implementamos el script `/home/laura/organizar.sh` con permisos de ejecución (`chmod +x`) para clasificar automáticamente archivos `.txt` dentro de `/home/laura/pruebas/textos`, y lo registramos en el menú de escritorio de `g04-grafica` mediante `/home/laura/.local/share/applications/miscript.desktop`.

---

## 5. Script de respaldo con validaciones y códigos de salida (`backup.sh`)

<img width="1280" height="800" alt="sprint2-06-script-consola-codigo" src="https://github.com/user-attachments/assets/f9ffddc4-462a-4cbf-82e7-9f000dcce15e" />


<img width="1280" height="800" alt="sprint2-06-consola-ejecucion" src="https://github.com/user-attachments/assets/f9185de8-6e8a-4c15-a6f1-a5fca0da02c4" />

```bash
chmod +x backup.sh
./backup.sh ; echo "Codigo: $?"
./backup.sh /tmp/respaldos ; echo "Codigo: $?"
sudo chmod -R a+rX /srv/proyecto
./backup.sh /tmp/respaldos ; echo "Codigo: $?"
ls -lh /tmp/respaldos
```

Desarrollamos `backup.sh` en `g04-consola` con control de argumentos, verificación de existencia de `/srv/proyecto` y manejo explícito de códigos de retorno (`exit 1` por falta de ruta destino, `exit 3` cuando falla la copia por permisos y `exit 0` cuando se genera el respaldo con marca de tiempo dentro de `/tmp/respaldos`).

---

## 6. Gestión y monitoreo de procesos (`ps`, `renice`, `kill`, `pstree` y `top`)

<img width="1280" height="800" alt="sprint2-07-procesos-consola-1" src="https://github.com/user-attachments/assets/8f9d75e7-e130-44b8-9b8d-8d9b56c3d895" />


<img width="1280" height="800" alt="sprint2-07-procesos-consola-2" src="https://github.com/user-attachments/assets/c8fe2871-1604-4005-8aae-acb2358e9a5c" />


<img width="1280" height="800" alt="sprint2-07-consola-procesos-3" src="https://github.com/user-attachments/assets/a6001fdd-0c5a-41c8-91c0-1514296d8cba" />


```bash
sleep 600 &
ps -l -C sleep
renice -n 10 -p 6285
kill 6285
pstree -p lguetio
head -n 5 /proc/1/status
top
```

Ejecutamos pruebas de prioridades, señales e inspección del sistema de archivos `/proc` en `g04-consola`. Modificamos el valor `nice` de un proceso en segundo plano (`renice -n 10`) antes de terminarlo con `kill`, visualizamos la jerarquía padre-hijo con `pstree -p`, consultamos el estado de `systemd` en `/proc/1/status` y validamos en `top` los contadores de procesos (`1 running, 107 sleeping, 1 stopped, 1 zombie`).

---

## 7. Instalación de Docker Engine, almacenamiento en `/var` y contenedor `hello-world`

<img width="1280" height="800" alt="sprint2-08-docker-consola" src="https://github.com/user-attachments/assets/d8f97d4b-b5e7-413e-8630-e6a7e413625a" />


<img width="1280" height="800" alt="sprint2-08-docker-consola-2" src="https://github.com/user-attachments/assets/808e5ba8-d8ed-4a1f-bc1c-fdcd0c80d509" />

A continuación, anexamos el video donde se evidencia el proceso realizado durante el Sprint 1, incluyendo la configuración de las máquinas virtuales, la instalación de los sistemas operativos y las verificaciones realizadas.

https://youtu.be/hW9gQdJhXbM?si=3tJUrGCHRh3qFijP



```bash
docker version
systemctl is-enabled docker
docker run --rm hello-world
docker ps -a
df -h /var
```

Instalamos y habilitamos Docker Engine (`29.10.1`) en `g04-consola`, verificando que su directorio raíz (`Docker Root Dir: /var/lib/docker`) reside sobre la partición dedicada `/dev/sda2` montada en `/var` (`5.0G`). Finalmente ejecutamos un contenedor de prueba (`hello-world`) confirmando el funcionamiento correcto del motor de contenedores y la limpieza automática posterior (`docker ps -a`).


