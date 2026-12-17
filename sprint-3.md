---
layout: default
title: Sprint 3 · Cierre
---

# Sprint 3 · Cierre

---

## 1. Dockerfile

- **Imagen base:** Rocky Linux 9 (`rockylinux:9` — [Ver en Docker Hub](https://hub.docker.com/_/rockylinux))
- **Enlace al Dockerfile en el repositorio:** [Dockerfile](https://github.com/orejuela-ex/Proyecto-SO-g04/blob/main/Dockerfile)
- **Capturas de `docker build` y `docker images`:**

<img width="1280" height="800" alt="WhatsApp Image 2026-12-16 at 4 24 57 PM" src="https://github.com/user-attachments/assets/4b11f75c-6a8c-4738-86fe-b019f971ca50" />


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

<img width="1280" height="800" alt="02a-contnedor-run-ps-exec-logs-g04" src="https://github.com/user-attachments/assets/9a3cbd13-558b-4947-80cc-91353d617984" />


- **Evidencia 2b (`inspect`, `stop`, `rm`):**  

<img width="1280" height="800" alt="02b-contenedor-inspect-stop-rm-g04" src="https://github.com/user-attachments/assets/699f6854-c4a9-4559-b062-b93d35e8bdad" />


---

## 3. Docker Hub

- **URL pública:** [https://hub.docker.com/r/sofiaguetio/g04-rocky](https://hub.docker.com/r/sofiaguetio/g04-rocky)
- **Capturas de `push`, `pull` y `README`:**
  - **Publicación (`docker push`):**  

<img width="1280" height="800" alt="03a_dockerhub_push_g04" src="https://github.com/user-attachments/assets/edcc05e8-37d0-4ded-8dbe-c2e0b568d3b6" />


- **Descarga (`docker pull`):**  

<img width="1280" height="800" alt="03b_dockerhub_pull_g04" src="https://github.com/user-attachments/assets/fca3fba5-24f5-4a34-b461-9065bcfce397" />


- **Repositorio público y descripción en Docker Hub:**  

<img width="1278" height="732" alt="03c_docker_hub_web_readme_g04" src="https://github.com/user-attachments/assets/c8c5e2dd-0be7-45d2-bf34-8d66f31abd66" />


---

## 4. Kubernetes

- **Enlace al YAML:** [deployment-g04.yaml](https://github.com/orejuela-ex/Proyecto-SO-g04/blob/main/deployment-g04.yaml)
- **`kubectl get nodes` y `get pods -o wide` (estado inicial con 2 réplicas):**  

<img width="1279" height="719" alt="04a_k8s_nodes_pods_g04" src="https://github.com/user-attachments/assets/901a234b-fc9d-4d73-bd38-8abea05b0fdf" />


- **`git --version` y `whoami` dentro del pod:**  

<img width="1279" height="480" alt="04b_k8s_exec_git_whoami_g04" src="https://github.com/user-attachments/assets/369e6e11-0269-41f5-a23e-2546c1e8bfcb" />


- **Antes y después de borrar el pod (escalado a 4 réplicas y autorrecuperación):**
  - **Antes de eliminar el Pod (`g04-rocky-deploy-769974c758-6d88l`):**  

<img width="1279" height="630" alt="04c_k8s_scale_antes_g04" src="https://github.com/user-attachments/assets/be38f4bc-92f2-455f-845e-89317d49c09c" />


- **Después de eliminar el Pod (reemplazado automáticamente por `g04-rocky-deploy-769974c758-vzgg4`):**  

<img width="1279" height="538" alt="04d_k8s_delete_recreate_despues_g04" src="https://github.com/user-attachments/assets/4612dc42-d7e4-40a3-99a0-e2690ce8d582" />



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
| **Laura** | Configuración de VMs (`g04-consola` y `g04-grafica`), validación del código `ND04-EFUT`, construcción de la imagen `g04-rocky:1.0`, pruebas de ciclo de vida de contenedores (`run`, `ps`, `exec`, `logs`, `inspect`, `stop`, `rm`) y despliegue en Kubernetes. | [`5cfdcef`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/5cfdcef0b549d296fa2b3fa5bf1ded7841a004e5)<br>[`edfd48c`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/edfd48cdfc4b093af5d22396a9a107a664fd1625) |
| **Luna** | Publicación y verificación de portabilidad de `sofiaguetio/g04-rocky:1.0` y estructuración de la página de cierre en GitHub Pages. | [`b2de917`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/b2de917ea2c39d5a46c12cb6c8beade113fa4ba0)<br>[`a38968d`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/a38968d67b287a183973f74f9e6442f4958eadd2) |
| **Esteban** | Documentación técnica del Sprint 3, tabla de errores y validación final del repositorio. | [`9b98ed4`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/9b98ed4bf0e6a9751b46b3a40db1970dcd2834c9)<br>[`e692ea9`](https://github.com/orejuela-ex/Proyecto-SO-g04/commit/e692ea9261ad277cef99a37394dd090708f63095) |

---

## Video de sustentación – Sprint 3

(https://youtu.be/5SZQGDvT4Q4?si=rSU244NhqhNGLrTr)
