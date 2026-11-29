# Generated Code Do Not Modify
# package org.allbinary.graphics

OpenGLBitmapFactory.jclass <- JR.newClass("OpenGLBitmapFactory", function() PlatformBitmapBaseFactory.jclass, function() list(),
    list(ARGB_8888 = NULL), FALSE)
OpenGLBitmapFactory.jcell_instance <- NULL
OpenGLBitmapFactory.jclinitDone <- FALSE
OpenGLBitmapFactory.jclinit <- function() {
    if (!OpenGLBitmapFactory.jclinitDone) {
        OpenGLBitmapFactory.jclinitDone <<- TRUE
        OpenGLBitmapFactory.jcell_instance <<- OpenGLBitmapFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLBitmapFactory.jstatic_instance <- function() { OpenGLBitmapFactory.jclinit(); OpenGLBitmapFactory.jcell_instance }
OpenGLBitmapFactory.jsetstatic_instance <- function(jvalue) { OpenGLBitmapFactory.jclinit(); OpenGLBitmapFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLBitmapFactory.jfields <- function(this) {
    this$ARGB_8888 <- OpenGLBitmapConfig.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
    invisible(NULL)
}
OpenGLBitmapFactory.jinit_0 <- function(this) {
    PlatformBitmapBaseFactory.jinit_0(this)
    OpenGLBitmapFactory.jfields(this)
    invisible(this)
}
OpenGLBitmapFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLBitmapFactory.jclass); OpenGLBitmapFactory.jinit_0(this); this }

OpenGLBitmapFactory.jm_getInstance_0 <- function() {
        return(OpenGLBitmapFactory.jstatic_instance())
}

OpenGLBitmapFactory.jvm_createBitmap_3 <- function(this, width, height, config) {
        return(OpenGLBitmap.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")))
}
JR.defineMethod(OpenGLBitmapFactory.jclass, "jm_createBitmap_3", OpenGLBitmapFactory.jvm_createBitmap_3)

OpenGLBitmapFactory.jvm_decodeStream_1 <- function(this, inputStream) {
        return(OpenGLBitmap.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")))
}
JR.defineMethod(OpenGLBitmapFactory.jclass, "jm_decodeStream_1", OpenGLBitmapFactory.jvm_decodeStream_1)

OpenGLBitmapFactory.jvm_createBitmap_1 <- function(this, image) {
        return(OpenGLBitmap.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")))
}
JR.defineMethod(OpenGLBitmapFactory.jclass, "jm_createBitmap_1", OpenGLBitmapFactory.jvm_createBitmap_1)



