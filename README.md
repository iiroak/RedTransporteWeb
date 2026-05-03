# RedTransporteWeb

Landing page para [RedTransporteAPI](https://github.com/iiroak/RedTransporteAPI) — API unificada para el transporte público de Santiago de Chile.

## 🚀 Inicio Rápido

```bash
# Clonar el repositorio
git clone https://github.com/iiroak/RedTransporteWeb.git
cd RedTransporteWeb

# Instalar dependencias
pnpm install

# Desarrollo local
pnpm dev

# Producción
pnpm build
pnpm preview
```

Sitio disponible en [http://localhost:4321](http://localhost:4321)

## 🐳 Docker

### Usar imagen pre-construida

```bash
docker pull ghcr.io/iiroak/redtransporteweb:latest
docker run -d -p 4321:4321 ghcr.io/iiroak/redtransporteweb:latest
```

### Con docker-compose

```yaml
services:
  web:
    image: ghcr.io/iiroak/redtransporteweb:latest
    ports:
      - "4321:4321"
    restart: unless-stopped
```

```bash
docker-compose up -d
```

### Construir localmente

```bash
docker build -t redtransporteweb .
docker run -d -p 4321:4321 redtransporteweb
```

## 🌐 Endpoints de la API

La web documenta los siguientes servicios de RedTransporteAPI:

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/stops/search?q=providencia` | Buscar paraderos |
| GET | `/stops/{code}` | Info de paradero |
| GET | `/stops/{code}/predictions` | Predicciones en tiempo real |
| GET | `/routes` | Listar recorridos |
| GET | `/routes/{id}` | Detalle de recorrido |
| GET | `/nearby/stops?lat=...&lon=...` | Paraderos cercanos |
| GET | `/routing/plan?from_lat=...&to_lat=...` | Planificar ruta (RAPTOR) |

Documentación completa en [https://github.com/iiroak/RedTransporteAPI](https://github.com/iiroak/RedTransporteAPI)

## 🛠️ Stack

- **Astro** — Framework web
- **Tailwind CSS** — Estilos
- **TypeScript** — Tipado estático
- **pnpm** — Gestor de paquetes

## 📁 Estructura

```
├── src/
│   ├── components/   # Componentes Astro
│   ├── layouts/       # Layouts
│   ├── pages/         # Rutas
│   └── styles/        # CSS global
├── public/            # Assets estáticos
├── .github/workflows/ # CI/CD para Docker
├── Dockerfile
└── docker-compose.yml
```

## 🤝 Contributing

Las contribuciones son bienvenidas. Por favor, abre un issue o PR en GitHub.

## 📄 Licencia

GPL-3.0