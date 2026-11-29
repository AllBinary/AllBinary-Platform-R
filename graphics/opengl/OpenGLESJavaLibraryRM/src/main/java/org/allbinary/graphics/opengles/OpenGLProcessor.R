# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

OpenGLProcessor.jclass <- JR.newClass("OpenGLProcessor", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
OpenGLProcessor.jclinitDone <- FALSE
OpenGLProcessor.jclinit <- function() {
    if (!OpenGLProcessor.jclinitDone) {
        OpenGLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
OpenGLProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLProcessor.jfields(this)
    invisible(this)
}
OpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(OpenGLProcessor.jclass); OpenGLProcessor.jinit_0(this); this }

OpenGLProcessor.jvm_process_1 <- function(this, gl) {
}
JR.defineMethod(OpenGLProcessor.jclass, "jm_process_1", OpenGLProcessor.jvm_process_1)



