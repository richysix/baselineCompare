#' Run the app
#'
#' Initiate an instance of the 'baselineCompare' app. If the current context is interactive,
#' (i.e. if the function is called from RStudio), this function will initiate the app stored in
#' inst/app with the runApp function. If the context is not interactive (i.e. the project is being sourced in RStudio
#' Connect after having been deployed), then the function will return a shiny.appobj object, using the function
#' shinyAppDir. This distinction is necessary to allow the app to be deployed.
#'
#' @return either run the app as a side effect or return a shiny.appobj object
#'
#' @importFrom shiny runApp shinyAppDir
#'
#' @export
run_app <- function() {
  if (interactive()) {
    # interactive()=TRUE when function is run from the console
    
    shiny::runApp(appDir = system.file('app', package = 'baselineCompare'))
  } else {
    # interactive()=FALSE when being sourced (i.e. when deployed)
    
    shiny::shinyAppDir(appDir = system.file('app', package = 'baselineCompare'))
  }
}
