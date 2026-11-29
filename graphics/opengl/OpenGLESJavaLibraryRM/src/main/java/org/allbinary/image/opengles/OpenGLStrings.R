# Generated Code Do Not Modify
# package org.allbinary.image.opengles

OpenGLStrings.jclass <- JR.newClass("OpenGLStrings", function() JObject.jclass, function() list(),
    list(GL_ERROR_LABEL = NULL, SET = NULL), FALSE)
OpenGLStrings.jcell_instance <- NULL
OpenGLStrings.jclinitDone <- FALSE
OpenGLStrings.jclinit <- function() {
    if (!OpenGLStrings.jclinitDone) {
        OpenGLStrings.jclinitDone <<- TRUE
        OpenGLStrings.jcell_instance <<- OpenGLStrings.jnew_0()
    }
    invisible(NULL)
}
OpenGLStrings.jstatic_instance <- function() { OpenGLStrings.jclinit(); OpenGLStrings.jcell_instance }
OpenGLStrings.jsetstatic_instance <- function(jvalue) { OpenGLStrings.jclinit(); OpenGLStrings.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLStrings.jfields <- function(this) {
    this$GL_ERROR_LABEL <- "GLError: "
    this$SET <- "set(GL10)"
    invisible(NULL)
}
OpenGLStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLStrings.jfields(this)
    invisible(this)
}
OpenGLStrings.jnew_0 <- function() { this <- JR.newObject(OpenGLStrings.jclass); OpenGLStrings.jinit_0(this); this }

OpenGLStrings.jm_getInstance_0 <- function() {
        return(OpenGLStrings.jstatic_instance())
}



