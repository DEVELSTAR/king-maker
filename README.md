# 👑 KING MAKER - Goal & Daily Progress Tracker

A minimalist, mobile-first application for tracking goals and daily progress with a stunning Yellow/Black/White design.

## 🚀 Features Implemented

### ✅ Authentication System

- **Devise** authentication with custom registration
- User sign up with name, email, and password
- Beautiful, minimalist login/signup pages with KING MAKER branding
- Custom styling with yellow/black/white theme

### ✅ Database Models

All core models are set up with proper relationships:

- **User** - Has many goals, notes, badges, and streaks
- **Goal** - Belongs to user, has many tasks, not-to-dos, daily statuses, notes, badges, and streaks
- **Task** - Belongs to goal, has many sub-tasks and daily statuses
- **SubTask** - Belongs to task
- **NotToDo** - Belongs to goal (habits to avoid)
- **DailyStatus** - Tracks task completion (completed/partial/missed)
- **Note** - Daily reflections for each goal
- **Badge** - Achievement rewards
- **Streak** - Tracks current and longest streaks

### ✅ Core Controllers

- **PagesController** - Landing page with stunning hero section
- **DashboardController** - Today's tasks and progress tracking
- **GoalsController** - Full CRUD for goal management
- **Users::RegistrationsController** - Custom Devise registration

### ✅ Design System

Beautiful, minimalist design with:

