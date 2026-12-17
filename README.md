
# Proyecto final Sistema Operativos Diurna
Proyecto Final SO Grupo 4
# Objetivo
Montar dos máquinas virtuales con Linux en VirtualBox, configurarlas, publicar en Docker Hub una imagen propia, desplegarla en Kubernetes y contar lo que hicimos en este sitio.
## Integrantes y lo que hizo cada uno

| Integrante | Parte del proyecto |
|---|---|
| Juan Orejuela | Coordinación y repositorio |
| Laura Guetio | Máquinas virtuales y red |
| Luna Pachon | Docker, scripts y sitio web |

# Distribución del grupo
| VM Gráfica | VM consola | Imagen base de Dockerfila | 
|---|---|---|
| Debian | AlmaLinux | Rocky Linux |

## Cuadro comparativo del instalador

Aquí va el cuadro de mínimo 6 filas (instalador, herramienta de particionado, comando para instalar y actualizar paquetes, firewall, grupo de administradores y comando para iniciar y detener servicios).
<table>
  <thead>
    <tr>
      <th>Característica</th>
      <th>VM Gráfica: Debian</th>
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
 Conclusiones
 
° Sobre las máquinas virtuales y la red: Logramos configurar y comunicar dos entornos Linux distinto (Debian y Alma Linux) mediante llaves SSH y reglas de firewall, entiendo cómo proteger servicios y controlar que puertos quedan abiertos hacia afuera.

° Sobre permisos, scripts y procesos: Vimos en la práctica como aislar carpetas compartidas entre usuarios, automatizar tareas con scripts en Bash usando códigos de salida y monitorear el ciclo de la vida de los procesos, incluyendo los estados detenidos y zombis.

° Sobre Docker y Kubernetes: Comprobamos la diferencia entre visualizar un sistema operativo completo y levantar contenedores ligeros con Docker sobre Rocky Linux, para luego publicarlos en Docker Hub y orquestarlos en Kubernetes con Minikube, logrando escalado y autorecuperacion automatica de Pods mediante Deployment.

## Uso de inteligencia artificial
Utilizamos inteligencia artificial como herramienta de guía para estructurar y redactar de forma técnica nuestra documentación, apoyar la maquetación en HTML y CSS del sitio GitHub Pages, y resolver dudas puntualizadas durante la configuración de red y servicios en las maquinas virtuales.

## Repositorio
https://github.com/orejuela-ex/Proyecto-SO-g04.git

## Link de la pagina
https://orejuela-ex.github.io/Proyecto-SO-g04/sprint-1.html

<link rel="stylesheet" href="{{ '/recursos/css/style.css' | relative_url }}">
