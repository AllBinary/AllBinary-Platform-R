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

ImageUtil.jclass <- JR.newClass("ImageUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, commonSeps = NULL, IIOIMAGE_POOL_NAME = NULL, CREATE_BUFFERED_IMAGE = NULL), FALSE)
ImageUtil.jcell_instance <- NULL
ImageUtil.jclinitDone <- FALSE
ImageUtil.jclinit <- function() {
    if (!ImageUtil.jclinitDone) {
        ImageUtil.jclinitDone <<- TRUE
        ImageUtil.jcell_instance <<- ImageUtil.jnew_0()
    }
    invisible(NULL)
}
ImageUtil.jstatic_instance <- function() { ImageUtil.jclinit(); ImageUtil.jcell_instance }
ImageUtil.jsetstatic_instance <- function(jvalue) { ImageUtil.jclinit(); ImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$IIOIMAGE_POOL_NAME <- "IIOIMAGE_POOL_NAME"
    this$CREATE_BUFFERED_IMAGE <- "createBufferedImage"
    invisible(NULL)
}

ImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageUtil.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
ImageUtil.jnew_0 <- function() { this <- JR.newObject(ImageUtil.jclass); ImageUtil.jinit_0(this); this }

ImageUtil.jm_getInstance_0 <- function() {
        return(ImageUtil.jstatic_instance())
}

ImageUtil.jvm_create_2 <- function(this, width, height) {
        display <- JR.send(BareMain.jstatic_shell(), "jm_getDisplay_0")
        return(Image.jnew_3(display, width, height))
}
JR.defineMethod(ImageUtil.jclass, "jm_create_2", ImageUtil.jvm_create_2)

ImageUtil.jvm_createBufferedImage_3 <- function(this, bufferedImageArray, percent, scale) {
        size <- JR.alength(bufferedImageArray)
        scaledBufferedImageArray <- JR.newArray(NULL, size)
        bufferedImage <- NULL
        imageData <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            imageData <- JR.send(bufferedImage, "jm_getImageData_0")
            newWidth <- (JR.idiv(JR.imul(JR.get(imageData, "width"), percent), 100))
            newHeight <- (JR.idiv(JR.imul(JR.get(imageData, "height"), percent), 100))
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage5_4", bufferedImage, newWidth, newHeight, scale))
                index <- JR.i32(index + 1)
            }
        }
        return(scaledBufferedImageArray)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage_3", ImageUtil.jvm_createBufferedImage_3)

ImageUtil.jvm_createBufferedImage2_3 <- function(this, bufferedImageArray, percent, scale) {
        size <- JR.alength(bufferedImageArray)
        scaledBufferedImageArray <- JR.newArray(NULL, size)
        bufferedImage <- NULL
        imageData <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            imageData <- JR.send(bufferedImage, "jm_getImageData_0")
            newWidth <- JR.d2i((JR.get(imageData, "width") * percent))
            newHeight <- JR.d2i((JR.get(imageData, "height") * percent))
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage5_4", bufferedImage, newWidth, newHeight, scale))
                index <- JR.i32(index + 1)
            }
        }
        return(scaledBufferedImageArray)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage2_3", ImageUtil.jvm_createBufferedImage2_3)

