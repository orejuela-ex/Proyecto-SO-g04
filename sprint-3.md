
---
layout: default
title: Sprint 3 · Cierre
---

# Sprint 3 · Cierre

---

## 1. Dockerfile

- **Imagen base:** Rocky Linux 9 (`rockylinux:9` — [Ver en Docker Hub](https://hub.docker.com/_/rockylinux))
- **Enlace al Dockerfile en el repositorio:** [Dockerfile](Dockerfile)
- **Capturas de `docker build` y `docker images`:**

[PEGAR AQUÍ FOTO 1: docker build -t g04-rocky:1.0 . && docker images]

---

## 2. Contenedor

| Comando | Captura | Explicación |
| :--- | :--- | :--- |
| `docker run` | Evidencia 2a | Inicia en segundo plano (`-dit`) el contenedor `g04-app` a partir de la imagen `g04-rocky:1.0`. |
| `docker ps` | Evidencia 2a | Lista los contenedores en ejecución y confirma que `g04-app` está activo (`Up`). |
| `docker exec` | Evidencia 2a | Ejecuta `whoami` dentro del contenedor activo, comprobando que corre bajo el usuario sin privilegios `estudiante`. |
| `docker logs` | Evidencia 2a | Muestra la salida estándar y registros generados por el contenedor `g04-app`. |
| `docker inspect` | Evidencia 2b | Consulta en formato JSON/Go-template el nombre, estado (`running`) y usuario configurado (`estudiante`). |
| `docker stop` | Evidencia 2b | Detiene de manera controlada la ejecución del contenedor `g04-app`. |
| `docker rm` | Evidencia 2b | Elimina el contenedor detenido para liberar recursos y mantener limpio el entorno local. |

- **Evidencia 2a (`run`, `ps`, `exec`, `logs`):**  

[PEGAR AQUÍ FOTO 2: docker run, ps, exec whoami y logs]

- **Evidencia 2b (`inspect`, `stop`, `rm`):**  

[PEGAR AQUÍ FOTO 3: docker inspect, stop, rm y ps -a]

---

## 3. Docker Hub

- **URL pública:** [https://hub.docker.com/r/sofiaguetio/g04-rocky](https://hub.docker.com/r/sofiaguetio/g04-rocky)
- **Capturas de `push`, `pull` y `README`:**
  - **Publicación (`docker push`):**  

[PEGAR AQUÍ FOTO 4: docker push sofiaguetio/g04-rocky:1.0]

  - **Descarga (`docker pull`):**  

[PEGAR AQUÍ FOTO 5: docker pull sofiaguetio/g04-rocky:1.0]

  - **Repositorio público y descripción en Docker Hub:**  

[PEGAR AQUÍ FOTO 6: captura web de Docker Hub]

---

## 4. Kubernetes

- **Enlace al YAML:** [deployment-g04.yaml](deployment-g04.yaml)
- **`kubectl get nodes` y `get pods -o wide` (estado inicial con 2 réplicas):**  

[PEGAR AQUÍ FOTO 7: minikube Ready y 2 pods Running]

- **`git --version` y `whoami` dentro del pod:**  

[PEGAR AQUÍ FOTO 8: git version 2.52.1 y estudiante]

- **Antes y después de borrar el pod (escalado a 4 réplicas y autorrecuperación):**
  - **Antes de eliminar el Pod (`g04-rocky-deploy-769974c758-6d88l`):**  

[PEGAR AQUÍ FOTO 9: 4 pods Running antes de borrar]

  - **Después de eliminar el Pod (reemplazado automáticamente por `g04-rocky-deploy-769974c758-vzgg4`):**  

[PEGAR AQUÍ FOTO 10: pod deleted y nuevo pod vzgg4 Running]

- **¿Quién recrea el pod?:**  
  El **ReplicaSet** gestionado por el **Deployment** (`g04-rocky-deploy`), a través del controlador de replicación del **kube-controller-manager** en el plano de control de Kubernetes. Al detectar que el número de Pods activos bajó de 4 a 3, reconcilia el estado actual con el estado deseado (`replicas: 4`) y crea automáticamente un nuevo Pod.

---

## Código del sprint

- **Código asignado al Grupo G04:** `ND04-EFUT` (verificado mediante `codigo_sprint3.txt` y `date` en `g04-consola` y `g04-grafica`).

---

## Errores encontrados

| Error | Causa probable | Solución | Fuente (título, enlace, fecha de consulta) |
| :--- | :--- | :--- | :--- |
| `Error response from daemon: No such image: g04-rocky:1.0` al ejecutar `docker pull` | Al descargar desde el registro público faltaba anteponer el espacio de nombres (usuario) de Docker Hub antes del nombre de la imagen. | Ejecutar `docker pull sofiaguetio/g04-rocky:1.0` especificando el repositorio completo en Docker Hub. | Docker Docs — *docker image pull*, [https://docs.docker.com/reference/cli/docker/image/pull/](https://docs.docker.com/reference/cli/docker/image/pull/), consultado el 14/12/2026 |
| Estado `CrashLoopBackOff` / `Completed` en Pods iniciales de Kubernetes | La imagen base `rockylinux:9` finaliza inmediatamente su proceso principal si no recibe un comando continuo en primer plano. | Definir `command: ["sleep", "infinity"]` en la especificación del contenedor dentro de `deployment-g04.yaml`. | Kubernetes Documentation — *Deployments*, [https://kubernetes.io/docs/concepts/workloads/controllers/deployment/](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/), consultado el 14/12/2026 |
| Saturación y congelamiento de la consola TTY directa en VirtualBox al correr Minikube | Alto consumo simultáneo de RAM/CPU entre el entorno gráfico/TTY de VirtualBox y el clúster Docker de Minikube. | Administrar `g04-consola` mediante conexión remota SSH desde Windows (`ssh lguetio@...`), reduciendo la carga gráfica de la VM. | Red Hat / AlmaLinux Docs — *Configuring and using OpenSSH*, [https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/securing_networks/assembly_using-secure-communications-between-two-systems-with-openssh_securing-networks](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/securing_networks/assembly_using-secure-communications-between-two-systems-with-openssh_securing-networks), consultado el 14/12/2026 |

---

## Lo que hizo cada integrante

| Integrante | Qué hizo | Commits |
| :--- | :--- | :--- |
| **Laura** | Configuración de VMs (`g04-consola` y `g04-grafica`), validación del código `ND04-EFUT`, construcción de la imagen `g04-rocky:1.0`, pruebas de ciclo de vida de contenedores (`run`, `ps`, `exec`, `logs`, `inspect`, `stop`, `rm`) y despliegue en Kubernetes. | *(Pegar enlaces/hashes de sus 2 commits)* |
| **Luna** | Publicación y verificación de portabilidad de `sofiaguetio/g04-rocky:1.0` en Docker Hub, carga de evidencias y apoyo en pruebas y sustentación. | *(Pegar enlaces/hashes de sus 2 commits)* |
| **Esteban** | Documentación técnica del Sprint 3, estructuración de la página de cierre en GitHub Pages, tabla de errores y validación final del repositorio. | *(Pegar enlaces/hashes de sus 2 commits)* |
