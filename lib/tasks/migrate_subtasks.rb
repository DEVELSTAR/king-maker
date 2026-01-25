# Migration script to convert SubTask records to child Tasks
puts "Migrating SubTasks to Tasks..."

SubTask.find_each do |sub_task|
  Task.create!(
    title: sub_task.title,
    goal_id: sub_task.task.goal_id,
    parent_id: sub_task.task_id,
    is_everyday: sub_task.is_everyday,
    specific_days: sub_task.specific_days,
    specific_dates: sub_task.specific_dates,
    created_at: sub_task.created_at,
    updated_at: sub_task.updated_at
  )
end

puts "Migration complete. #{SubTask.count} sub-tasks moved."
