---
layout: default
title: Sprint 3 · Cierre
---

# Sprint 3 · Cierre

**Video del sprint (5 min):** [Ver sustentación en YouTube](enlace-de-youtube)

---

## 1. Dockerfile

* **Imagen base:** Rocky Linux 9 (`rockylinux:9` — [Ver en Docker Hub](https://hub.docker.com/_/rockylinux))
* **Enlace al Dockerfile en el repositorio:** [Dockerfile](Dockerfile)
* **Capturas de `docker build` y `docker images`:**
  ![Construcción de imagen y listado](evidencias/01-docker-build-images-g04.png)

---

## 2. Contenedor

| Comando | Captura | Explicación |
| :--- | :--- | :--- |
| `docker run` | `02a-contenedor-run-ps-exec-logs-g04.png` | Inicia en segundo plano (`-dit`) el contenedor `g04-app` a partir de la imagen `g04-rocky:1.0`. |
| `docker ps` | `02a-contenedor-run-ps-exec-logs-g04.png` | Lista los contenedores en ejecución y confirma que `g04-app` está activo (`Up`). |
| `docker exec` | `02a-contenedor-run-ps-exec-logs-g04.png` | Ejecuta `whoami` dentro del contenedor activo, comprobando que corre bajo el usuario sin privilegios `estudiante`. |
| `docker logs` | `02a-contenedor-run-ps-exec-logs-g04.png` | Muestra la salida estándar y registros generados por el contenedor `g04-app`. |
| `docker inspect` | `02b-contenedor-inspect-stop-rm-g04.png` | Consulta en formato JSON/Go-template el nombre, estado (`running`) y usuario configurado (`estudiante`). |
| `docker stop` | `02b-contenedor-inspect-stop-rm-g04.png` | Detiene de manera controlada la ejecución del contenedor `g04-app`. |
| `docker rm` | `02b-contenedor-inspect-stop-rm-g04.png` | Elimina el contenedor detenido para liberar recursos y mantener limpio el entorno local. |

* **Evidencia 2a (`run`, `ps`, `exec`, `logs`):**  
  ![Run, ps, exec y logs](evidencias/02a-contenedor-run-ps-exec-logs-g04.png)

* **Evidencia 2b (`inspect`, `stop`, `rm`):**  
  ![Inspect, stop y rm](evidencias/02b-contenedor-inspect-stop-rm-g04.png)

---

## 3. Docker Hub

* **URL pública:** [https://hub.docker.com/r/sofiaguetio/g04-rocky](https://hub.docker.com/r/sofiaguetio/g04-rocky)
* **Capturas de `push`, `pull` y `README`:**
  * **Publicación (`docker push`):**  
    ![Docker push](evidencias/03a_dockerhub_push_g04.png)
  * **Descarga (`docker pull`):**  
    ![Docker pull](evidencias/03b_dockerhub_pull_g04.png)
  * **Repositorio público y descripción en Docker Hub:**  
    ![Docker Hub Web](evidencias/03c_docker_hub_web_readme_g04.png)

---

## 4. Kubernetes

* **Enlace al YAML:** [deployment-g04.yaml](deployment-g04.yaml)
* **`kubectl get nodes` y `get pods -o wide` (estado inicial con 2 réplicas):**  
  ![Nodos y Pods](evidencias/04a_k8s_nodes_pods_g04.png)
* **`git --version` y `whoami` dentro del pod:**  
  ![Exec dentro del Pod](evidencias/04b_k8s_exec_git_whoami_g04.png)
* **Antes y después de borrar el pod (escalado a 4 réplicas y autorrecuperación):**
  * **Antes de eliminar el Pod (`g04-rocky-deploy-769974c758-6d88l`):**  
    ![Antes de borrar el pod](evidencias/04c_k8s_scale_4_antes_g04.png)
  * **Después de eliminar el Pod (reemplazado automáticamente por `g04-rocky-deploy-769974c758-vzgg4`):**  
    ![Después de borrar el pod](evidencias/04d_k8s_delete_recreate_despues_g04.png)
* **¿Quién recrea el pod?:**  
  El **ReplicaSet** gestionado por el **Deployment** (`g04-rocky-deploy`), a través del controlador de replicación del **kube-controller-manager** en el plano de control de Kubernetes. Al detectar que el número de Pods activos bajó de 4 a 3, reconcilia el estado actual con el estado deseado (`replicas: 4`) y crea automáticamente un nuevo Pod.

---

## Código del sprint

* **Código asignado al Grupo G04:** `ND04-EFUT` (verificado mediante `codigo_sprint3.txt` y `date` en `g04-consola` y `g04-grafica`).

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

