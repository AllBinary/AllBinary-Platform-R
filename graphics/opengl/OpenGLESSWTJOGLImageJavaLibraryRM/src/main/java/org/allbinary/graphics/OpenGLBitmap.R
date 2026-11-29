# Generated Code Do Not Modify
# package org.allbinary.graphics

OpenGLBitmap.jclass <- JR.newClass("OpenGLBitmap", function() PlatformBitmapBase.jclass, function() list(),
    list(image = NULL), FALSE)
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
        this$image <- bitmap
    invisible(this)
}
OpenGLBitmap.jnew_1 <- function(jp1) { this <- JR.newObject(OpenGLBitmap.jclass); OpenGLBitmap.jinit_1(this, jp1); this }

OpenGLBitmap.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getImage_0", OpenGLBitmap.jvm_getImage_0)

OpenGLBitmap.jvm_getDepth_0 <- function(this) {
        if (JR.send(this$image, "jm_isMutable_0")) {
            mutableImage <- this$image
            return(JR.send(mutableImage, "jm_getDepth_0"))
        } else {
            immutableImage <- this$image
            return(JR.send(immutableImage, "jm_getDepth_0"))
        }
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getDepth_0", OpenGLBitmap.jvm_getDepth_0)

OpenGLBitmap.jvm_getPixels_7 <- function(this, pixels, offset, stride, x, y, width, height) {
        if (JR.send(this$image, "jm_isMutable_0")) {
            mutableImage <- this$image
            JR.send(mutableImage, "jm_getRGB_7", pixels, offset, stride, x, y, width, height)
        } else {
            immutableImage <- this$image
            JR.send(immutableImage, "jm_getRGB_7", pixels, offset, stride, x, y, width, height)
        }
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getPixels_7", OpenGLBitmap.jvm_getPixels_7)

OpenGLBitmap.jvm_setPixels_7 <- function(this, pixels, offset, stride, x, y, width, height) {
        JR.send(this$image, "jm_setRGB2_7", pixels, offset, height, x, y, width, height)
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_setPixels_7", OpenGLBitmap.jvm_setPixels_7)

OpenGLBitmap.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$image, "jm_getWidth_0"))
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getWidth_0", OpenGLBitmap.jvm_getWidth_0)

OpenGLBitmap.jvm_getHeight_0 <- function(this) {
        return(JR.send(this$image, "jm_getHeight_0"))
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_getHeight_0", OpenGLBitmap.jvm_getHeight_0)

OpenGLBitmap.jvm_recycle_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(OpenGLBitmap.jclass, "jm_recycle_0", OpenGLBitmap.jvm_recycle_0)



