run_app <- function() {
  if (interactive()) {
    # interactive()=TRUE when function is run from the console
    
    shiny::runApp(appDir = system.file('app', package = 'baselineCompare'))
  } else {
    # interactive()=FALSE when being sourced (i.e. when deployed)
    
    shiny::shinyAppDir(appDir = system.file('app', package = 'baselineCompare'))
  }
}