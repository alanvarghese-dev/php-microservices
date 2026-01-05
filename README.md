PHP Microservices with Docker

A modern, containerized microservices architecture built with PHP, MySQL, Nginx, and Docker Compose. This project demonstrates a scalable microservices setup with API, frontend, database, and load balancing services.

📋 Project Overview

A complete microservices ecosystem featuring:

- **PHP 8.2 API** with RESTful endpoints
    
- **MySQL 8.4 Database** with persistent storage
    
- **Nginx Frontend** with interactive dashboard
    
- **Load Balancer** for horizontal scaling
    
- **Health Monitoring** and auto-recovery
    
- **Complete Docker** containerization

🏗️ Architecture

┌─────────────────┐     ┌──────────────┐     ┌──────────────┐
│   Frontend      │────▶│     API      │────▶│   Database   │
│   (Nginx)       │     │   (PHP 8.2)  │     │   (MySQL)    │
│   Port: 9000    │     │              │     │              │
└─────────────────┘     └──────────────┘     └──────────────┘
         │                       │
         └───────────────────────┘
                   │
         ┌─────────▼─────────┐
         │   Load Balancer   │
         │     (Nginx)       │
         │   Port: 9001      │
         └───────────────────┘

    

## 🚀 Quick Start

### Prerequisites

- Docker Engine 20.10+
    
- Docker Compose 2.0+
    
- Git
    

Installation & Deployment

# 1. Clone the repository
git clone https://github.com/yourusername/php-microservices.git
cd php-microservices

# 2. Start all services
./start.sh

# Or manually:
docker-compose up -d --build

# 3. Access the application
Open http://localhost:9000 in your browser

Alternative One-Command Deployment

chmod +x deploy.sh && ./deploy.sh

## 🎯 Access URLs

