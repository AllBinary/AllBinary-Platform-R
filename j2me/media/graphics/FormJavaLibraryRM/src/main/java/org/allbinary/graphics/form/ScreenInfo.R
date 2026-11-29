# Generated Code Do Not Modify
# package org.allbinary.graphics.form

ScreenInfo.jclass <- JR.newClass("ScreenInfo", function() JObject.jclass, function() list(),
    list(SMALL_WIDTH = 0, SMALL_HEIGHT = 0, MEDIUM_WIDTH = 0, MEDIUM_HEIGHT = 0), FALSE)
ScreenInfo.jcell_instance <- NULL
ScreenInfo.jclinitDone <- FALSE
ScreenInfo.jclinit <- function() {
    if (!ScreenInfo.jclinitDone) {
        ScreenInfo.jclinitDone <<- TRUE
        ScreenInfo.jcell_instance <<- ScreenInfo.jnew_0()
    }
    invisible(NULL)
}
ScreenInfo.jstatic_instance <- function() { ScreenInfo.jclinit(); ScreenInfo.jcell_instance }
ScreenInfo.jsetstatic_instance <- function(jvalue) { ScreenInfo.jclinit(); ScreenInfo.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenInfo.jfields <- function(this) {
    this$SMALL_WIDTH <- 320
    this$SMALL_HEIGHT <- 240
    this$MEDIUM_WIDTH <- 800
    this$MEDIUM_HEIGHT <- 600
    invisible(NULL)
}
ScreenInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenInfo.jfields(this)
    invisible(this)
}
ScreenInfo.jnew_0 <- function() { this <- JR.newObject(ScreenInfo.jclass); ScreenInfo.jinit_0(this); this }

ScreenInfo.jm_getInstance_0 <- function() {
        return(ScreenInfo.jstatic_instance())
}



