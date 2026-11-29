# Generated Code Do Not Modify
# package org.allbinary.device

OpenGLESNullGraphicsFactory.jclass <- JR.newClass("OpenGLESNullGraphicsFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLESNullGraphicsFactory.jcell_instance <- NULL
OpenGLESNullGraphicsFactory.jclinitDone <- FALSE
OpenGLESNullGraphicsFactory.jclinit <- function() {
    if (!OpenGLESNullGraphicsFactory.jclinitDone) {
        OpenGLESNullGraphicsFactory.jclinitDone <<- TRUE
        OpenGLESNullGraphicsFactory.jcell_instance <<- OpenGLESGraphics.jnew_0()
    }
    invisible(NULL)
}
OpenGLESNullGraphicsFactory.jstatic_instance <- function() { OpenGLESNullGraphicsFactory.jclinit(); OpenGLESNullGraphicsFactory.jcell_instance }
OpenGLESNullGraphicsFactory.jsetstatic_instance <- function(jvalue) { OpenGLESNullGraphicsFactory.jclinit(); OpenGLESNullGraphicsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESNullGraphicsFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESNullGraphicsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESNullGraphicsFactory.jfields(this)
    invisible(this)
}
OpenGLESNullGraphicsFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESNullGraphicsFactory.jclass); OpenGLESNullGraphicsFactory.jinit_0(this); this }

OpenGLESNullGraphicsFactory.jm_getInstance_0 <- function() {
        return(OpenGLESNullGraphicsFactory.jstatic_instance())
}



