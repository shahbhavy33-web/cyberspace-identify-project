# 🛡️ Cyberspace Identity Management System

A comprehensive full-stack application designed to demonstrate digital identity exposure and cybersecurity risks across multiple platforms. This project simulates how personal data fragments across social media platforms and implements industry-standard security practices.

## 🎯 Overview

This system educates users about:
- Digital identity fragmentation across platforms
- Data exposure risks and breach detection
- Password security and strength analysis
- Multi-platform account linking awareness

**All data is simulated and dummy-generated** for demonstration purposes.

## ✨ Key Features

### 🔐 Authentication System
- Secure signup/login with JWT + bcryptjs
- Password hashing with salt rounds 10
- Forgot password simulation
- Protected routes and API endpoints

### 👤 User Profile Management
- Complete profile with name, username, email, phone
- Profile picture upload (base64)
- Edit profile with validation
- Change password functionality

### 🔗 Account Mapping Across Platforms
- Link accounts to 5 platforms: Instagram, Snapchat, Facebook, Twitter, LinkedIn
- Display linked email and phone for each platform
- Show platform-wise account details
- Add/edit/delete account mappings

### 📊 Risk Scoring Engine
- Calculates risk score (0-100) based on:
  - Password strength
  - Email/phone reuse across platforms
  - Number of connected accounts
  - Suspicious login patterns
- Risk levels: Low (0-30), Medium (31-60), High (61-100)

### ⚠️ Cybersecurity Features
- Password strength meter (real-time)
- Weak/reused password detection
- Email duplication alerts
- Phone duplication alerts
- **Simulated data breach warnings** (fake data only)
- Multi-device login tracking
- Activity timeline with all account actions

### 📈 Data Visualization
- Platform usage distribution (pie chart)
- Risk score trend over time (line chart)
- Account risk distribution (bar chart)
- Data exposure score gauge
- Dark/light mode support

### 🎭 Advanced Features
- Fake data generator for seeding
- Multi-device login history
- Activity logs with timestamps
- Simulated dark web breach detection
- Device fingerprinting (browser, OS, IP simulation)

## 🛠️ Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Frontend** | React + Vite | Fast, modern UI with HMR |
| **UI Framework** | Material-UI | Professional component library |
| **Backend** | Node.js + Express | RESTful API server |
| **ORM** | Sequelize | Type-safe database queries |
| **Database** | MySQL | Relational data storage |
| **Authentication** | JWT + bcryptjs | Secure token-based auth |
| **Visualization** | Chart.js + Recharts | Interactive charts and graphs |
| **Validation** | Joi | Input validation |

## 📁 Project Structure

```
cyberspace-identity-system/
├── client/                   # React + Vite frontend
│   ├── src/
│   │   ├── components/       # Reusable UI components
│   │   ├── pages/           # Main application pages
│   │   ├── context/         # Global state management
│   │   ├── services/        # API communication layer
│   │   ├── hooks/           # Custom React hooks
│   │   ├── utils/           # Helper functions
│   │   └── App.jsx
│   └── package.json
│
├── server/                   # Node.js + Express backend
│   ├── src/
│   │   ├── config/          # Database & JWT config
│   │   ├── controllers/     # Route handlers
│   │   ├── models/          # Sequelize models
│   │   ├── routes/          # API routes
│   │   ├── middleware/      # Custom middleware
│   │   ├── services/        # Business logic
│   │   ├── utils/           # Helper functions
│   │   ├── app.js
│   │   └── server.js
│   └── package.json
│
├── database/
│   ├── migrations/          # Database schema migrations
│   └── seeds/              # Fake data generation
│
├── docs/                    # Documentation & diagrams
│   ├── ER-Diagram.md       # Database relationships
│   ├── System-Architecture.md
│   ├── API-Documentation.md
│   ├── Database-Schema.md
│   ├── SETUP.md            # Installation guide
│   └── VIVA-NOTES.md       # Presentation talking points
│
├── scripts/                 # Utility scripts
├── .env.example            # Environment variables template
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ and npm
- MySQL 8.0+
- Git

### Backend Setup

```bash
# 1. Navigate to server directory
cd server

# 2. Install dependencies
npm install

# 3. Create .env file (copy from .env.example)
cp ../.env.example .env
# Edit .env with your MySQL credentials

# 4. Run database migrations
npm run migrate

# 5. Seed fake data (optional)
npm run seed

# 6. Start backend server
npm run dev
# Server runs on http://localhost:5000
```

### Frontend Setup

```bash
# 1. Navigate to client directory
cd client

# 2. Install dependencies
npm install

# 3. Start development server
npm run dev
# Frontend runs on http://localhost:5173
```

### Access Application
Open browser and navigate to: **http://localhost:5173**

## 🔑 Default Test Credentials

After seeding, use these to test:

```
Email: demo@example.com
Password: Demo@123456
```

## 📚 Database Schema Overview

### Users Table
- Stores user authentication and profile data
- Includes email, phone, password hash
- Tracks created and last login timestamps

### Accounts Table
- Maps user accounts to platforms (Instagram, Snapchat, Facebook, Twitter, LinkedIn)
- Stores platform username and linked email/phone
- One user can have multiple accounts

### SecurityLogs Table
- Tracks all security-related actions
- Logs login attempts, password changes, account modifications
- Stores IP address and device information
- Enables activity timeline feature

### BreachSimulation Table
- Contains simulated breach data (fake only)
- Maps user emails to fake breach incidents
- Shows breach date and severity level

### DeviceLogins Table
- Tracks multi-device login history
- Stores browser type, OS, IP address
- Enables device fingerprinting visualization

## 🔐 Security Architecture

### Authentication Flow
1. User signs up → Password hashed with bcryptjs (10 salt rounds)
2. Login → Email verified, password compared with hash
3. JWT token generated and sent to client
4. Client stores JWT in localStorage
5. All API requests include JWT in Authorization header
6. Middleware verifies JWT before processing request

### Risk Scoring Algorithm
```
Base Risk = 0