|Service|URL|Port|Description|
|---|---|---|---|
|**Frontend Dashboard**|[http://localhost:8000](http://localhost:8000/)|8000|Interactive web interface|
|**API Documentation**|[http://localhost:8000/api/](http://localhost:8000/api/)|8000|API endpoints & info|
|**Load Balancer**|[http://localhost:8081](http://localhost:8081/)|8081|Nginx load balancer|
|**Database**|mysql:3306|3306|MySQL internal connection|


## 🔧 Project Structure

php-microservices/
├── api/                          # PHP API Service
│   ├── src/                      # PHP source code
│   │   ├── index.php            # Main API endpoint
│   │   ├── health.php           # Health check endpoint
│   │   ├── users.php            # Users API endpoint
│   │   ├── products.php         # Products API endpoint
│   │   └── orders.php           # Orders API endpoint
│   └── Dockerfile               # PHP Docker configuration
├── frontend/                     # Frontend Service
│   ├── public/                  # Static web files
│   │   └── index.html           # Dashboard HTML
│   └── Dockerfile               # Nginx Docker configuration
├── nginx/                        # Load Balancer
│   └── nginx.conf               # Nginx configuration
├── database/                     # Database scripts
│   └── init/                    # Initialization SQL
├── scripts/                      # Management scripts
│   ├── start.sh                 # Start services
│   ├── stop.sh                  # Stop services
│   ├── deploy.sh                # Complete deployment
│   ├── monitor-services.sh      # Service monitoring
│   └── system-test.sh           # System testing
├── docker-compose.yml           # Main Docker configuration
├── .env                         # Environment variables
├── .gitignore                   # Git ignore rules
└── README.md                    # This file


📡 API Endpoints

### RESTful Endpoints

|Method|Endpoint|Description|Example Response|
|---|---|---|---|
|`GET`|`/api/`|API information|`{"service": "PHP Microservice API", "status": "success"}`|
|`GET`|`/api/health.php`|Health check|`{"status": "healthy", "service": "PHP API"}`|
|`GET`|`/api/users.php`|List all users|`{"status": "success", "data": [...], "count": 2}`|
|`GET`|`/api/products.php`|List all products|`{"status": "success", "data": [...], "count": 3}`|
|`POST`|`/api/products.php`|Create new product|`{"status": "success", "message": "Product created"}`|
|`GET`|`/api/orders.php`|List all orders|`{"status": "success", "data": [...], "count": 0}`|

Database Schema

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table  
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10, 2),
    status ENUM('pending', 'processing', 'completed', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

## ⚙️ Configuration

### Environment Variables

Create `.env` file:

# Database Configuration
DB_ROOT_PASSWORD=your_secure_root_password
DB_PASSWORD=your_secure_user_password

# Optional: Customize service ports
FRONTEND_PORT=8000
LOAD_BALANCER_PORT=8081

### Port Configuration

|Service|Container Port|Host Port|Can be changed to|
|---|---|---|---|
|Frontend|80|8000|Any available port|
|Load Balancer|80|8081|Any available port|
|MySQL|3306|Internal only|-|


## 🛠️ Management Commands

### Service Management

# Start all services
./start.sh
# or
docker-compose up -d

# Stop all services  
./stop.sh
# or
docker-compose down

# Stop and remove volumes (WARNING: deletes data)
docker-compose down -v

# Restart specific service
docker-compose restart api

# Rebuild and restart
docker-compose up -d --build

# View service status
./monitor-services.sh
# or
docker-compose ps

### Scaling

# Scale API to 3 instances
docker-compose up -d --scale api=3

# Check scaled instances
docker-compose ps

### Database Operations

# Access MySQL shell
docker-compose exec mysql mysql -uapp_user -puserpass123 microservices_db

# Backup database
docker-compose exec mysql mysqldump -uapp_user -puserpass123 microservices_db > backup.sql

# Restore database
docker-compose exec mysql mysql -uapp_user -puserpass123 microservices_db < backup.sql

# Create database dump
docker-compose exec mysql mysqldump -uroot -prootpass123 --all-databases > full-backup.sql

### Monitoring & Debugging

# View logs for all services
docker-compose logs -f

# View specific service logs
docker-compose logs api
docker-compose logs mysql
docker-compose logs frontend

# Check resource usage
docker stats

# Test API endpoints
curl http://localhost:8000/api/health.php
curl http://localhost:8000/api/users.php

# Run system tests
./system-test.sh

# Check service health
curl -s http://localhost:8000/api/health.php | jq '.status'

🔍 Troubleshooting

### Common Issues

|Issue|Solution|
|---|---|
|**Port already in use**|Change ports in `docker-compose.yml` or free the port: `sudo kill -9 $(sudo lsof -t -i:9000)`|
|**Database connection error**|Wait 30-60 seconds for MySQL to initialize, check logs: `docker-compose logs mysql`|
|**Container won't start**|Check Docker logs: `sudo journalctl -u docker.service`|
|**Permission denied**|Ensure Docker daemon is running: `sudo systemctl start docker`|
|**"No such file or directory"**|Ensure all required directories exist: `mkdir -p api/src frontend/public nginx database/init`|


### Debug Commands

# Check container network
docker network inspect php-microservices_microservices_network

# Test connectivity between containers
docker-compose exec api ping mysql
docker-compose exec frontend ping api

# Check container resource limits
docker-compose exec api free -m
docker-compose exec api df -h

# View PHP error logs
docker-compose exec api tail -f /var/log/apache2/error.log

# Check MySQL error logs
docker-compose exec mysql tail -f /var/log/mysql/error.log

### Reset Everything

# Complete reset (deletes all data)
docker-compose down -v
docker system prune -a -f
docker volume prune -f
docker network prune -f

# Fresh start
docker-compose up -d --build

🚀 Production Deployment

### Security Hardening

1. **Update passwords** in `.env` file
    
2. **Enable SSL/TLS** for frontend
    
3. **Configure firewall** rules
    
4. **Set up monitoring** (Prometheus + Grafana)
    
5. **Implement backup** strategy
    

### Scaling for Production

# Create production override
cp docker-compose.yml docker-compose.prod.yml

# Update for production:
# - Remove development mounts
# - Add resource limits
# - Configure logging
# - Set restart policies to 'unless-stopped'

### Environment Variables for Production

# .env.production
DB_ROOT_PASSWORD=very_strong_password_here
DB_PASSWORD=another_strong_password_here
API_RATE_LIMIT=100/hour
ENABLE_SSL=true
LOG_LEVEL=warning

## 📊 Monitoring & Maintenance

### Health Checks

All services include health checks:

- **MySQL**: Every 10 seconds
    
- **API**: Every 30 seconds
    
- **Auto-recovery**: Enabled for all services
    

### Performance Monitoring

# Real-time monitoring
./monitor-services.sh

# Resource usage
docker stats --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}\t{{.BlockIO}}"

# Database performance
docker-compose exec mysql mysql -uapp_user -puserpass123 -e "SHOW STATUS LIKE 'Threads_connected';"

### Backup Strategy

# Daily backup script
docker-compose exec mysql mysqldump -uapp_user -puserpass123 microservices_db | gzip > backup-$(date +%Y%m%d).sql.gz

# Keep 7 days of backups
find . -name "backup-*.sql.gz" -mtime +7 -delete

## 🧪 Development

### Adding New Features

1. **New API endpoint**: Add PHP file to `api/src/`
    
2. **Database changes**: Add SQL to `database/init/`
    
3. **Frontend updates**: Modify `frontend/public/index.html`
    
4. **Configuration changes**: Update `docker-compose.yml`
    

### Testing

# Run all tests
./system-test.sh

# Test API endpoints
curl http://localhost:9000/api/health.php
curl http://localhost:9000/api/users.php
curl -X POST http://localhost:9000/api/products.php -H "Content-Type: application/json" -d '{"name":"Test","price":99.99}'

# Load testing (install Apache Bench first)
ab -n 1000 -c 10 http://localhost:9000/api/health.php

### Linting & Code Quality

# Check PHP syntax
docker-compose exec api find /var/www/html -name "*.php" -exec php -l {} \;

# Validate YAML files
python3 -c "import yaml; yaml.safe_load(open('docker-compose.yml'))"

## 🤝 Contributing

1. Fork the repository
    
2. Create a feature branch: `git checkout -b feature/new-feature`
    
3. Commit changes: `git commit -am 'Add new feature'`
    
4. Push to branch: `git push origin feature/new-feature`
    
5. Submit a Pull Request
    

### Development Guidelines

- Follow PSR-12 coding standards for PHP
    
- Add tests for new features
    
- Update documentation
    
- Use descriptive commit messages
    
- Ensure backward compatibility

## 📄 License

MIT License - see [LICENSE](https://license/) file for details.

## 🙏 Acknowledgments

- [Docker](https://www.docker.com/) for containerization
    
- [PHP](https://www.php.net/) for the API backend
    
- [MySQL](https://www.mysql.com/) for database
    
- [Nginx](https://nginx.org/) for web serving and load balancing
    

## 📞 Support

For issues and questions:
- Check the Troubleshooting section
    
- Review Docker logs: `docker-compose logs`
    
- Open a GitHub issue
    
- Check existing issues for solutions

**Made with ❤️ using Docker & PHP**

## 📈 Next Steps & Roadmap

### Planned Features

- Redis caching layer
    
- RabbitMQ message queue
    
- JWT authentication
    
- API versioning
    
- Swagger/OpenAPI documentation
    
- CI/CD pipeline
    
- Kubernetes deployment
    
- Prometheus + Grafana monitoring
    
- SSL/TLS encryption
    

### Quick Start Commands Reference

# Start:    ./start.sh
# Stop:     ./stop.sh
# Monitor:  ./monitor-services.sh
# Test:     ./system-test.sh
# Deploy:   ./deploy.sh
# Reset:    docker-compose down -v
# Logs:     docker-compose logs -f
# Scale:    docker-compose up -d --scale api=3

**⭐ If you find this project useful, please consider giving it a star on GitHub!**


