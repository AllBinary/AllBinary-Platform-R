#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.media.image

AndroidImageUtil.jclass <- JR.newClass("AndroidImageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AndroidImageUtil.jcell_instance <- NULL
AndroidImageUtil.jclinitDone <- FALSE
AndroidImageUtil.jclinit <- function() {
    if (!AndroidImageUtil.jclinitDone) {
        AndroidImageUtil.jclinitDone <<- TRUE
        AndroidImageUtil.jcell_instance <<- AndroidImageUtil.jnew_0()
    }
    invisible(NULL)
}
AndroidImageUtil.jstatic_instance <- function() { AndroidImageUtil.jclinit(); AndroidImageUtil.jcell_instance }
AndroidImageUtil.jsetstatic_instance <- function(jvalue) { AndroidImageUtil.jclinit(); AndroidImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidImageUtil.jfields <- function(this) {
    invisible(NULL)
}
AndroidImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidImageUtil.jfields(this)
    invisible(this)
}
AndroidImageUtil.jnew_0 <- function() { this <- JR.newObject(AndroidImageUtil.jclass); AndroidImageUtil.jinit_0(this); this }

AndroidImageUtil.jm_getInstance_0 <- function() {
        return(AndroidImageUtil.jstatic_instance())
}

AndroidImageUtil.jvm_paintBitmap_3 <- function(this, bitmap, originalBitmap, paint) {
        JR.send(bitmap, "jm_eraseColor_1", Color.jstatic_TRANSPARENT())
        canvas <- Canvas.jnew_0()
        JR.send(canvas, "jm_setBitmap_1", bitmap)
        JR.send(canvas, "jm_drawBitmap_4", originalBitmap, 0.0, 0.0, paint)
}
JR.defineMethod(AndroidImageUtil.jclass, "jm_paintBitmap_3", AndroidImageUtil.jvm_paintBitmap_3)

AndroidImageUtil.jvm_paint_3 <- function(this, image, originalImage, paint) {
        androidImage <- image
        JR.send(JR.send(androidImage, "jm_getBitmap_0"), "jm_eraseColor_1", Color.jstatic_TRANSPARENT())
        canvas <- JR.send(androidImage, "jm_getCanvas_0")
        originalAndroidImage <- originalImage
        JR.send(canvas, "jm_drawBitmap_4", JR.send(originalAndroidImage, "jm_getBitmap_0"), 0.0, 0.0, paint)
}
JR.defineMethod(AndroidImageUtil.jclass, "jm_paint_3", AndroidImageUtil.jvm_paint_3)

AndroidImageUtil.jvm_rotate_4 <- function(this, image, originalImage, matrix, paint) {
        androidImage <- image
        JR.send(JR.send(androidImage, "jm_getBitmap_0"), "jm_eraseColor_1", Color.jstatic_TRANSPARENT())
        canvas <- JR.send(androidImage, "jm_getCanvas_0")
        JR.send(canvas, "jm_concat_1", matrix)
        originalAndroidImage <- originalImage
        JR.send(canvas, "jm_drawBitmap_4", JR.send(originalAndroidImage, "jm_getBitmap_0"), 0.0, 0.0, paint)
}
JR.defineMethod(AndroidImageUtil.jclass, "jm_rotate_4", AndroidImageUtil.jvm_rotate_4)



