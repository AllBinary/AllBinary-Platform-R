# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

NullOpenGLProcessorFactory.jclass <- JR.newClass("NullOpenGLProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NullOpenGLProcessorFactory.jcell_instance <- NULL
NullOpenGLProcessorFactory.jclinitDone <- FALSE
NullOpenGLProcessorFactory.jclinit <- function() {
    if (!NullOpenGLProcessorFactory.jclinitDone) {
        NullOpenGLProcessorFactory.jclinitDone <<- TRUE
        NullOpenGLProcessorFactory.jcell_instance <<- OpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
NullOpenGLProcessorFactory.jstatic_instance <- function() { NullOpenGLProcessorFactory.jclinit(); NullOpenGLProcessorFactory.jcell_instance }
NullOpenGLProcessorFactory.jsetstatic_instance <- function(jvalue) { NullOpenGLProcessorFactory.jclinit(); NullOpenGLProcessorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NullOpenGLProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
NullOpenGLProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullOpenGLProcessorFactory.jfields(this)
    invisible(this)
}
NullOpenGLProcessorFactory.jnew_0 <- function() { this <- JR.newObject(NullOpenGLProcessorFactory.jclass); NullOpenGLProcessorFactory.jinit_0(this); this }

NullOpenGLProcessorFactory.jm_getInstance_0 <- function() {
        return(NullOpenGLProcessorFactory.jstatic_instance())
}



