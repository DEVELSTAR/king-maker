# Clear data safely (Uncomment if needed)
# [User, Goal, Task, DailyStatus, Note, Badge, Streak].each(&:destroy_all)

puts "Seeding data..."

# ---------------------------------------------------------
# 1. Create ADMIN User
# ---------------------------------------------------------
admin_email = ENV.fetch("ADMIN_EMAIL", "admin@example.com")
admin_password = ENV.fetch("ADMIN_PASSWORD", "password")
admin_name = ENV.fetch("ADMIN_NAME", "Champion Admin")

admin = User.find_or_create_by!(email: admin_email) do |u|
  u.name = admin_name
  u.password = admin_password
  u.password_confirmation = admin_password
  u.admin = true
end
puts "Admin User created: #{admin_email} / [HIDDEN]"


# ---------------------------------------------------------
# 2. Create STANDARD User with Rich Data
# ---------------------------------------------------------
user = User.find_or_create_by!(email: "user@example.com") do |u|
  u.name = "Dedicated User"
  u.password = "password"
  u.password_confirmation = "password"
  u.admin = false
end
puts "Standard User created: user@example.com / password"

# Goal 1: Skill Acquisition (Coding) - Active
python_goal = Goal.find_or_create_by!(title: "Master Python", user: user) do |g|
  g.motivation = "Automate the boring stuff and build AI agents."
  g.start_date = 14.days.ago.to_date
  g.end_date = 45.days.from_now.to_date
  g.color = "#3776AB" # Python Blue
  g.is_active = true
end

# Tasks for Python
# Everyday Task
code_task = Task.find_or_create_by!(title: "Deep Work Session (1h)", goal: python_goal) do |t|
  t.description = "No distractions. Pure coding."
  t.is_everyday = true
end

# Subtasks for Coding (Self-referential)
Task.find_or_create_by!(title: "Review Anki Decks", goal: python_goal, parent: code_task, is_everyday: true)
Task.find_or_create_by!(title: "Solve 1 Leetcode", goal: python_goal, parent: code_task, is_everyday: true)

# Weekend Project
project_task = Task.find_or_create_by!(title: "Build Side Project", goal: python_goal) do |t|
  t.description = "Work on the King Maker clone."
  t.is_everyday = false
  t.specific_days = [ 0, 6 ] # Sat, Sun
end

# Not To Do
NotToDo.find_or_create_by!(title: "Doomscrolling", goal: python_goal) do |n|
  n.description = "No Twitter/X until 8 PM."
  n.is_everyday = true
end

# Daily Status History for Python (Last 10 days)
(10.days.ago.to_date..Date.current).each do |date|
  # Randomly complete coding task
  status = [ 'completed', 'completed', 'completed', 'missed' ].sample
  DailyStatus.find_or_create_by!(task: code_task, goal: python_goal, date: date) { |s| s.status = status }

  # Auto-complete subtasks if parent is complete
  if status == 'completed'
    code_task.sub_tasks.each do |sub|
      DailyStatus.find_or_create_by!(task: sub, goal: python_goal, date: date) { |s| s.status = 'completed' }
    end
  end

  # Weekend project stats
  if project_task.specific_days.include?(date.wday)
    p_status = [ 'completed', 'missed' ].sample
    DailyStatus.find_or_create_by!(task: project_task, goal: python_goal, date: date) { |s| s.status = p_status }
  end
end

# Reflections
Note.create!(user: user, goal: python_goal, date: 2.days.ago.to_date, content: "Struggled with recursion today. Need to draw it out on paper first.")
Note.create!(user: user, goal: python_goal, date: Date.current, content: "List comprehensions are finally clicking. Felt productive.")

# Goal 2: Health (Hydration) - Active
water_goal = Goal.find_or_create_by!(title: "Hydration", user: user) do |g|
  g.motivation = "Clear skin and better focus."
  g.start_date = 5.days.ago.to_date
  g.end_date = 30.days.from_now.to_date
  g.color = "#00BFFF"
  g.is_active = true
end

water_task = Task.find_or_create_by!(title: "Drink 3L Water", goal: water_goal) do |t|
  t.is_everyday = true
end

# Perfect streak for water
(5.days.ago.to_date..Date.current).each do |date|
  DailyStatus.find_or_create_by!(task: water_task, goal: water_goal, date: date) { |s| s.status = 'completed' }
end

# Goal 3: Future Goal (Inactive)
Goal.find_or_create_by!(title: "Read 10 Books", user: user) do |g|
  g.motivation = "Expand mental models."
  g.start_date = 1.month.from_now.to_date
  g.end_date = 6.months.from_now.to_date
  g.color = "#8A2BE2"
  g.is_active = false
end

# ... (Previous seeds)

