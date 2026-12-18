
# Request package Summarization with opencode ----

# Start LM Studio if needed ----
# If it fails, try to start it manually inside LM Studio
# rstudiotools::terminal(file.path("powershell","LMstudioStart.ps1"),caption="LM Studio")

# Start OpenCode TUI ----
rstudiotools::terminal(command="opencode",caption="opencode")

prompt = "opencode_package_summary.txt"
old_analysis = file.path("markdown","opencode_package_summary_old.md")
new_analysis = file.path("markdown","opencode_package_summary.md")

# Remove old analysis file if it exists ----
if ( file.exists(old_analysis) ) {
  file.remove(old_analysis)
  message("Old analysis file removed: ",old_analysis)
} else {
  message("No old analysis file found: ",old_analysis)
}

# Rename new analysis file to old analysis file if it exists ----
if ( file.exists(new_analysis) ) {
  file.rename(new_analysis,old_analysis)
  message("Analysis file renamed to: ",old_analysis)
} else {
  message("No analysis file found: ",new_analysis)
}

prompt = readLines(file.path("prompts",prompt))
prompt = paste(prompt,collapse="\n")
cat(prompt)
rstudiotools::terminal(command=prompt,caption="opencode")

diffviewer::visual_diff(old_analysis,new_analysis)









