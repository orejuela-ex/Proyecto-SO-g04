# Sprint 2 - Usuarios, Permisos, Firewall y Automatización

Grupo 4 - VM gráfica: Debian (`g04-grafica`) - VM consola: AlmaLinux (`g04-consola`)

---

## 1. Usuarios, grupos y permisos compartidos (`/srv/proyecto`)

<img width="1280" height="800" alt="Image 1" src="https://github.com/user-attachments/assets/846c7fc7-0c9e-4628-9881-bc9eec7eaa85" />

<img width="1024" height="627" alt="Captura de pantalla 2026-12-03 173318" src="https://github.com/user-attachments/assets/4ab08e2a-42c9-43db-b632-ef53a8eba2d9" />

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

Creamos el grupo `proyecto`, los usuarios del equipo (`juanesteban`, `laura`, `luna`) y un usuario externo (`invitado`) en `g04-consola`. Configuramos el directorio compartido `/srv/proyecto` con propietario `root:proyecto` y permisos `2770` (bit SGID activo), comprobando que los miembros del grupo pueden listar y escribir archivos (`ok.txt`, `prueba_laura.txt`), mientras que a `invitado` se le deniega el acceso (`Permission denied`). Además, validamos el control de privilegios `sudo` (confirmando que `lguetio` pertenece al grupo `wheel` mientras `invitado` no está en `sudoers`) y aplicamos cambios de permisos y propiedad (`chmod 750`, `chown` y `chgrp`) sobre `/tmp/demo.txt`.

---

## 2. Administración remota vía SSH y paquetes (`dnf`)

<img width="1024" height="627" alt="Captura de pantalla 2026-12-03 173318" src="https://github.com/user-attachments/assets/342aecc1-d6fc-477f-b402-a178d5af138d" />

```bash
ssh lguetio@192.168.56.102
sudo dnf update -y
```

Desde `g04-grafica` nos conectamos vía SSH hacia `g04-consola` (`192.168.56.102`) para ejecutar tareas administrativas con privilegios `sudo`, verificando la resolución de dependencias y actualización de paquetes con `dnf`.

---

## 3. Firewall (`firewalld`) y servicio HTTP (`8080/tcp`)

<img width="1280" height="800" alt="p Image 2026-12-03 at 11 50 19 AM" src="https://github.com/user-attachments/assets/1972c8c3-c2a7-461f-8fb8-3315d1907c46" />

<img width="1280" height="800" alt="grafica Image 2026-12-03 at 11 51 02 AM" src="https://github.com/user-attachments/assets/63de61ca-af04-4f58-9da3-0908a21f962f" />

```bash
python3 -m http.server 8080 &
sudo firewall-cmd --add-port=8080/tcp
sudo firewall-cmd --list-ports

curl -I [http://192.168.56.102:8080](http://192.168.56.102:8080)
```

Levantamos un servidor web de prueba en `g04-consola` por el puerto `8080/tcp` y comprobamos el bloqueo inicial del cortafuegos desde `g04-grafica` (`Failed to connect`). Posteriormente habilitamos el puerto en la zona `public` mediante `sudo firewall-cmd --add-port=8080/tcp` y confirmamos el acceso remoto desde la VM gráfica con `curl -I http://192.168.56.102:8080`, obteniendo respuesta `HTTP/1.0 200 OK`.

---

## 4. Automatización con script Bash (`organizar.sh`) y lanzador `.desktop`

<img width="1280" height="800" alt="mage 2026-12-03 at 11 51 16 AM" src="https://github.com/user-attachments/assets/11c80a3e-7f0d-4314-be8f-b0bc006fd7ca" />

```bash
chmod +x /home/laura/organizar.sh
cat /home/laura/.local/share/applications/miscript.desktop
cat /home/laura/organizar.sh
```

Creamos el script en Bash `/home/laura/organizar.sh` con permisos de ejecución (`chmod +x`) para organizar automáticamente archivos `.txt` dentro de `/home/laura/pruebas/textos`, y lo integramos al menú de aplicaciones de escritorio mediante el lanzador `/home/laura/.local/share/applications/miscript.desktop`.

---

## 5. Gestión y monitoreo de procesos (`ps`, `pstree`, `top`, `nice` y señales)

<img width="1113" height="609" alt="Captura imagen 2026-12-03 185624" src="https://github.com/user-attachments/assets/0d7eefc3-a5f5-484b-9f39-2be4c650ee48" />

<img width="1095" height="628" alt="imagen cap2026-12-03 185800" src="https://github.com/user-attachments/assets/4284cbbf-d734-45ee-8dec-73fbf17fa4eb" />

<img width="1105" height="612" alt="C de pantalla imagen 2026-12-03 185944" src="https://github.com/user-attachments/assets/02ec6c40-9128-459a-a820-d343807d8455" />

```bash
cat << 'EOF' > ~/zombi.py
import os, time
padre = os.getpid()
hijo = os.fork()
if hijo == 0:
    os._exit(0)
print("Padre:", padre, "Zombi:", hijo)
time.sleep(60)
EOF

python3 ~/zombi.py &
nice -n 5 sleep 300 &
kill -STOP $!
pstree -p $USER
ps -eo pid,ppid,stat,comm | grep -E "STAT|R|S|T|Z" | head -n 18
top -b -n 1 | head -n 10
```

En `g04-consola` (`192.168.56.102`) ejecutamos pruebas de ciclo de vida, prioridad y estados de procesos en Linux. Creamos el script `~/zombi.py` para generar un proceso hijo en estado zombi (`Z`), lanzamos un proceso en segundo plano con prioridad ajustada mediante `nice -n 5 sleep 300 &` y lo detuvimos con la señal `kill -STOP`. Posteriormente verificamos la jerarquía padre-hijo con `pstree -p`, inspeccionamos los identificadores y estados con `ps -eo pid,ppid,stat,comm` y confirmamos los contadores de procesos activos, detenidos y zombis (`1 running, 111 sleeping, 1 stopped, 1 zombie`) mediante `top -b -n 1`.
