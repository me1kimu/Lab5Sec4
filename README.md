# Lab5 - SSH Traffic Analysis

## Descripción
Este laboratorio implementa un entorno Docker para analizar el tráfico SSH entre diferentes versiones de Ubuntu y sus clientes OpenSSH correspondientes.

## Contenedores

- **C1**: Ubuntu 16.10 (Yakkety) - Cliente SSH
- **C2**: Ubuntu 18.10 (Cosmic) - Cliente SSH  
- **C3**: Ubuntu 20.10 (Groovy) - Cliente SSH
- **C4/S1**: Ubuntu 22.10 (Kinetic) - Cliente y Servidor SSH

## Nota sobre compatibilidad de Ubuntu

**IMPORTANTE**: Ubuntu 16.10, 18.10, 20.10 y 22.10 son versiones EOL (End of Life) que ya no reciben soporte oficial. Los Dockerfiles están configurados para usar `old-releases.ubuntu.com` en lugar de los repositorios estándar.

### Compatibilidad con OpenSSH

Todas estas versiones de Ubuntu son compatibles con OpenSSH, sin embargo:

- Ubuntu 16.10 incluye OpenSSH 7.3
- Ubuntu 18.10 incluye OpenSSH 7.7
- Ubuntu 20.10 incluye OpenSSH 8.3
- Ubuntu 22.10 incluye OpenSSH 9.0

Las versiones más antiguas de OpenSSH pueden tener algoritmos de cifrado y métodos de autenticación que han sido deprecados en versiones más recientes por razones de seguridad.

## Requisitos

- Docker
- Docker Compose
- Tshark o Wireshark (para análisis de capturas)

## Uso

### 1. Construir y levantar los contenedores

```bash
docker compose up -d --build
```

**Nota**: La construcción puede tardar varios minutos debido a que las versiones de Ubuntu son EOL y deben descargarse de `old-releases.ubuntu.com`.

### 2. Verificar versiones de SSH instaladas

```bash
./check_versions.sh
```

### 3. Capturar tráfico automáticamente

```bash
./capture_traffic.sh
```

Este script capturará el tráfico SSH de cada cliente conectándose al servidor S1.

### 4. Captura manual (opcional)

Usar `setup_lab.sh` para obtener instrucciones detalladas de captura manual.

### 5. Compilar el informe LaTeX

```bash
./compile_report.sh
```

Este script compilará `lab05_informe.tex` y generará `lab05_informe.pdf`.

### 6. Analizar capturas

Las capturas se guardan en `./captures/` en formato pcap. Pueden ser analizadas con:

```bash
tshark -r captures/c1_traffic.pcap
```

### 5. Obtener información de versiones SSH

```bash
# Ver versión en C1
docker exec c1_ubuntu1610 ssh -V

# Ver versión en C2
docker exec c2_ubuntu1810 ssh -V

# Ver versión en C3
docker exec c3_ubuntu2010 ssh -V

# Ver versión en C4
docker exec c4_s1_ubuntu2210 ssh -V
```

### 6. Detener los contenedores

```bash
docker compose down
```

## Estructura del proyecto

```
.
├── dockerfiles/
│   ├── Dockerfile.c1    # Ubuntu 16.10 + SSH client
│   ├── Dockerfile.c2    # Ubuntu 18.10 + SSH client
│   ├── Dockerfile.c3    # Ubuntu 20.10 + SSH client
│   └── Dockerfile.c4    # Ubuntu 22.10 + SSH client/server
├── docker-compose.yml   # Orquestación de contenedores
├── setup_lab.sh         # Script de configuración
├── capture_traffic.sh   # Script de captura automática
├── check_versions.sh    # Script para verificar versiones SSH
├── compile_report.sh    # Script para compilar el informe LaTeX
├── lab05_informe.tex    # Plantilla del informe LaTeX
└── Desarrollo/          # Imágenes para el informe
    ├── exchange.png
    └── trafico.png
```

## Credenciales

- **Usuario**: prueba
- **Contraseña**: prueba

## Fingerprinting del tráfico SSH

El fingerprinting permite identificar implementaciones de clientes y servidores SSH basándose en los algoritmos negociados durante el Key Exchange.

Para extraer estas huellas digitales de las capturas, se puede usar:
- Zeek (anteriormente Bro)
- Scripts de Python personalizados
- Wireshark con plugins especializados
