# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

OpenGLLogUtil.jclass <- JR.newClass("OpenGLLogUtil", function() JObject.jclass, function() list(),
    list(MAX_TEXTURE = NULL, LOG_ERROR = NULL, IMAGE = NULL), FALSE)
OpenGLLogUtil.jcell_instance <- NULL
OpenGLLogUtil.jclinitDone <- FALSE
OpenGLLogUtil.jclinit <- function() {
    if (!OpenGLLogUtil.jclinitDone) {
        OpenGLLogUtil.jclinitDone <<- TRUE
        OpenGLLogUtil.jcell_instance <<- OpenGLLogUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLLogUtil.jstatic_instance <- function() { OpenGLLogUtil.jclinit(); OpenGLLogUtil.jcell_instance }
OpenGLLogUtil.jsetstatic_instance <- function(jvalue) { OpenGLLogUtil.jclinit(); OpenGLLogUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLLogUtil.jfields <- function(this) {
    this$MAX_TEXTURE <- " Max Texture Size: "
    this$LOG_ERROR <- "logError"
    this$IMAGE <- " Image: "
    invisible(NULL)
}
OpenGLLogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLLogUtil.jfields(this)
    invisible(this)
}
OpenGLLogUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLLogUtil.jclass); OpenGLLogUtil.jinit_0(this); this }

OpenGLLogUtil.jm_getInstance_0 <- function() {
        return(OpenGLLogUtil.jstatic_instance())
}

OpenGLLogUtil.jvm_logError_1 <- function(this, gl) {
        error <- JR.send(gl, "jm_glGetError_0")
        if (error != GL10.jstatic_GL_NO_ERROR()) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(OpenGLStrings.jm_getInstance_0(), "GL_ERROR_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", error)
            if (error == 1281) {
                JR.send(stringBuffer, "jm_append_1", this$MAX_TEXTURE)
                maxTextureSize <- JR.newArray(0, 1)
                JR.send(gl, "jm_glGetIntegerv_3", GL10.jstatic_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0)
                JR.send(stringBuffer, "jm_appendint_1", JR.aget(maxTextureSize, 0))
            }
            if (error == 1280) {
                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, JR.get(OpenGLStrings.jm_getInstance_0(), "SET"))
            } else {
                ForcedLogUtil.jm_log_2(JR.toString(stringBuffer), this)
            }
        }
}
JR.defineMethod(OpenGLLogUtil.jclass, "jm_logError_1", OpenGLLogUtil.jvm_logError_1)

OpenGLLogUtil.jvm_logError_2 <- function(this, gl, image) {
        error <- JR.send(gl, "jm_glGetError_0")
        if (error != GL10.jstatic_GL_NO_ERROR()) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(OpenGLStrings.jm_getInstance_0(), "GL_ERROR_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", error)
            if (error == 1281) {
                JR.send(stringBuffer, "jm_append_1", this$MAX_TEXTURE)
                maxTextureSize <- JR.newArray(0, 1)
                JR.send(gl, "jm_glGetIntegerv_3", GL10.jstatic_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0)
                JR.send(stringBuffer, "jm_appendint_1", JR.aget(maxTextureSize, 0))
            }
            JR.send(stringBuffer, "jm_append_1", this$IMAGE)
            JR.send(stringBuffer, "jm_append_1", JR.toString(image))
            PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, this$LOG_ERROR)
        }
}
JR.defineMethod(OpenGLLogUtil.jclass, "jm_logError_2", OpenGLLogUtil.jvm_logError_2)



