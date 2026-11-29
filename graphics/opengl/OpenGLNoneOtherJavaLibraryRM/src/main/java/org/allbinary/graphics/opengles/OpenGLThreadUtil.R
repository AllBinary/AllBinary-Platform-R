# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

OpenGLThreadUtil.jclass <- JR.newClass("OpenGLThreadUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLThreadUtil.jcell_instance <- NULL
OpenGLThreadUtil.jclinitDone <- FALSE
OpenGLThreadUtil.jclinit <- function() {
    if (!OpenGLThreadUtil.jclinitDone) {
        OpenGLThreadUtil.jclinitDone <<- TRUE
        OpenGLThreadUtil.jcell_instance <<- OpenGLThreadUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLThreadUtil.jstatic_instance <- function() { OpenGLThreadUtil.jclinit(); OpenGLThreadUtil.jcell_instance }
OpenGLThreadUtil.jsetstatic_instance <- function(jvalue) { OpenGLThreadUtil.jclinit(); OpenGLThreadUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLThreadUtil.jfields <- function(this) {
    invisible(NULL)
}
OpenGLThreadUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLThreadUtil.jfields(this)
    invisible(this)
}
OpenGLThreadUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLThreadUtil.jclass); OpenGLThreadUtil.jinit_0(this); this }

OpenGLThreadUtil.jm_getInstance_0 <- function() {
        return(OpenGLThreadUtil.jstatic_instance())
}

OpenGLThreadUtil.jvm_set_1 <- function(this, glSurfaceView) {
}
JR.defineMethod(OpenGLThreadUtil.jclass, "jm_set_1", OpenGLThreadUtil.jvm_set_1)

OpenGLThreadUtil.jvm_onPause_0 <- function(this) {
}
JR.defineMethod(OpenGLThreadUtil.jclass, "jm_onPause_0", OpenGLThreadUtil.jvm_onPause_0)

OpenGLThreadUtil.jvm_onResume_0 <- function(this) {
}
JR.defineMethod(OpenGLThreadUtil.jclass, "jm_onResume_0", OpenGLThreadUtil.jvm_onResume_0)



