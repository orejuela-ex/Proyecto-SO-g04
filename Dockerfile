# Imagen base oficial de Rocky Linux 9
FROM rockylinux:9

# Instala git, curl, el editor nano y el compilador gcc, y limpia la caché de dnf
RUN dnf -y install --allowerasing git curl nano gcc && dnf clean all

# Crea el usuario sin privilegios de administrador 'estudiante'
RUN useradd -m estudiante

# Define el usuario por defecto con el que se ejecutará el contenedor
USER estudiante

# Establece el directorio de trabajo inicial dentro del contenedor
WORKDIR /home/estudiante

# Mantiene el contenedor en ejecución continua en segundo plano
CMD ["sleep", "infinity"]
