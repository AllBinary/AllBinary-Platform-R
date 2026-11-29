# Generated Code Do Not Modify
# package org.platform.graphics

OpenGLImageUtil.jclass <- JR.newClass("OpenGLImageUtil", function() OpenGLImageUtilBase.jclass, function() list(),
    list(), FALSE)
OpenGLImageUtil.jcell_instance <- NULL
OpenGLImageUtil.jclinitDone <- FALSE
OpenGLImageUtil.jclinit <- function() {
    if (!OpenGLImageUtil.jclinitDone) {
        OpenGLImageUtil.jclinitDone <<- TRUE
        OpenGLImageUtil.jcell_instance <<- OpenGLImageUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLImageUtil.jstatic_instance <- function() { OpenGLImageUtil.jclinit(); OpenGLImageUtil.jcell_instance }
OpenGLImageUtil.jsetstatic_instance <- function(jvalue) { OpenGLImageUtil.jclinit(); OpenGLImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLImageUtil.jfields <- function(this) {
    invisible(NULL)
}
OpenGLImageUtil.jinit_0 <- function(this) {
    OpenGLImageUtilBase.jinit_0(this)
    OpenGLImageUtil.jfields(this)
    invisible(this)
}
OpenGLImageUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLImageUtil.jclass); OpenGLImageUtil.jinit_0(this); this }

OpenGLImageUtil.jm_getInstance_0 <- function() {
        return(OpenGLImageUtil.jstatic_instance())
}



