# Generated Code Do Not Modify
# package org.platform.opengl

OpenGLTextureFactory.jclass <- JR.newClass("OpenGLTextureFactory", function() PlatformTextureBaseFactory.jclass, function() list(),
    list(gluUtils = NULL), FALSE)
OpenGLTextureFactory.jcell_instance <- NULL
OpenGLTextureFactory.jclinitDone <- FALSE
OpenGLTextureFactory.jclinit <- function() {
    if (!OpenGLTextureFactory.jclinitDone) {
        OpenGLTextureFactory.jclinitDone <<- TRUE
        OpenGLTextureFactory.jcell_instance <<- OpenGLTextureFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLTextureFactory.jstatic_instance <- function() { OpenGLTextureFactory.jclinit(); OpenGLTextureFactory.jcell_instance }
OpenGLTextureFactory.jsetstatic_instance <- function(jvalue) { OpenGLTextureFactory.jclinit(); OpenGLTextureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLTextureFactory.jfields <- function(this) {
    this$gluUtils <- OpenGLGLUUtils.jm_getInstance_0()
    invisible(NULL)
}

OpenGLTextureFactory.jinit_0 <- function(this) {
    PlatformTextureBaseFactory.jinit_0(this)
    OpenGLTextureFactory.jfields(this)
    invisible(this)
}
OpenGLTextureFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLTextureFactory.jclass); OpenGLTextureFactory.jinit_0(this); this }

OpenGLTextureFactory.jm_getInstance_0 <- function() {
        return(OpenGLTextureFactory.jstatic_instance())
}

OpenGLTextureFactory.jvm_load_6 <- function(this, gl, target, level, image, border, flip) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLTextureFactory.jclass, "jm_load_6", OpenGLTextureFactory.jvm_load_6)



