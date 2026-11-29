# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

EnableFacesShaderOpenGLProcessor.jclass <- JR.newClass("EnableFacesShaderOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
EnableFacesShaderOpenGLProcessor.jcell_instance <- NULL
EnableFacesShaderOpenGLProcessor.jclinitDone <- FALSE
EnableFacesShaderOpenGLProcessor.jclinit <- function() {
    if (!EnableFacesShaderOpenGLProcessor.jclinitDone) {
        EnableFacesShaderOpenGLProcessor.jclinitDone <<- TRUE
        EnableFacesShaderOpenGLProcessor.jcell_instance <<- EnableFacesShaderOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
EnableFacesShaderOpenGLProcessor.jstatic_instance <- function() { EnableFacesShaderOpenGLProcessor.jclinit(); EnableFacesShaderOpenGLProcessor.jcell_instance }
EnableFacesShaderOpenGLProcessor.jsetstatic_instance <- function(jvalue) { EnableFacesShaderOpenGLProcessor.jclinit(); EnableFacesShaderOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

EnableFacesShaderOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

EnableFacesShaderOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    EnableFacesShaderOpenGLProcessor.jfields(this)
    invisible(this)
}
EnableFacesShaderOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(EnableFacesShaderOpenGLProcessor.jclass); EnableFacesShaderOpenGLProcessor.jinit_0(this); this }

EnableFacesShaderOpenGLProcessor.jm_getInstance_0 <- function() {
        return(EnableFacesShaderOpenGLProcessor.jstatic_instance())
}

EnableFacesShaderOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
}
JR.defineMethod(EnableFacesShaderOpenGLProcessor.jclass, "jm_process_2", EnableFacesShaderOpenGLProcessor.jvm_process_2)



