# 📘 School Management System – Database Schema (MySQL)

This project contains a fully designed and implemented **School Management System Database** using **MySQL**.  
It demonstrates proper relational modeling, normalization, and use of constraints.

---

## 📌 **Overview**

The School Management System is designed to handle:

- Student records  
- Teachers and class management  
- Enrollment system  
- Subjects and class–subject assignment  
- Exams and scores  
- Parent information  
- Attendance tracking  

The goal is to provide a strong, normalized, relational database structure.

---

## 🛠️ **Database Features**

### ✅ **Core Concepts Implemented**
- Well-structured relational tables  
- Primary Keys, Foreign Keys  
- Unique, Not Null, and other constraints  
- One-to-One relationships  
- One-to-Many relationships  
- Many-to-Many relationships  
- Use of composite keys  
- ENUM types for controlled values  

---

## 🏗️ **Database Schema Summary**

### **1. Students Table**
Stores student personal information and admission details.

### **2. Teachers Table**
Contains teachers and their specialization.

### **3. Classes Table**
Each class is optionally assigned to one teacher.

### **4. Enrollments Table**
Manages student ↔ class many-to-many relationships.

### **5. Subjects Table**
Contains subject names and descriptions.

### **6. ClassSubjects Table**
Manages class ↔ subject many-to-many relationships.

### **7. Exams Table**
Defines exams for specific subjects.

### **8. Scores Table**
Stores student results for exams.

### **9. Parents Table**
One-to-one relationship with Students.

### **10. Attendance Table**
Tracks student attendance per class and date.

---

## 🔗 **Relationship Types**

### **📍 One-to-One**
- **Students ↔ Parents**  
  Each student has one parent record.

### **📍 One-to-Many**
- **Teachers → Classes**  
  One teacher teaches many classes.

### **📍 Many-to-Many**
- **Students ↔ Classes** (via *Enrollments*)  
- **Classes ↔ Subjects** (via *ClassSubjects*)

---

## 🗄️ **SQL Implementation**

The full SQL file includes:

- `CREATE DATABASE`
- All `CREATE TABLE` statements  
- All primary/foreign key constraints  
- Composite keys  
- Unique and Not Null constraints  

View the full SQL in the file:  
**school_management_system.sql**

---

## 📦 **How to Use**

1. Open your MySQL client (phpMyAdmin, Workbench, CLI).  
2. Run the SQL file:

```sql
SOURCE school_management_system.sql;
```

3. The database **schoolMS** will be created automatically.

---

## 📚 **Optional Add-ons**
If needed, I can also generate:

- ✔ Sample data (`INSERT INTO`)  
- ✔ ERD diagram  
- ✔ Stored procedures (attendance, grading, etc.)  
- ✔ Triggers (auto-updating statistics)  
- ✔ Views (student performance, teacher timetable)  

Just let me know!
