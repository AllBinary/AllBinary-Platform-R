# Generated Code Do Not Modify
# package org.platform.opengl

OpenGLGLUUtils.jclass <- JR.newClass("OpenGLGLUUtils", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLGLUUtils.jcell_instance <- NULL
OpenGLGLUUtils.jclinitDone <- FALSE
OpenGLGLUUtils.jclinit <- function() {
    if (!OpenGLGLUUtils.jclinitDone) {
        OpenGLGLUUtils.jclinitDone <<- TRUE
        OpenGLGLUUtils.jcell_instance <<- OpenGLGLUUtils.jnew_0()
    }
    invisible(NULL)
}
OpenGLGLUUtils.jstatic_instance <- function() { OpenGLGLUUtils.jclinit(); OpenGLGLUUtils.jcell_instance }
OpenGLGLUUtils.jsetstatic_instance <- function(jvalue) { OpenGLGLUUtils.jclinit(); OpenGLGLUUtils.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLGLUUtils.jfields <- function(this) {
    invisible(NULL)
}
OpenGLGLUUtils.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLGLUUtils.jfields(this)
    invisible(this)
}
OpenGLGLUUtils.jnew_0 <- function() { this <- JR.newObject(OpenGLGLUUtils.jclass); OpenGLGLUUtils.jinit_0(this); this }

OpenGLGLUUtils.jm_getInstance_0 <- function() {
        return(OpenGLGLUUtils.jstatic_instance())
}

OpenGLGLUUtils.jvm_makeByteBuffer_2 <- function(this, bmp, flip) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLGLUUtils.jclass, "jm_makeByteBuffer_2", OpenGLGLUUtils.jvm_makeByteBuffer_2)

OpenGLGLUUtils.jvm_texImage2D_8 <- function(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) {
}
JR.defineMethod(OpenGLGLUUtils.jclass, "jm_texImage2D_8", OpenGLGLUUtils.jvm_texImage2D_8)



