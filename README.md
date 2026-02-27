# 🚔 Operation Sentinel

> **A Centralised Police Deployment & Rotation Dashboard for Large-Scale Public Events**  
> Built for **Hack de Science – Ojass '26** | NIT Jamshedpur

---

## 📋 Project Overview

**Operation Sentinel** is a real-time police deployment orchestration platform designed for Police Control Rooms managing security during major public events (festivals, rallies, concerts). The system addresses the critical challenge of **dynamic personnel allocation** across urban zones with fluctuating crowd densities, ensuring optimal coverage while respecting officer fatigue, shift constraints, and hierarchical command structures.

Unlike static deployment plans, Operation Sentinel continuously monitors crowd density via live heatmaps, automatically redistributes personnel when thresholds are breached, and maintains a strategic standby pool for emergency response—all while enforcing strict operational rules like minimum rest periods and rank-based deployment hierarchies.

---

## ✨ Features Implemented

### 🎯 Stage 1: The Control Room

The operational nerve center for event planning and real-time monitoring.

-   **Zone Configuration UI**: Interactive panel to define deployment zones with two critical metrics:
    -   **Size (S)**: Geographic area coverage (km²)
    -   **Density (D)**: Expected crowd concentration score (0-100 scale)
-   **Live Heatmap Visualization**: Real-time color-coded map layer displaying crowd density fluctuations across all zones
-   **Graph-Driven Zone Representation**: Backend zone network modeled as a directed graph with adjacency-based transfer costs, enabling pathfinding for personnel redeployment

### 📅 Stage 2: The Static Roster

Pre-event personnel planning with intelligent scheduling.

-   **15% Global Standby Pool**: System automatically reserves 15% of total force strength as a floating reserve for emergencies
-   **30-Day 3-Shift Calendar**:
    -   Morning (06:00-14:00), Evening (14:00-22:00), Night (22:00-06:00)
    -   Auto-generated rosters with officer-to-shift assignments
-   **Minimum Rest Constraints**: Enforced 16-hour mandatory rest period between consecutive shifts to prevent fatigue-related incidents
-   **Interactive Roster Table UI**:
    -   Drag-and-drop shift reassignment
    -   Conflict detection (overlapping shifts, rest violations)
    -   Filterable by rank, zone, and shift type

### ⚡ Stage 3: Mid-Shift Chaos

Real-time crisis response engine for dynamic load balancing.

-   **Density Spike Detection**: Automated monitoring triggers alerts when zone density exceeds safe operational thresholds
-   **Troop Deficit Calculation**: Instant computation of additional personnel required using proportional allocation models
-   **Cascading Auto-Resolution Engine**:
    -   **Step A**: Deploy standby pool units to affected zone
    -   **Step B**: If standby depleted, reallocate personnel from adjacent low-density zones
    -   **Step C**: Issue escalation alert to command center if deficit persists after Steps A & B
-   **Transfer Optimization**: Graph-based shortest path algorithm minimizes personnel travel time between zones

### 🔐 Stage 4: Scale & Edge Cases

Enterprise-grade robustness and concurrency handling.

-   **Database Concurrency Control**:
    -   Optimistic locking for read-heavy operations (roster viewing)
    -   Row-level pessimistic locking for critical writes (shift assignments, deployments)
-   **Fatigue Tracking System**:
    -   Cumulative on-duty hour monitoring per officer
    -   Auto-flagging of personnel exceeding 60-hour weekly limits
    -   Deployment eligibility filters based on fatigue scores
-   **Mass Absence Auto-Patching**:
    -   Detects scenarios where ≥10% of assigned force is unavailable (illness, emergency leave)
    -   Automatic roster regeneration pulling from standby + off-duty personnel with adequate rest
    -   Maintains zone coverage above minimum safety thresholds

---

## 🧮 Mathematical Models

### Proportional Distribution Score

Determines initial troop allocation to zones based on weighted combination of size and density:

$$Z_{score} = \left(\frac{w_s \cdot S + w_d \cdot D}{w_s + w_d}\right)$$

Where:

-   $Z_{score}$: Normalized zone priority score (0-100)
-   $S$: Zone size metric
-   $D$: Crowd density metric
-   $w_s, w_d$: Configurable weights (default: $w_d = 2.0$, $w_s = 1.0$ to prioritize density)

