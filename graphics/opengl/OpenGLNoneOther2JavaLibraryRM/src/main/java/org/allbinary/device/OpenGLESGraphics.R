# Generated Code Do Not Modify
# package org.allbinary.device

OpenGLESGraphics.jclass <- JR.newClass("OpenGLESGraphics", function() Graphics.jclass, function() list(OpenGLSurfaceChangedInterface.jclass, GraphicsInterface.jclass),
    list(commonStrings = NULL, gl = NULL), FALSE)
OpenGLESGraphics.jclinitDone <- FALSE
OpenGLESGraphics.jclinit <- function() {
    if (!OpenGLESGraphics.jclinitDone) {
        OpenGLESGraphics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGraphics.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$gl <- NullGL10.jstatic_NULL_GL10()
    invisible(NULL)
}

OpenGLESGraphics.jinit_0 <- function(this) {
    Graphics.jinit_0(this)
    OpenGLESGraphics.jfields(this)
    invisible(this)
}
OpenGLESGraphics.jnew_0 <- function() { this <- JR.newObject(OpenGLESGraphics.jclass); OpenGLESGraphics.jinit_0(this); this }

OpenGLESGraphics.jvm_updateGL_1 <- function(this, gl) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_updateGL_1", OpenGLESGraphics.jvm_updateGL_1)

OpenGLESGraphics.jvm_set_1 <- function(this, gl) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_set_1", OpenGLESGraphics.jvm_set_1)

OpenGLESGraphics.jvm_init_0 <- function(this) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_init_0", OpenGLESGraphics.jvm_init_0)

OpenGLESGraphics.jvm_update_0 <- function(this) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_update_0", OpenGLESGraphics.jvm_update_0)

OpenGLESGraphics.jvm_setOrthoginalMode_0 <- function(this) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_setOrthoginalMode_0", OpenGLESGraphics.jvm_setOrthoginalMode_0)

OpenGLESGraphics.jvm_setCameraMode_0 <- function(this) {
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_setCameraMode_0", OpenGLESGraphics.jvm_setCameraMode_0)

OpenGLESGraphics.jvm_getGl10_0 <- function(this) {
        return(this$gl)
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_getGl10_0", OpenGLESGraphics.jvm_getGl10_0)

OpenGLESGraphics.jvm_setFontDebug_2 <- function(this, font, fontDebug) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLESGraphics.jclass, "jm_setFontDebug_2", OpenGLESGraphics.jvm_setFontDebug_2)



