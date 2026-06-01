# API Dashboard

A **production-ready Admin Dashboard** with REST API, multi-organization support, and external integrations. Built with Rails 8, featuring JWT authentication, role-based access control, and comprehensive API documentation.

## 🚀 Features

### Core Features
- **Multi-Organization Management** — Support for multiple organizations and teams
- **User Authentication** — Devise + JWT tokens for stateless API authentication
- **Role-Based Access Control (RBAC)** — Granular permissions with Pundit policies
- **REST API** — Fully documented API endpoints for all resources
- **Admin Dashboard** — Manage users, organizations, integrations, and audit logs

### Advanced Features
- **External Integrations** — GitHub, Stripe, Slack, Google Analytics, Zendesk
- **Data Sources** — Connect to APIs, databases, webhooks, or CSV files
- **Custom Dashboards** — Create personalized dashboards with widgets
- **Reports Generation** — Generate comprehensive reports with custom configurations
- **Audit Logging** — Track all user actions and system events
- **Background Jobs** — Sidekiq integration for async operations
- **API Key Management** — Secure API keys with token rotation

## 🏗 Architecture

### Database Schema
```
Users
  ├── Organizations (one-to-many)
  │   ├── Teams (one-to-many)
  │   │   └── TeamMemberships (join table)
  │   ├── Integrations (one-to-many)
  │   │   └── DataSources (one-to-many)
  │   ├── Dashboards (one-to-many)
  │   │   └── Widgets (one-to-many)
  │   ├── Reports (one-to-many)
  │   └── AuditLogs (one-to-many)
  ├── ApiKeys (one-to-many)
  └── AuditLogs (one-to-many)
```

## 📋 Tech Stack

- **Ruby** 3.3.x
- **Rails** 8.1.3
- **Database** SQLite3 (dev), PostgreSQL (prod)
- **Authentication** Devise + JWT
- **Authorization** Pundit
- **Background Jobs** Sidekiq + Solid Queue
- **External APIs** HTTParty
- **Testing** RSpec + FactoryBot + Faker
- **API Docs** Swagger/Rswag
- **Caching** Redis + Solid Cache
- **Search** Ransack + Pagy

## 🛠 Installation

### Prerequisites
- Ruby 3.3.0+
- Node.js 18.0.0+
- SQLite3

### Local Development

1. **Clone and setup**:
   ```bash
   cd api_dashboard
   bundle install
   rails db:create
   rails db:migrate
   ./bin/dev
   ```

2. **Access**:
   - API: `http://localhost:3000/api/v1`
   - Admin: `http://localhost:3000/admin`

## 🔑 Authentication

### JWT Authentication

```bash
# Register
curl -X POST http://localhost:3000/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "email": "user@example.com",
      "password": "password123",
      "first_name": "John",
      "last_name": "Doe"
    }
  }'

# Login
curl -X POST http://localhost:3000/api/v1/users/authenticate \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'

# Use token
curl -X GET http://localhost:3000/api/v1/organizations \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## 📚 API Endpoints

- `POST /users` — Register
- `POST /users/authenticate` — Login
- `POST /users/refresh_token` — Refresh JWT
- `GET /organizations` — List orgs
- `POST /organizations` — Create org
- `GET /organizations/:slug/teams` — List teams
- `POST /organizations/:slug/integrations` — Add integration
- `POST /organizations/:slug/dashboards` — Create dashboard
- `POST /organizations/:slug/reports` — Generate report

## 🧪 Testing

```bash
bundle exec rspec                    # Run all tests
bundle exec rspec spec/models/       # Run model tests
bundle exec rspec --format documentation
```

## 🔐 Authorization

Role-based access using Pundit policies:
- **Admin** — Full system access
- **Organization Owner** — Org management
- **Team Admin** — Team management
- **Member** — Basic access

## 🔌 Integrations

```ruby
integration = Integration.create(
  organization: org,
  provider: :github,
  api_key: "ghp_xxxxxxxxxxxx"
)
integration.test_connection
```

## 📊 Admin Panel

Access at `/admin` with admin credentials.

## 🚀 Deployment

```bash
docker build -t api_dashboard .
docker run -p 3000:3000 api_dashboard

# Or Heroku
heroku create your-app-name
git push heroku main
heroku run rails db:migrate
```

## 📝 Changelog

### Version 1.0.0
- Multi-organization support
- JWT authentication
- REST API with proper versioning
- Admin dashboard
- External integrations (GitHub, Stripe, Slack)
- Audit logging
- Comprehensive test suite
- RSpec + FactoryBot
- Pundit authorization
- Background jobs with Sidekiq