ImageUtil.jvm_createBufferedImage3_4 <- function(this, bufferedImageArray, width, height, scale) {
        size <- JR.alength(bufferedImageArray)
        scaledBufferedImageArray <- JR.newArray(NULL, size)
        {
            index <- 0
            while (index < size) {
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage5_4", JR.aget(bufferedImageArray, index), width, height, scale))
                index <- JR.i32(index + 1)
            }
        }
        return(scaledBufferedImageArray)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage3_4", ImageUtil.jvm_createBufferedImage3_4)

ImageUtil.jvm_createBufferedImage4_3 <- function(this, bufferedImage, newWidth, newHeight) {
        return(JR.send(this, "jm_createBufferedImage5_4", bufferedImage, newWidth, newHeight, TRUE))
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage4_3", ImageUtil.jvm_createBufferedImage4_3)

ImageUtil.jvm_createBufferedImage5_4 <- function(this, bufferedImage, newWidth, newHeight, scale) {
        return(JR.send(this, "jm_createBufferedImage6_5", bufferedImage, newWidth, newHeight, scale, FALSE))
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage5_4", ImageUtil.jvm_createBufferedImage5_4)

ImageUtil.jvm_createBufferedImage6_5 <- function(this, bufferedImage, newWidth, newHeight, scale, allowTranslate) {
        imageData <- JR.send(bufferedImage, "jm_getImageData_0")
        width <- JR.get(imageData, "width")
        height <- JR.get(imageData, "height")
        d_newWidth <- newWidth
        d_newHeight <- newHeight
        widthRatio <- d_newWidth / width
        heightRatio <- d_newHeight / height
        ratioX <- 1.0
        ratioY <- 1.0
        if (scale) {
            ratioX <- widthRatio
            ratioY <- heightRatio
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_appendfloat_1", width), "jm_append_1", JR.get(this$commonSeps, "FORWARD_SLASH")), "jm_appendfloat_1", height), "jm_append_1", JR.get(this$commonSeps, "COLON")), "jm_appendint_1", newWidth), "jm_append_1", JR.get(this$commonSeps, "FORWARD_SLASH")), "jm_appendint_1", newHeight), "jm_append_1", JR.get(this$commonSeps, "COLON")), "jm_appendfloat_1", widthRatio), "jm_append_1", JR.get(this$commonSeps, "FORWARD_SLASH")), "jm_appendfloat_1", heightRatio)), this, this$CREATE_BUFFERED_IMAGE)
        dx <- 0
        dy <- 0
        if (!scale && allowTranslate) {
            dx <- (newWidth - width) / 2
            dy <- (newHeight - height) / 2
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Translate dx: "), "jm_appendfloat_1", dx), "jm_append_1", " dy: "), "jm_appendfloat_1", dy)), this, this$CREATE_BUFFERED_IMAGE)
        }
        newBufferedImage <- Image.jnew_3(JR.send(BareMain.jstatic_shell(), "jm_getDisplay_0"), newWidth, newHeight)
        gc <- GC.jnew_1(newBufferedImage)
        affineTransform <- Transform.jnew_1(JR.send(gc, "jm_getDevice_0"))
        JR.send(affineTransform, "jm_scale_2", ratioX, ratioY)
        JR.send(affineTransform, "jm_translate_2", dx, dy)
        JR.send(gc, "jm_setTransform_1", affineTransform)
        JR.send(gc, "jm_setAntialias_1", SWT.jstatic_ON())
        JR.send(gc, "jm_setInterpolation_1", SWT.jstatic_HIGH())
        JR.send(gc, "jm_drawImage_9", bufferedImage, 0, 0, JR.get(JR.send(bufferedImage, "jm_getBounds_0"), "width"), JR.get(JR.send(bufferedImage, "jm_getBounds_0"), "height"), 0, 0, newWidth, newHeight)
        JR.send(gc, "jm_dispose_0")
        return(newBufferedImage)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage6_5", ImageUtil.jvm_createBufferedImage6_5)

ImageUtil.jvm_drawTransformedImage_6 <- function(this, image, parent, dx, dy, width, height) {
        imageCanvas <- Canvas.jnew_2(parent, SWT.jstatic_NONE())
        JR.send(imageCanvas, "jm_addPaintListener_1", local({
            jaclass <- JR.newClass("ImageUtil$Anonymous", function() JObject.jclass, function() list(PaintListener.jclass), list(), FALSE)
            JR.defineMethod(jaclass, "jm_paintControl_1", function(this, event) {
                gc <- JR.get(event, "gc")
                affineTransform <- Transform.jnew_1(JR.send(gc, "jm_getDevice_0"))
                JR.send(affineTransform, "jm_translate_2", dx, dy)
                JR.send(gc, "jm_setAntialias_1", SWT.jstatic_ON())
                JR.send(gc, "jm_setInterpolation_1", SWT.jstatic_HIGH())
                JR.send(gc, "jm_drawImage_9", image, 0, 0, JR.get(JR.send(image, "jm_getBounds_0"), "width"), JR.get(JR.send(image, "jm_getBounds_0"), "height"), 0, 0, width, height)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            jself
        }))
        return(imageCanvas)
}
JR.defineMethod(ImageUtil.jclass, "jm_drawTransformedImage_6", ImageUtil.jvm_drawTransformedImage_6)

ImageUtil.jvm_toString_1 <- function(this, bufferedImage) {
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        imageData <- JR.send(bufferedImage, "jm_getImageData_0")
        JR.send(stringBuffer, "jm_append_1", " org.eclipse.swt.graphics.Image: ")
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.get(imageData, "width"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.get(imageData, "height"))
        JR.send(stringBuffer, "jm_append_1", " Type: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.get(imageData, "type"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageUtil.jclass, "jm_toString_1", ImageUtil.jvm_toString_1)



