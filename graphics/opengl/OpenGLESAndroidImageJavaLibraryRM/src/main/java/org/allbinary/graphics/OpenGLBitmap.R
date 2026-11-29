# Generated Code Do Not Modify
# package org.allbinary.graphics

OpenGLBitmap.jclass <- JR.newClass("OpenGLBitmap", function() PlatformBitmapBase.jclass, function() list(),
    list(bitmap = NULL), FALSE)
OpenGLBitmap.jclinitDone <- FALSE
OpenGLBitmap.jclinit <- function() {
    if (!OpenGLBitmap.jclinitDone) {
        OpenGLBitmap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLBitmap.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

OpenGLBitmap.jinit_1 <- function(this, bitmap) {
    PlatformBitmapBase.jinit_0(this)
    OpenGLBitmap.jfields(this)
        this$bitmap <- bitmap
    invisible(this)
}
OpenGLBitmap.jnew_1 <- function(jp1) { this <- JR.newObject(OpenGLBitmap.jclass); OpenGLBitmap.jinit_1(this, jp1); this }

OpenGLBitmap.jvm_getPixels_7 <- function(this, pixels, offset, stride, x, y, width, height) {
        JR.send(this$bitmap, "jm_getPixels_7", pixels, offset, stride, x, y, width, height)
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getPixels_7", OpenGLBitmap.jvm_getPixels_7)

OpenGLBitmap.jvm_setPixels_7 <- function(this, pixels, offset, stride, x, y, width, height) {
        JR.send(this$bitmap, "jm_setPixels_7", pixels, offset, stride, x, y, width, height)
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_setPixels_7", OpenGLBitmap.jvm_setPixels_7)

OpenGLBitmap.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$bitmap, "jm_getWidth_0"))
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getWidth_0", OpenGLBitmap.jvm_getWidth_0)

OpenGLBitmap.jvm_getHeight_0 <- function(this) {
        return(JR.send(this$bitmap, "jm_getHeight_0"))
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getHeight_0", OpenGLBitmap.jvm_getHeight_0)

OpenGLBitmap.jvm_recycle_0 <- function(this) {
        JR.send(this$bitmap, "jm_recycle_0")
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_recycle_0", OpenGLBitmap.jvm_recycle_0)