- Custom Yellow (#FFD700), Black (#0A0A0A), and White (#FFFFFF) theme
- Smooth animations and transitions
- Responsive, mobile-first layout
- Custom buttons, cards, and input fields
- Hover effects and micro-animations
- Custom scrollbar styling

### ✅ Landing Page Features

- Hero section with gradient crown icon
- "Transform Your Goals Into Victories" tagline
- Three feature cards (Set Goals, Track Progress, Stay Motivated)
- Call-to-action buttons
- Professional footer

## 🛠️ Tech Stack

- **Ruby on Rails 8.1.2**
- **Ruby 3.4.5**
- **PostgreSQL** (database)
- **Tailwind CSS v4.1.18** (styling)
- **Hotwire** (Turbo + Stimulus for interactivity)
- **Devise** (authentication)
- **Redis + Sidekiq** (ready for background jobs)

## 📦 Installation & Setup

The application is already set up! Here's what was done:

```bash
# Database was created
rails db:create

# Migrations were run
rails db:migrate

# Server is running
bin/dev
```

## 🌐 Access the Application

The server is currently running at:
**http://localhost:3000**

### Available Pages:

1. **Home** - http://localhost:3000 (landing page)
2. **Sign Up** - http://localhost:3000/users/sign_up
3. **Sign In** - http://localhost:3000/users/sign_in
4. **Dashboard** - http://localhost:3000 (after login)

## 📱 Next Steps to Complete the Application

### 1. Create Goal Views

You'll need to create views for:

- `app/views/goals/index.html.erb` - List all goals
- `app/views/goals/show.html.erb` - View single goal with tasks
- `app/views/goals/new.html.erb` - Create new goal form
- `app/views/goals/edit.html.erb` - Edit goal form

### 2. Create Dashboard View

- `app/views/dashboard/index.html.erb` - Today's page showing active goal, tasks, not-to-dos
- `app/views/dashboard/progress.html.erb` - Progress tracking with calendar and stats

### 3. Add Task Management

Create controllers and views for:

- Tasks (nested under goals)
- SubTasks (nested under tasks)
- NotToDos (nested under goals)

### 4. Add Daily Status Tracking

- Controller to mark tasks as completed/partial/missed
- Update streak counter
- Create/update daily statuses

### 5. Add Notes Feature

- Simple form to add daily notes
- List view of past notes

### 6. Add Progress Visualization

- Calendar-style graph (green/yellow/red for completed/partial/missed)
- Streak display
- Completion percentage
- Badges system

### 7. Additional Features (Optional)

- Notifications using Sidekiq
- Avatar/profile customization
- Goal icons selection
- Export progress as PDF
- Mobile PWA support (already configured)

## 🎨 Design Guidelines

The design system is already set up in `app/assets/tailwind/application.css` with:

### Colors

- King Yellow: `#FFD700`
- King Black: `#0A0A0A`
- King White: `#FFFFFF`

### Pre-built Classes

- `.btn-primary` - Yellow button
- `.btn-secondary` - Outlined button
- `.card` - Container with hover effects
- `.input-field` - Styled input fields
- `.text-gradient` - Yellow gradient text
- `.status-completed` - Green status
- `.status-partial` - Yellow status
- `.status-missed` - Red status

### Animations

- `.animate-fade-in` - Fade in effect
- `.animate-slide-in` - Slide in from left
- `.animate-pulse` - Pulsing animation

## 🗂️ File Structure

```
king-maker/
├── app/
│   ├── controllers/
│   │   ├── dashboard_controller.rb ✅
│   │   ├── goals_controller.rb ✅
│   │   ├── pages_controller.rb ✅
│   │   └── users/
│   │       └── registrations_controller.rb ✅
│   ├── models/
│   │   ├── user.rb ✅
│   │   ├── goal.rb ✅
│   │   ├── task.rb ✅
│   │   ├── sub_task.rb ✅
│   │   ├── not_to_do.rb ✅
│   │   ├── daily_status.rb ✅
│   │   ├── note.rb ✅
│   │   ├── badge.rb ✅
│   │   └── streak.rb ✅
│   ├── views/
│   │   ├── pages/
│   │   │   └── home.html.erb ✅
│   │   ├── devise/
│   │   │   ├── registrations/
│   │   │   │   └── new.html.erb ✅
│   │   │   └── sessions/
│   │   │       └── new.html.erb ✅
│   │   ├── goals/ (needs views)
│   │   └── dashboard/ (needs views)
│   └── assets/
│       └── tailwind/
│           └── application.css ✅
├── config/
│   ├── routes.rb ✅
│   └── database.yml ✅
└── db/
    ├── migrate/ ✅
    └── schema.rb ✅
```

## 🚦 Running the Application

### Start the Development Server

```bash
bin/dev
```

This starts:

- Rails server on port 3000
- Tailwind CSS watcher for live reloading

### Stop the Server

Press `Ctrl+C` in the terminal

### Create a New User

1. Go to http://localhost:3000
2. Click "Start Your Journey"
3. Fill in name, email, and password
4. Click "Create Account"

## 📝 Database Schema

All migrations are ready. The schema includes:

- **users** - email, password, name
- **goals** - title, motivation, dates, icon, color, is_active
- **tasks** - title, description, frequency, is_everyday
- **sub_tasks** - title, is_completed
- **not_to_dos** - title, description, is_everyday
- **daily_statuses** - status, date (tracks task completion)
- **notes** - content, date (daily reflections)
- **badges** - name, description, icon, earned_at
- **streaks** - current_streak, longest_streak, last_completed_date

## 🎯 Core Philosophy

> **"What is my goal and what do I need to do today?"**

This is the central question the app answers when a user opens it. The dashboard (Today page) is designed to be the primary interface, showing:

- Active goal
- Today's tasks
- Today's not-to-do items
- Quick actions to mark completion
- Daily note entry

## 🎨 Screenshots

The application is live and running with:

1. ✅ **Beautiful landing page** with hero section and feature cards
2. ✅ **Styled sign-up page** with name field
3. ✅ **Styled sign-in page** with remember me option

## 📄 Routes

### Public Routes

- `GET /` - Landing page
- `GET /users/sign_up` - Registration
- `GET /users/sign_in` - Login

### Authenticated Routes

- `GET /` - Dashboard (Today page)
- `GET /goals` - List all goals
- `GET /goals/:id` - View goal details
- `POST /goals` - Create new goal
- `PATCH /goals/:id/activate` - Activate goal
- `GET /progress` - Progress tracking page

## 🔧 Configuration

### PostgreSQL Database

Database is configured in `config/database.yml`:

- Development: `king_maker_development`
- Test: `king_maker_test`

### Devise

Configured with default settings:

- Email + password authentication
- Remember me functionality
- Password recovery (views need customization)

## 🎨 Customization

### To change colors:

Edit `app/assets/tailwind/application.css` and modify the CSS variables:

```css
--color-king-yellow: #ffd700;
--color-king-black: #0a0a0a;
--color-king-white: #ffffff;
```

### To add new pages:

```bash
rails generate controller ControllerName action1 action2
```

### To add new models:

```bash
rails generate model ModelName field1:type field2:type
rails db:migrate
```

## 📚 Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Devise](https://github.com/heartcombo/devise)
- [Hotwire](https://hotwired.dev/)

## 🙏 Credits

Built with ❤️ for champions working toward their goals.

**KING MAKER** - Transform Your Goals Into Victories

---

© 2026 KING MAKER. Built for champions.
