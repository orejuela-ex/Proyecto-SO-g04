# Proyecto Final — Sistemas Operativos (Diurna)

Proyecto Final SO — Grupo 4

## Objetivo

Montar dos máquinas virtuales con Linux en VirtualBox, configurarlas, publicar en Docker Hub una imagen propia, desplegarla en Kubernetes y documentar el proceso en este sitio.

## Integrantes y lo que hizo cada uno

| Integrante | Parte del proyecto |
| :--- | :--- |
| **Laura Guetio** | Máquinas virtuales, redes, SSH y firewall. |
| **Luna Pachón** | Docker, scripts, publicación de imágenes y sitio web. |
| **Esteban Orejuela** | Coordinación, organización del repositorio y documentación del proyecto. |

## Distribuciones del grupo y ficha técnica

| VM Gráfica | VM Consola | Imagen base de Dockerfile |
| :--- | :--- | :--- |
| **Debian 12** | **AlmaLinux 9** | **Rocky Linux 9** |

* **Debian 12 (Bookworm):** Familia Debian, arquitectura `x86_64`, gestor de paquetes `apt`, entorno gráfico para pruebas y administración remota (`g04-grafica`).
* **AlmaLinux 9:** Familia RHEL (Red Hat Enterprise Linux), arquitectura `x86_64`, gestor de paquetes `dnf`, servidor de consola para servicios, usuarios, firewall, Docker y Kubernetes (`g04-consola`).
* **Rocky Linux 9:** Familia RHEL, imagen base oficial ligera (`rockylinux:9`) en Docker Hub utilizada para construir el contenedor `g04-rocky:1.0` con `git`, `curl`, `nano` y `gcc`.

## Cuadro comparativo del instalador

<table>
  <thead>
    <tr>
      <th>Característica</th>
      <th>VM Gráfica: Debian 12</th>
      <th>VM Consola: AlmaLinux 9</th>
      <th>Imagen Base Dockerfile: Rocky Linux 9</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Instalador del sistema</strong></td>
      <td>Debian Installer / Calamares</td>
      <td>Anaconda</td>
      <td>Anaconda (no aplica en contenedor mínimo)</td>
    </tr>
    <tr>
      <td><strong>Herramienta de particionado</strong></td>
      <td>parted / fdisk / GParted / LVM</td>
      <td>Blivet-GUI / parted / fdisk / LVM</td>
      <td>parted / fdisk / LVM (gestionado por el host)</td>
    </tr>
    <tr>
      <td><strong>Instalar y actualizar paquetes</strong></td>
      <td><code>apt update &amp;&amp; apt upgrade</code> / <code>apt install</code></td>
      <td><code>dnf update</code> / <code>dnf install</code></td>
      <td><code>dnf update</code> / <code>dnf install</code> (o <code>microdnf</code>)</td>
    </tr>
    <tr>
      <td><strong>Firewall por defecto</strong></td>
      <td><code>ufw</code> / <code>nftables</code> / <code>iptables</code></td>
      <td><code>firewalld</code> (<code>firewall-cmd</code>)</td>
      <td><code>firewalld</code> (<code>firewall-cmd</code>)</td>
    </tr>
    <tr>
      <td><strong>Grupo de administradores</strong></td>
      <td><code>sudo</code></td>
      <td><code>wheel</code></td>
      <td><code>wheel</code></td>
    </tr>
    <tr>
      <td><strong>Iniciar y detener servicios</strong></td>
      <td><code>systemctl start</code> / <code>systemctl stop</code></td>
      <td><code>systemctl start</code> / <code>systemctl stop</code></td>
      <td><code>systemctl start</code> / <code>systemctl stop</code></td>
    </tr>
  </tbody>
</table>

## Páginas del proyecto

* [Sprint 1 — Instalación y configuración inicial](https://orejuela-ex.github.io/Proyecto-SO-g04/sprint-1.html)
* [Sprint 2 — Usuarios, permisos, firewall, automatización, procesos y Docker](https://orejuela-ex.github.io/Proyecto-SO-g04/sprint-2.html)
* [Sprint 3 — Dockerfile, Docker Hub y Kubernetes (Cierre)](https://orejuela-ex.github.io/Proyecto-SO-g04/sprint-3.html)

## Conclusiones

**Laura Guetio:**  
Logré configurar y comunicar dos entornos Linux distintos (Debian 12 y AlmaLinux 9) mediante llaves SSH y reglas de firewall, entendiendo cómo proteger servicios y controlar qué puertos quedan abiertos. Además, comprobé la diferencia entre virtualizar un sistema operativo completo y levantar contenedores ligeros con Docker sobre Rocky Linux 9, aplicando buenas prácticas como el uso de un usuario sin privilegios.

**Luna Pachón:**  
Aprendí a publicar y verificar la portabilidad de una imagen propia en Docker Hub y a estructurar la documentación técnica del proyecto en GitHub Pages. Comprendí cómo aislar carpetas compartidas entre usuarios, automatizar tareas con scripts en Bash usando códigos de salida y monitorear el ciclo de vida de los procesos en Linux.

**Esteban Orejuela:**  
Consolidé la orquestación de contenedores en Kubernetes utilizando Minikube, comprobando cómo un Deployment y su ReplicaSet garantizan el escalado y la autorrecuperación automática de Pods. También reforcé la gestión del repositorio, la documentación de errores con fuentes oficiales y la coordinación del trabajo en equipo.

## Uso de inteligencia artificial

Utilizamos inteligencia artificial como herramienta de guía para estructurar y redactar de forma técnica nuestra documentación, apoyar la maquetación en HTML y CSS del sitio GitHub Pages y resolver dudas durante la configuración de redes y servicios en las máquinas virtuales.

## Repositorio y sitio web

* **Repositorio:** [https://github.com/orejuela-ex/Proyecto-SO-g04](https://github.com/orejuela-ex/Proyecto-SO-g04)
* **Sitio en GitHub Pages:** [https://orejuela-ex.github.io/Proyecto-SO-g04/](https://orejuela-ex.github.io/Proyecto-SO-g04/)

<link rel="stylesheet" href="{{ '/recursos/css/style.css' | relative_url }}">