# ---------------------------------------------------------
# 4. Scenario: 8th Class Student Exam Prep (30-Day Intensive)
# ---------------------------------------------------------
exam_goal = Goal.find_or_create_by!(title: "Ace 8th Grade Finals", user: user) do |g|
  g.motivation = "Top the class and make parents proud."
  g.start_date = Date.current
  g.end_date = Date.current + 45.days # Extend buffer
  g.color = "#FF4500" # Intense Orange
  g.is_active = true
end
# Ensure timeline accommodates the 30-day plan if goal already existed
exam_goal.update!(end_date: Date.current + 45.days)

# Clear existing tasks for this goal to avoid duplicates on re-seed
exam_goal.tasks.destroy_all

# Syllabus Data
syllabus = {
  math: [
    "Rational Numbers", "Linear Equations", "Understanding Quadrilaterals", "Practical Geometry",
    "Data Handling", "Squares and Square Roots", "Cubes and Cube Roots", "Comparing Quantities",
    "Algebraic Expressions", "Visualising Solid Shapes", "Mensuration", "Exponents and Powers",
    "Direct and Inverse Proportions", "Factorisation", "Introduction to Graphs", "Playing with Numbers"
  ],
  science: [
    "Crop Production", "Microorganisms", "Synthetic Fibres", "Materials: Metals & Non-Metals",
    "Coal and Petroleum", "Combustion and Flame", "Conserv of Plants/Animals", "Cell Structure",
    "Reproduction in Animals", "Reaching Age of Adolescence", "Force and Pressure", "Friction",
    "Sound", "Chemical Effects of Current", "Some Natural Phenomena", "Light"
  ],
  sst: [
    "How, When and Where", "From Trade to Territory", "Ruling the Countryside", "Tribals, Dikus",
    "When People Rebel", "Weavers, Iron Smelters", "Civilising the Native", "Women, Caste and Reform",
    "The Making of National Movement", "India After Independence", "Resources", "Land, Soil, Water",
    "Mineral and Power", "Agriculture", "Industries", "Human Resources"
  ],
  hindi: [
    "Dhwani", "Lakh ki Chudiyan", "Bus ki Yatra", "Dewano ki Hasti", "Chitthiyon ki Unuthi Duniya",
    "Bhagwan ke Dakiye", "Kya Nirash Hua Jaye", "Yeh Sabse Kathin Samay Nahin", "Kabir ki Sakhiyan",
    "Kaamchor", "Jab Cinema ne Bolna Sikha", "Sudama Charit", "Jaha Pahiya Hai", "Akbari Lota",
    "Surdas ke Pad", "Pani ki Kahani", "Baaj aur Saanp", "Topi"
  ],
  english: [
    "The Best Christmas Present", "The Tsunami", "Glimpses of the Past", "Bepin Choudhury",
    "The Summit Within", "This is Jody's Fawn", "A Visit to Cambridge", "A Short Monsoon Diary",
    "The Great Stone Face I", "The Great Stone Face II", "Grammar: Tenses", "Grammar: Active/Passive",
    "Grammar: Direct/Indirect Speech", "Writing: Letter", "Writing: Notice", "Writing: Essay"
  ]
}

# Schedule Logic
# Day 1..30
(0..29).each do |day_offset|
  date = Date.current + day_offset.days

  # Sundays are for Mock Tests & Revision
  if date.wday == 0
    Task.find_or_create_by!(title: "Weekly Full Mock Test", goal: exam_goal) do |t|
      t.is_everyday = false
      t.specific_dates = [ date ]
      t.description = "Solve 3-hour sample paper from previous years."
    end

    Task.find_or_create_by!(title: "Weekly Revision", goal: exam_goal) do |t|
      t.is_everyday = false
      t.specific_dates = [ date ]
      t.description = "Review all errors made during the week."
    end
    next
  end

  # Weekday Rotation
  # Mon/Wed/Fri: Math, Science, Hindi
  # Tue/Thu/Sat: SST, English, Math (Extra)

  subjects_for_day = if [ 1, 3, 5 ].include?(date.wday)
                       [ :math, :science, :hindi ]
  else
                       [ :sst, :english, :math ]
  end

  subjects_for_day.each do |subj_key|
    # Get next topics from syllabus (pop 1 or 2 to ensure coverage)
    topics = syllabus[subj_key].shift(1) # Take 1 topic per subject per day

    next if topics.empty?

    # Create Subject Parent Task
    subject_title = subj_key.to_s.capitalize
    parent_task = Task.create!(title: "#{subject_title}: #{date.strftime('%d %b')}", goal: exam_goal, is_everyday: false, specific_dates: [ date ])

    # Create Subtasks for Topics
    topics.each do |topic|
      Task.create!(title: topic, goal: exam_goal, parent: parent_task, is_everyday: false, specific_dates: [ date ])
    end
  end
end

puts "Seeding complete! Login with: #{admin_email} (Admin) or user@example.com (Standard)"