// Password strength (negative = reduces risk)
If weak password: +30
If medium: +20
If strong: +10
If very strong: 0

// Platform overlap (positive = increases risk)
For each duplicate email on platform: +20
For each duplicate phone on platform: +20

// Account count (positive = increases risk)
If 5+ accounts: +10
If 7+ accounts: +20

// Login patterns (positive = increases risk)
If suspicious attempts: +15

Total Risk = min(100, Base Risk)
Risk Level: Low (0-30) | Medium (31-60) | High (61-100)
```

## 📖 API Endpoints

### Authentication
- `POST /api/auth/signup` — Register new user
- `POST /api/auth/login` — Login with credentials
- `POST /api/auth/forgot-password` — Request password reset

### User Management
- `GET /api/user/profile` — Get user profile (protected)
- `PUT /api/user/profile` — Update profile (protected)
- `GET /api/user/risk-score` — Get user's risk score (protected)
- `GET /api/user/devices` — Get login device history (protected)

### Account Linking
- `POST /api/accounts` — Add new platform account (protected)
- `GET /api/accounts` — Get all linked accounts (protected)
- `PUT /api/accounts/:id` — Update account (protected)
- `DELETE /api/accounts/:id` — Remove account (protected)

### Security & Monitoring
- `GET /api/security/risk-analysis` — Get comprehensive risk analysis (protected)
- `GET /api/security/logs` — Get activity logs (protected)
- `GET /api/security/breaches` — Get simulated breach alerts (protected)

## 🧪 Testing

### Test Scenarios
1. **Authentication Flow**
   - Signup → Verify user created in DB
   - Login → Verify JWT token returned
   - Protected route → Verify auth required

2. **Risk Calculation**
   - Add weak password → Risk increases
   - Link email on 2 platforms → Risk increases
   - Add 7+ accounts → Risk increases

3. **Data Visualization**
   - Dashboard loads charts properly
   - Charts update when accounts added/removed
   - Responsive design on mobile (375px), tablet (768px), desktop

## 📊 Presentation Points (Viva)

**Architecture & Design**
- "We implemented MVC pattern for clean separation of concerns"
- "RESTful API design with stateless JWT authentication"
- "Sequelize ORM provides type safety and migrations"

**Security**
- "Password hashing with bcryptjs (10 salt rounds) follows industry standards"
- "JWT tokens ensure stateless, scalable authentication"
- "Risk scoring system based on real-world cybersecurity principles"

**Data Awareness**
- "This project demonstrates how personal data fragments across platforms"
- "Risk scoring makes users aware of exposure risks"
- "Simulated breach data shows importance of password reuse awareness"

**Scalability**
- "Modular folder structure supports adding new platforms easily"
- "Database schema designed for normalization and performance"
- "Frontend components are reusable and maintainable"

## 🎓 Learning Outcomes

By completing this project, you'll understand:
- ✅ Full-stack development workflow
- ✅ Database design and relationships (1-N, N-M)
- ✅ RESTful API design principles
- ✅ Authentication and authorization mechanisms
- ✅ Password hashing and bcryptjs
- ✅ JWT token management
- ✅ React state management with Context API
- ✅ Data visualization with charts
- ✅ Cybersecurity best practices
- ✅ Professional code organization

## 📝 Additional Documentation

See the `/docs` folder for:
- **ER-Diagram.md** — Visual database relationships
- **System-Architecture.md** — Component interaction diagram
- **API-Documentation.md** — Detailed endpoint specifications
- **Database-Schema.md** — Column definitions and constraints
- **SETUP.md** — Troubleshooting guide
- **VIVA-NOTES.md** — Practice interview Q&A

## 🐛 Troubleshooting

**MySQL Connection Error**
- Verify MySQL is running: `mysqld status`
- Check credentials in .env file
- Ensure database exists or run migrations

**Port Already in Use**
- Backend: Change `SERVER_PORT` in .env
- Frontend: Change Vite port in `vite.config.js`

**JWT Token Invalid**
- Clear localStorage and login again
- Check JWT_SECRET matches between frontend and backend

**CORS Error**
- Verify `CORS_ORIGIN` in backend .env matches frontend URL
- Check requests use correct headers

## 📄 License

This is a student project for educational purposes.

## 🙏 Acknowledgments

This project demonstrates:
- Industry-standard security practices (simulated data only)
- Modern full-stack development patterns
- Cybersecurity awareness through interactive visualization
- Data privacy concerns in the digital age

---

**Good luck with your project! 🚀**

For questions, refer to docs/ folder or see VIVA-NOTES.md for practice answers.
