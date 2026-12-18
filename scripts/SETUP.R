
minifunctions::sourcefolder("R")

# if exists ".Rbuildignore", then add current file to it
# if (file.exists(".Rbuildignore")) {
#   current_file = basename( rstudioapi::getSourceEditorContext()$path )
#   usethis::use_build_ignore(current_file)
#   usethis::use_build_ignore("StartLMstudio.ps1")
#   usethis::use_build_ignore("images")
#
# }

# No caso de falhar o "Package Check" com Codoc mismatches from Rd file
# devtools::document()

usethis::use_git()

usethis::use_github()

usethis::use_readme_rmd()

usethis::use_mit_license()

usethis::use_roxygen_md()

# devtools::check()

# if removing a function or for any other reason there's an error in the documentation, you can use:
devtools::document()

usethis::browse_github()

# 1. Load all functions in your /R directory into the environment package:rstudiotools
# devtools::load_all()
# devtools::unload(package="rstudiotools")

# 2. Now run the check (do not use quotes around the function name)
codetools::checkUsage(aligntext, all = TRUE)


# Test lmstudio
lmstudio()
answer = lmstudio("What is the capital of Spain?")

image = system.file("httr2.png", package = "ellmer")
rstudiotools::displaymedia(image)
answer = lmstudio("Describe this image",image=image)
rstudiotools::displaymedia(answer)


# Test gemini https://ai.google.dev/gemini-api/docs/models
answer = gemini("What is the capital of El Salvador?",model="2.5-flash")

answer = gemini("What is the capital of Guatemala?",model="3.1-flash-lite")

answer = gemini("What is the capital of Spain ?",model="3-flash-preview")
rstudiotools::displaymedia(answer[1])

image = system.file("httr2.png", package = "ellmer")
rstudiotools::displaymedia(image)
answer = gemini("Describe this image",model="3-flash-preview",image=image)
rstudiotools::displaymedia(answer[1])