**Troop Allocation**:  
$$T_{zone} = \left\lfloor \frac{Z_{score}}{\sum Z_{all\ zones}} \times T_{available} \right\rfloor$$

### Deficit Calculation

Computes additional personnel needed when density thresholds breach:

$$\Delta T = T_{new\ required} - T_{current\ deployed}$$

Where:

-   $T_{new\ required} = \lceil \alpha \cdot D_{current} \rceil$ (α = personnel-to-density ratio constant)
-   $\Delta T > 0$: Triggers Step A/B/C resolution cascade

---

## 🎖️ Hierarchy Rules

Strict rank-based deployment constraints enforced throughout the system:

-   **Command Level** (1 per event):
    -   Director General of Police (DGP) / Additional DGP (ADGP)
-   **Zonal Command** (1 per major zone):
    -   Deputy Inspector General (DIG) / Superintendent of Police (SP)
-   **Sector Supervision** (1 per 50 personnel):
    -   Deputy Superintendent of Police (DSP) / Assistant SP
-   **Ground Deployment**:
    -   Inspectors, Sub-Inspectors, Head Constables, Constables

**System Enforcement**:

-   DSP-level personnel cannot be deployed as standby (reserved for command roles)
-   Minimum 1 Inspector per 10 Constables ratio maintained in all zones
-   Auto-validation prevents rank violations during manual roster edits

---

## 🛠️ Tech Stack

| Layer                 | Technology                                     |
| --------------------- | ---------------------------------------------- |
| **Frontend**          | React.js (v18.2) + TailwindCSS                 |
| **Backend**           | Node.js (v20) + Express.js                     |
| **Database**          | PostgreSQL 15 with PostGIS extensions          |
| **Scheduling Engine** | C++ (compiled as Node native addon)            |
| **Real-Time**         | WebSocket (Socket.io) for live heatmap updates |
| **Mapping**           | Leaflet.js + OpenStreetMap tiles               |

---

## 🚀 Local Installation & Setup

### Prerequisites

-   Node.js ≥ 20.0
-   PostgreSQL ≥ 15
-   g++ compiler (for C++ modules)
-   Git

### Installation Steps

```bash
# Clone the repository
git clone https://github.com/yourusername/operation-sentinel.git
cd operation-sentinel

# Install dependencies and configure environment
./setup.sh

# Initialize database and start development servers
./web.sh
```

**Required by Hackathon Rules**: The project must be executed using the `./setup.sh` (initial setup) and `./web.sh` (launch servers) scripts located at the project root directory.

### Manual Setup (Alternative)

If automated scripts fail:

```bash
# Backend setup
cd backend
npm install
cp .env.example .env
# Edit .env with your PostgreSQL credentials
npm run db:migrate
npm run dev

# Frontend setup (new terminal)
cd frontend
npm install
npm run dev
```

Access the dashboard at `http://localhost:3000`

---

## 🎉 Easter Eggs

Hidden features included as tribute to **Ojass '26**:

### 1. **Festive Heatmap Mode** 🎨

-   **Trigger**: Type `OJASS26` in the global search bar (top-right corner)
-   **Effect**: Heatmap gradient colors switch from default red-yellow to Ojass fest theme colors (orange-purple-pink)
-   **Duration**: Persists until page reload

### 2. **Zone Limit Warning** ⚠️

-   **Trigger**: Attempt to assign more than 5 DSP-level officers to a single zone
-   **Effect**: Modal warning appears with message: _"Zone command saturation detected. The Ojass core team would recommend redistributing leadership across sectors for optimal coordination."_
-   **Technical**: Enforces best practices while adding a playful hackathon reference

---

## 🐛 Known Issues

-   **Heatmap Lag**: Real-time updates may experience 2-3 second delay with >50 concurrent zones due to WebSocket throttling
-   **Mobile Responsiveness**: Roster table not fully optimized for screens <768px width
-   **Historical Data**: Analytics dashboard for past events partially implemented (planned for v2.0)
-   **Edge Case**: Standby pool depletion in extreme scenarios (>80% force engaged) requires manual command override—auto-escalation notifications pending integration

---

## 📄 License

MIT License - Built for Hack de Science, Ojass '26

---

**Developed with ☕ and precision by [Your Team Name] for NIT Jamshedpur's Hack de Science**
