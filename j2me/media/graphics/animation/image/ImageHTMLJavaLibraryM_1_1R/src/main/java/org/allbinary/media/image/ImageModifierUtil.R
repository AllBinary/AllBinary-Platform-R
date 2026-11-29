# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ImageModifierUtil.jclass <- JR.newClass("ImageModifierUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, resourceCallbackStrings = NULL, alphaArray = NULL), FALSE)
ImageModifierUtil.jclinitDone <- FALSE
ImageModifierUtil.jclinit <- function() {
    if (!ImageModifierUtil.jclinitDone) {
        ImageModifierUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageModifierUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$resourceCallbackStrings <- ResourceCallbackStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}
ImageModifierUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageModifierUtil.jfields(this)
    invisible(this)
}
ImageModifierUtil.jnew_0 <- function() { this <- JR.newObject(ImageModifierUtil.jclass); ImageModifierUtil.jinit_0(this); this }

ImageModifierUtil.jm_getInstanceOrCreate_0 <- function() {
        return(ImageModifierUtil.jnew_0())
}

ImageModifierUtil.jvm_setColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setColor_4", ImageModifierUtil.jvm_setColor_4)

ImageModifierUtil.jvm_changeColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_changeColor_4", ImageModifierUtil.jvm_changeColor_4)

ImageModifierUtil.jvm_setAlpha_4 <- function(this, originalImage, image, imageIndex, alpha) {
        alphaF <- alpha
        alphaFloat <- alphaF / 255
        JR.send(this, "jm_setAlphaF_4", originalImage, image, imageIndex, alphaFloat)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha_4", ImageModifierUtil.jvm_setAlpha_4)

ImageModifierUtil.jvm_setAlphaF_4 <- function(this, originalImage, image, imageIndex, alpha) {
        if (JR.aget(this$alphaArray, imageIndex)) {
            JR.aset(this$alphaArray, imageIndex, FALSE)
            JR.send(this, "jm_setAlpha2_4", originalImage, image, imageIndex, alpha)
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlphaF_4", ImageModifierUtil.jvm_setAlphaF_4)

ImageModifierUtil.jvm_setAlpha2_4 <- function(this, originalImage, image, imageIndex, alpha) {
        htmlImage <- image
        canvasImage <- JR.send(htmlImage, "jm_getImage_0")
        originalPlaynImage <- JR.send((originalImage), "jm_getImage_0")
        canvas <- JR.send(canvasImage, "jm_canvas_0")
        JR.send(canvas, "jm_clear_0")
        JR.send(canvas, "jm_setAlpha_1", alpha)
        JR.send(canvas, "jm_drawImage_3", originalPlaynImage, 0, 0)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha2_4", ImageModifierUtil.jvm_setAlpha2_4)

ImageModifierUtil.jvm_setAlpha3_2 <- function(this, image, alpha) {
        alphaF <- alpha
        alphaFloat <- alphaF / 255
        htmlImage <- image
        canvasImage <- JR.send(htmlImage, "jm_getImage_0")
        canvas <- JR.send(canvasImage, "jm_canvas_0")
        JR.send(canvas, "jm_setAlpha_1", alphaFloat)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha3_2", ImageModifierUtil.jvm_setAlpha3_2)

ImageModifierUtil.jvm_getImageArray_1 <- function(this, originalImageArray) {
        size <- JR.alength(originalImageArray)
        this$alphaArray <- JR.newArray(FALSE, size)
        imageArray <- JR.newArray(NULL, size)
        {
            index <- 0
            while (index < size) {
            JR.aset(imageArray, index, JR.aget(originalImageArray, index))
            JR.send(this, "jm_handleImage_3", imageArray, index, JR.aget(originalImageArray, index))
                index <- JR.i32(index + 1)
            }
        }
        return(imageArray)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_getImageArray_1", ImageModifierUtil.jvm_getImageArray_1)

ImageModifierUtil.jvm_handleImage_3 <- function(this, imageArray, index, image) {
        image3 <- JR.send((image), "jm_getImage_0")
        if (!is.null(image3)) {
            if (JR.send(image3, "jm_isReady_0") || JR.i32(JR.send(image3, "jm_width_0") + JR.send(image3, "jm_height_0")) <= 0 || JR.same(JR.send(image, "jm_getName_0"), JR.get(this$resourceCallbackStrings, "FROM_DATA"))) {
                JR.send(this, "jm_copy_4", imageArray, index, image, image3)
            } else {
                callback <- local({
                    jaclass <- JR.newClass("ImageModifierUtil$Anonymous", function() Callback.jclass, function() list(), list(), FALSE)
                    JR.defineMethod(jaclass, "jm_onSuccess_1", function(this, resource) {
                        logUtil <- LogUtil.jm_getInstance_0()
                        JR.send(logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(JR.get(this, "resourceCallbackStrings"), "DONE")), JR.str(JR.send(image, "jm_getName_0"))), this, JR.get(JR.get(this, "resourceCallbackStrings"), "HANDLE_IMAGE"))
                        JR.send(this, "jm_copy_4", imageArray, index, image, image3)
})
                    JR.defineMethod(jaclass, "jm_onFailure_1", function(this, e) {
                        logUtil <- LogUtil.jm_getInstance_0()
                        JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(JR.get(this, "commonStrings"), "EXCEPTION_LABEL")), "jm_append_1", JR.get(JR.get(this, "resourceCallbackStrings"), "ERROR")), "jm_append_1", JR.send(image, "jm_getName_0"))), this, JR.get(JR.get(this, "resourceCallbackStrings"), "HANDLE_IMAGE"))
})
                    jself <- JR.newObject(jaclass)
                    jself$.jouter <- this
                    Callback.jinit_0(jself)
                    jself
                })
                JR.send(image3, "jm_addCallback_1", callback)
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$resourceCallbackStrings, "NULL_")), JR.boolean(JR.send(image, "jm_isMutable_0"))), this, JR.get(this$resourceCallbackStrings, "HANDLE_IMAGE"))
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_handleImage_3", ImageModifierUtil.jvm_handleImage_3)

ImageModifierUtil.jvm_copy_4 <- function(this, imageArray, index, image, image3) {
        jcaught1 <- tryCatch({
            image2 <- Image.jm_createImageWH_2(JR.send(image3, "jm_width_0"), JR.send(image3, "jm_height_0"))
            graphics <- JR.send(image2, "jm_getGraphics_0")
            JR.send(graphics, "jm_drawImage_4", image, 0, 0, Anchor.jstatic_TOP_LEFT())
            JR.aset(imageArray, index, image2)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(JR.get(this$resourceCallbackStrings, "DONE"))), this, JR.get(this$resourceCallbackStrings, "HANDLE_IMAGE"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_copy_4", ImageModifierUtil.jvm_copy_4)

ImageModifierUtil.jvm_reset_0 <- function(this) {
        size <- JR.alength(this$alphaArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$alphaArray, index, TRUE)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_reset_0", ImageModifierUtil.jvm_reset_0)



