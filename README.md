# 🏠 SmartHome IoT System
### Java Web Application — College Micro Project

---

## 📁 Project Folder Structure

```
SmartHome/
│
├── pom.xml                                          ← Maven dependencies
├── database/
│   └── smarthome_db.sql                             ← MySQL schema + seed data
│
└── src/main/
    ├── java/com/smarthome/
    │   ├── model/
    │   │   ├── Controllable.java                    ← Interface (turnOn, turnOff)
    │   │   ├── BaseDevice.java                      ← Abstract class (parent)
    │   │   ├── Device.java                          ← Concrete class (extends BaseDevice)
    │   │   └── Room.java                            ← POJO for rooms
    │   │
    │   ├── dao/
    │   │   ├── DeviceDAO.java                       ← JDBC CRUD for devices
    │   │   └── RoomDAO.java                         ← JDBC read for rooms
    │   │
    │   ├── servlet/
    │   │   ├── DashboardServlet.java                ← /dashboard
    │   │   ├── DeviceServlet.java                   ← /devices (list, add, toggle, delete)
    │   │   └── StatusServlet.java                   ← /status
    │   │
    │   └── util/
    │       ├── DBConnection.java                    ← JDBC connection helper
    │       └── DeviceMonitorThread.java             ← Multithreading demo
    │
    └── webapp/
        ├── index.jsp                                ← Redirects to /dashboard
        ├── css/
        │   └── style.css                            ← Full stylesheet
        ├── js/
        │   └── app.js                               ← Toggle, delete, alerts
        └── WEB-INF/
            ├── web.xml                              ← Deployment descriptor
            └── jsp/
                ├── header.jsp                       ← Shared sidebar + topbar
                ├── footer.jsp                       ← Shared footer + scripts
                ├── dashboard.jsp                    ← Dashboard page
                ├── devices.jsp                      ← Devices list + table
                ├── addDevice.jsp                    ← Add device form
                ├── status.jsp                       ← Status monitoring
                └── error.jsp                        ← 404 / 500 error page
```

---

## ⚙️ Setup Instructions

### 1. Prerequisites
| Tool            | Version     |
|-----------------|-------------|
| Java JDK        | 1.8+        |
| Apache Tomcat   | 9.x         |
| XAMPP (MySQL)   | 8.x         |
| IntelliJ IDEA   | Any edition |
| Maven           | 3.6+        |

---

### 2. Database Setup
1. Open **XAMPP** → Start **Apache** and **MySQL**
2. Open **phpMyAdmin** → `http://localhost/phpmyadmin`
3. Click **Import** → Choose `database/smarthome_db.sql`
4. Click **Go** → Database `smarthome_db` is created with tables and sample data

---

### 3. Project Setup in IntelliJ IDEA
1. Open IntelliJ IDEA → **File → Open** → Select `SmartHome/` folder
2. IntelliJ detects `pom.xml` → Click **"Load Maven Project"**
3. Wait for dependencies to download (servlet-api, jstl, mysql-connector)

---

### 4. Configure Database Password
Open `src/main/java/com/smarthome/util/DBConnection.java`:
```java
private static final String PASSWORD = "";  // ← Set your MySQL root password here
```
If XAMPP default, leave it as empty string `""`.

---

### 5. Configure Tomcat in IntelliJ
1. Go to **Run → Edit Configurations**
2. Click **+** → **Tomcat Server → Local**
3. Set **Application server** → Browse to your Tomcat folder
4. Click **Deployment** tab → **+** → **Artifact** → Select `SmartHome:war exploded`
5. Set **Application context** to `/SmartHome`
6. Click **OK**

---

### 6. Run the Application
1. Click the **Run** (▶) button in IntelliJ
2. Browser opens automatically at:
   ```
   http://localhost:8080/SmartHome/
   ```
3. You'll be redirected to the **Dashboard**

---

## 🌐 Application URLs

| Page         | URL                                      |
|--------------|------------------------------------------|
| Dashboard    | `/SmartHome/dashboard`                   |
| Devices List | `/SmartHome/devices`                     |
| Add Device   | `/SmartHome/devices?action=add`          |
| Delete       | `/SmartHome/devices?action=delete&id=X`  |
| Toggle ON/OFF| `/SmartHome/devices?action=toggle&id=X`  |
| Status       | `/SmartHome/status`                      |

---

## 🗄️ Database Tables

### `devices`
| Column       | Type         | Description              |
|--------------|--------------|--------------------------|
| id           | INT PK AI    | Auto-increment ID        |
| device_name  | VARCHAR(100) | Name of the device       |
| device_type  | VARCHAR(50)  | Light / Fan / AC / TV    |
| room_id      | INT FK       | References rooms table   |
| status       | VARCHAR(10)  | 'ON' or 'OFF'            |
| icon         | VARCHAR(50)  | Icon identifier          |
| added_at     | TIMESTAMP    | When device was added    |

### `rooms`
| Column    | Type        | Description         |
|-----------|-------------|---------------------|
| id        | INT PK AI   | Auto-increment ID   |
| room_name | VARCHAR(100)| Living Room, etc.   |
| room_type | VARCHAR(50) | Common / Private    |

### `device_logs`
| Column      | Type        | Description              |
|-------------|-------------|--------------------------|
| id          | INT PK AI   | Auto-increment ID        |
| device_id   | INT FK      | References devices table |
| action      | VARCHAR(20) | TURNED_ON / TURNED_OFF   |
| action_time | TIMESTAMP   | When action happened     |

---

## ☕ Java Concepts Used

| Concept             | Where Used                                          |
|---------------------|-----------------------------------------------------|
| Classes & Objects   | Device, Room, DeviceDAO — all use OOP classes       |
| Inheritance         | Device `extends` BaseDevice                         |
| Interface           | Controllable — implemented by Device                |
| Method Overloading  | `displayInfo()` and `displayInfo(boolean)` in BaseDevice |
| Method Overriding   | `getDescription()`, `getStatus()` in Device        |
| Abstract Class      | BaseDevice is abstract with abstract method         |
| JDBC                | DeviceDAO, RoomDAO, DBConnection                    |
| Servlets            | DashboardServlet, DeviceServlet, StatusServlet      |
| JSP                 | All UI pages in WEB-INF/jsp/                        |
| JSTL                | c:forEach, c:if, c:choose in JSP pages             |
| Multithreading      | DeviceMonitorThread implements Runnable             |
| DAO Pattern         | Separate DAO classes for data access                |
| Exception Handling  | try-catch-finally in all DAO methods                |

---

## 🎨 UI Features
- ✅ Clean light theme (white, blue, mint green)
- ✅ Sidebar navigation with active state highlighting
- ✅ Toggle switches for ON/OFF device control
- ✅ Stat cards on Dashboard
- ✅ Responsive device card grid
- ✅ Device table with delete confirmation
- ✅ Add Device form with live preview
- ✅ Auto-dismiss alert messages
- ✅ Status monitoring page with refresh

---

## 🔧 Troubleshooting

| Problem                    | Fix                                               |
|----------------------------|---------------------------------------------------|
| DB connection failed       | Check MySQL is running in XAMPP, check password   |
| ClassNotFoundException     | Add mysql-connector JAR to classpath              |
| 404 on all pages           | Check Application context is `/SmartHome`         |
| JSTL tags not working      | Ensure jstl dependency is in pom.xml              |
| Tomcat not found           | Set JAVA_HOME environment variable                |
