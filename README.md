# Axehub - Tool Management System

A complete full-stack application for managing tools and user access rights with single sign-on (SSO) authentication via Keycloak.

## Project Architecture

### Backend (.NET 10 Web API)
- **Framework**: ASP.NET Core 10
- **Database**: MySQL
- **Authentication**: OAuth2/OIDC with Keycloak
- **Features**:
  - Tool Card Management (CRUD)
  - User Management (CRUD)
  - Access Rights Control
  - JWT Bearer Token Authentication
  - Role-based Access Control (RBAC)

### Frontend (Angular)
- **Framework**: Angular 17
- **Package Manager**: npm
- **Features**:
  - Dashboard with tool cards display
  - Search functionality
  - Admin settings page for managing:
    - Tool cards
    - Users
    - Access rights
  - OIDC single sign-on
  - Responsive design

### Authentication (Keycloak)
- **Version**: Latest
- **Features**:
  - OpenID Connect (OIDC) provider
  - OAuth2 authorization
  - Single Sign-On (SSO)
  - User and role management
  - Realm configuration

### Database (MySQL)
- **Version**: 8.0
- **Database**: axehub_db

## Prerequisites

- Docker & Docker Compose
- Git
- .NET 8 SDK (for local development)
- Node.js 18+ (for local development)

## Quick Start with Docker Compose

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd axehub
   ```

2. **Build and start all services**
   ```bash
   docker-compose up --build
   ```

3. **Access the application**
   - Frontend: http://localhost:4200
   - Backend API: http://localhost:5000
   - Keycloak Admin: http://localhost:8080
   - API Documentation (Swagger): http://localhost:5000/swagger

4. **Default Credentials**
   - Keycloak Admin: admin / admin123
   - Admin User: admin / admin123

## Local Development Setup

### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   dotnet restore
   ```

3. **Update appsettings.json**
   ```json
   {
     "ConnectionStrings": {
       "DefaultConnection": "Server=localhost;Port=3306;Database=axehub_db;Uid=root;Pwd=root123;"
     },
     "Keycloak": {
       "Authority": "http://localhost:8080/realms/axehub",
       "ClientId": "axehub-api",
       "ClientSecret": "your-client-secret"
     }
   }
   ```

4. **Run migrations**
   ```bash
   dotnet ef database update
   ```

5. **Start the backend**
   ```bash
   dotnet run
   ```

### Frontend Setup

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the development server**
   ```bash
   npm start
   ```

4. **Access the application**
   http://localhost:4200

## Project Structure

```
axehub/
├── backend/
│   ├── Axehub.Api/
│   │   ├── Controllers/
│   │   ├── Services/
│   │   ├── Entities/
│   │   ├── DTOs/
│   │   ├── Data/
│   │   ├── Configurations/
│   │   ├── Middlewares/
│   │   ├── Program.cs
│   │   └── appsettings.json
│   ├── Dockerfile
│   └── Axehub.sln
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   │   ├── core/
│   │   │   ├── features/
│   │   │   ├── shared/
│   │   │   └── app.component.ts
│   │   ├── environments/
│   │   └── main.ts
│   ├── package.json
│   ├── angular.json
│   └── Dockerfile
├── keycloak/
│   └── realm-export.json
├── docker-compose.yml
└── README.md
```

## API Endpoints

### Authentication
- `GET /api/auth/profile` - Get current user profile
- `POST /api/auth/sync-user` - Sync user with Keycloak

### Tool Cards
- `GET /api/card` - Get all cards (search optional)
- `GET /api/card/{id}` - Get card by ID
- `GET /api/card/category/{category}` - Get cards by category
- `POST /api/card` - Create card (Admin only)
- `PUT /api/card/{id}` - Update card (Admin only)
- `DELETE /api/card/{id}` - Delete card (Admin only)

