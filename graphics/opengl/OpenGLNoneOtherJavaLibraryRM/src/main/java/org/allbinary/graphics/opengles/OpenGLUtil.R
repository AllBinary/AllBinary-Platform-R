# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

OpenGLUtil.jclass <- JR.newClass("OpenGLUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLUtil.jcell_instance <- NULL
OpenGLUtil.jclinitDone <- FALSE
OpenGLUtil.jclinit <- function() {
    if (!OpenGLUtil.jclinitDone) {
        OpenGLUtil.jclinitDone <<- TRUE
        OpenGLUtil.jcell_instance <<- OpenGLUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLUtil.jstatic_instance <- function() { OpenGLUtil.jclinit(); OpenGLUtil.jcell_instance }
OpenGLUtil.jsetstatic_instance <- function(jvalue) { OpenGLUtil.jclinit(); OpenGLUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLUtil.jfields <- function(this) {
    invisible(NULL)
}
OpenGLUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLUtil.jfields(this)
    invisible(this)
}
OpenGLUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLUtil.jclass); OpenGLUtil.jinit_0(this); this }

OpenGLUtil.jm_getInstance_0 <- function() {
        return(OpenGLUtil.jstatic_instance())
}

OpenGLUtil.jvm_addImage_1 <- function(this, image) {
        return(image)
}
JR.defineMethod(OpenGLUtil.jclass, "jm_addImage_1", OpenGLUtil.jvm_addImage_1)

OpenGLUtil.jvm_clear_0 <- function(this) {
}
JR.defineMethod(OpenGLUtil.jclass, "jm_clear_0", OpenGLUtil.jvm_clear_0)

OpenGLUtil.jvm_addRunnable_1 <- function(this, runnable) {
}
JR.defineMethod(OpenGLUtil.jclass, "jm_addRunnable_1", OpenGLUtil.jvm_addRunnable_1)



