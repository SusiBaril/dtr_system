# DTR System (Daily Time Record + Task Journal)

A Ruby on Rails-based attendance and task tracking system that automatically generates daily task records when a user times out. Designed for interns to log attendance and reflect daily work through editable task journals.

## Features

### Attendance Tracking (DTR)
- Time In / Time Out functionality
- Automatic computation of rendered hours
- Daily attendance records per user

### Auto Task Generation
- Automatically creates a task entry when a user times out
- Each task is linked to its corresponding attendance record
- Ensures every work session has a journal entry

### Task Management
- Users can view, edit, and update daily task journals
- Task is tied to attendance date
- Simple CRUD interface for managing daily output

### Admin Dashboard
- Overview of total interns, currently active, and offline interns
- Today's attendance table with real-time Active/Offline status
- Recent time logs showing latest clock-ins
- Top rendered hours leaderboard across all interns

### Intern Management (Admin)
- View all interns with their current status (Active/Offline)
- Displays each intern's school and remaining required hours
- Remaining hours calculated from personal target hour minus total rendered hours

### Role-Based Access Control
- Two roles: `intern` (default) and `admin`
- Admin-only routes and controllers protected via `Admin::BaseController`
- Interns are redirected away from admin pages

## Tech Stack
- Ruby on Rails 8
- PostgreSQL
- TailwindCSS
- ERB Views
- Devise (authentication)
- Kaminari (pagination)
- FriendlyId (human-readable URLs)
- Minitest (default Rails testing)

## Workflow

1. **User clicks Time In**
   - Attendance record is created for today scoped to the current user

2. **User works throughout the day**

3. **User clicks Time Out**
   - Attendance is updated with `time_out`
   - Rendered hours are calculated
   - A Task is automatically created and linked to that attendance

4. **User edits the Task**
   - Adds daily journal / notes / work summary

5. **Admin monitors activity**
   - Views real-time attendance status of all interns
   - Tracks remaining hours per intern
   - Reviews recent time logs and top performers