### Users
- `GET /api/user` - Get all users (Admin only, search optional)
- `GET /api/user/{id}` - Get user by ID (Admin only)
- `POST /api/user` - Create user (Admin only)
- `PUT /api/user/{id}` - Update user (Admin only)
- `DELETE /api/user/{id}` - Delete user (Admin only)

### Access Rights
- `GET /api/accessright` - Get all access rights (Admin only, search optional)
- `GET /api/accessright/{id}` - Get access right by ID (Admin only)
- `GET /api/accessright/user/{userId}` - Get rights by user (Admin only)
- `GET /api/accessright/card/{toolCardId}` - Get rights by card (Admin only)
- `GET /api/accessright/check/{userId}/{toolCardId}` - Check user access
- `POST /api/accessright` - Create access right (Admin only)
- `PUT /api/accessright/{id}` - Update access right (Admin only)
- `DELETE /api/accessright/{id}` - Delete access right (Admin only)

## Database Schema

### Users Table
- Id (GUID, PK)
- Username (string, unique)
- Email (string, unique)
- FirstName (string)
- LastName (string)
- KeycloakId (string, unique)
- RoleId (GUID, FK)
- CreatedAt (datetime)
- UpdatedAt (datetime)
- IsActive (bool)

### Roles Table
- Id (GUID, PK)
- Name (string, unique)
- Description (string)
- CreatedAt (datetime)
- UpdatedAt (datetime)

### ToolCards Table
- Id (GUID, PK)
- Name (string, unique)
- Description (string)
- Logo (string)
- Url (string)
- Category (string)
- Version (string)
- IsActive (bool)
- CreatedAt (datetime)
- UpdatedAt (datetime)

### AccessRights Table
- Id (GUID, PK)
- UserId (GUID, FK)
- ToolCardId (GUID, FK)
- PermissionLevel (string)
- IsGranted (bool)
- GrantedAt (datetime)
- UpdatedAt (datetime)
- Unique constraint on (UserId, ToolCardId)

## Features

### Dashboard
- Display all available tool cards
- Search and filter cards
- Click on a card to open tool in new tab (if user has access)
- Check access rights before opening tools

### Admin Settings
- **Manage Cards**: CRUD operations with search
- **Manage Users**: CRUD operations with search
- **Manage Access Rights**: CRUD operations with search

### Authentication
- OIDC single sign-on with Keycloak
- No need for re-login when accessing tools
- Role-based access control
- Session management

## Configuration

### Environment Variables

**Backend (appsettings.json)**
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=mysql;Port=3306;Database=axehub_db;Uid=axehub_user;Pwd=axehub_pass;"
  },
  "Keycloak": {
    "Authority": "http://keycloak:8080/realms/axehub",
    "ClientId": "axehub-api",
    "ClientSecret": "your-client-secret",
    "Audience": "axehub-api",
    "Realm": "axehub"
  },
  "Cors": {
    "AllowedOrigins": ["http://localhost:4200", "http://frontend:4200"],
    "AllowedMethods": ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    "AllowedHeaders": ["Content-Type", "Authorization"],
    "AllowCredentials": true
  }
}
```

**Frontend (environment.ts)**
```typescript
export const environment = {
  production: false,
  apiUrl: 'http://localhost:5000/api'
};
```

## Deployment

### Using Docker Compose

```bash
docker-compose -f docker-compose.yml up -d
```

### Manual Deployment

1. Build backend Docker image
2. Build frontend Docker image
3. Set up MySQL database
4. Configure Keycloak
5. Run containers with proper networking

## Troubleshooting

### Database Connection Issues
- Ensure MySQL is running and accessible
- Check connection string in appsettings.json
- Verify database and user existence

### Keycloak Authentication
- Check Keycloak is running on port 8080
- Verify realm configuration
- Check client credentials
- Review browser console for CORS errors

### Frontend Not Loading
- Check API URL in environment.ts
- Ensure backend is running
- Check browser console for errors
- Verify CORS configuration

## Contributing

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please create an issue in the repository.
