#!/bin/bash
#task_manager.sh - Simple task manager using arrays

#task list
declare -a tasks=()
declare -A task_status=()


#Add task
add_task(){
   
   local task="$1"
   tasks+=("$task")
   task_status["$task"]="pending"
   echo " Added : $task"

}


#list tasks
list_tasks(){
 
   echo "=== Tasks ==="

   if [ ${#tasks[@]} -eq 0 ]; then
      echo "No tasks"
      return
   fi

   for i in "${!tasks[@]}"; do
       local task="${tasks[$i]}"
       local status="${task_status[$task]}"
       printf "%d %s [%s]\n" $i "$task" "$status" 
   done
}


#complete list
complete_task(){
   
   local index=$1
   local task="${tasks[$index]}"
   task_status["$task"]="done"
   echo " Completed: $task"
}



#demo usge
echo "=== Task Manager Demo"
echo ""

add_task "Write documentation"
add_task "Review code"
add_task "Deploy application"
add_task "Update test"

echo ""
list_tasks

read -p "enter the task number that needs to be completed" input_task

complete_task $input_task

echo ""
list_tasks

#summary
echo ""
echo "=== Summary ==="
pending=0
done=0

for task  in "${tasks[@]}"; do
	[ "${task_status[$task]}" = "pending" ] && ((pending++))
	[ "${task_status[$task]}" = "done" ] && ((done++))
done

echo "Total: ${#tasks[@]}"
echo "Pending: $pending"
echo "Done: $done"
