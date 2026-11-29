# Generated Code Do Not Modify
# package org.platform.opengl

OpenGLGLU.jclass <- JR.newClass("OpenGLGLU", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLGLU.jcell_instance <- NULL
OpenGLGLU.jclinitDone <- FALSE
OpenGLGLU.jclinit <- function() {
    if (!OpenGLGLU.jclinitDone) {
        OpenGLGLU.jclinitDone <<- TRUE
        OpenGLGLU.jcell_instance <<- OpenGLGLU.jnew_0()
    }
    invisible(NULL)
}
OpenGLGLU.jstatic_instance <- function() { OpenGLGLU.jclinit(); OpenGLGLU.jcell_instance }
OpenGLGLU.jsetstatic_instance <- function(jvalue) { OpenGLGLU.jclinit(); OpenGLGLU.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLGLU.jfields <- function(this) {
    invisible(NULL)
}
OpenGLGLU.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLGLU.jfields(this)
    invisible(this)
}
OpenGLGLU.jnew_0 <- function() { this <- JR.newObject(OpenGLGLU.jclass); OpenGLGLU.jinit_0(this); this }

OpenGLGLU.jm_getInstance_0 <- function() {
        return(OpenGLGLU.jstatic_instance())
}

OpenGLGLU.jvm_gluLookAt_10 <- function(this, gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLGLU.jclass, "jm_gluLookAt_10", OpenGLGLU.jvm_gluLookAt_10)

OpenGLGLU.jvm_gluProject_12 <- function(this, gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLGLU.jclass, "jm_gluProject_12", OpenGLGLU.jvm_gluProject_12)

OpenGLGLU.jvm_gluUnProject_12 <- function(this, gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLGLU.jclass, "jm_gluUnProject_12", OpenGLGLU.jvm_gluUnProject_12)

OpenGLGLU.jvm_glFrustumf_7 <- function(this, gl, lt, rt, btm, top, zNear, zFar) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLGLU.jclass, "jm_glFrustumf_7", OpenGLGLU.jvm_glFrustumf_7)



