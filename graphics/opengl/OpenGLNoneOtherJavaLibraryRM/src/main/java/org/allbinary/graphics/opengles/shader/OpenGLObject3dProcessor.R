# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

OpenGLObject3dProcessor.jclass <- JR.newClass("OpenGLObject3dProcessor", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
OpenGLObject3dProcessor.jclinitDone <- FALSE
OpenGLObject3dProcessor.jclinit <- function() {
    if (!OpenGLObject3dProcessor.jclinitDone) {
        OpenGLObject3dProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLObject3dProcessor.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
OpenGLObject3dProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLObject3dProcessor.jfields(this)
    invisible(this)
}
OpenGLObject3dProcessor.jnew_0 <- function() { this <- JR.newObject(OpenGLObject3dProcessor.jclass); OpenGLObject3dProcessor.jinit_0(this); this }

OpenGLObject3dProcessor.jvm_process_2 <- function(this, gl, object3d) {
}
JR.defineMethod(OpenGLObject3dProcessor.jclass, "jm_process_2", OpenGLObject3dProcessor.jvm_process_2)

OpenGLObject3dProcessor.jvm_process_3 <- function(this, gl, object3d, index) {
}
JR.defineMethod(OpenGLObject3dProcessor.jclass, "jm_process_3", OpenGLObject3dProcessor.jvm_process_3)



