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
    list(commonStrings = NULL, commonSeps = NULL, IIOIMAGE_POOL_NAME = NULL, CREATE_BUFFERED_IMAGE = NULL), FALSE)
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
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$IIOIMAGE_POOL_NAME <- "IIOIMAGE_POOL_NAME"
    this$CREATE_BUFFERED_IMAGE <- "createBufferedImage"
    invisible(NULL)
}

ImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageUtil.jfields(this)
    invisible(this)
}
ImageUtil.jnew_0 <- function() { this <- JR.newObject(ImageUtil.jclass); ImageUtil.jinit_0(this); this }

ImageUtil.jm_getInstance_0 <- function() {
        return(ImageUtil.jstatic_instance())
}

ImageUtil.jvm_getDefaultConfiguration_0 <- function(this) {
        ge <- GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0()
        gd <- JR.send(ge, "jm_getDefaultScreenDevice_0")
        return(JR.send(gd, "jm_getDefaultConfiguration_0"))
}
JR.defineMethod(ImageUtil.jclass, "jm_getDefaultConfiguration_0", ImageUtil.jvm_getDefaultConfiguration_0)

ImageUtil.jvm_create_2 <- function(this, width, height) {
        graphicsConfiguration <- JR.send(this, "jm_getDefaultConfiguration_0")
        return(JR.send(graphicsConfiguration, "jm_createCompatibleImage_3", width, height, Transparency.jstatic_TRANSLUCENT()))
}
JR.defineMethod(ImageUtil.jclass, "jm_create_2", ImageUtil.jvm_create_2)

ImageUtil.jvm_createBufferedImageForResize_3 <- function(this, bufferedImageArray, percent, scale) {
        size <- JR.alength(bufferedImageArray)
        scaledBufferedImageArray <- JR.newArray(NULL, size)
        bufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            newWidth <- (JR.idiv(JR.imul(JR.send(bufferedImage, "jm_getWidth_0"), percent), 100))
            newHeight <- (JR.idiv(JR.imul(JR.send(bufferedImage, "jm_getHeight_0"), percent), 100))
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage_4", bufferedImage, newWidth, newHeight, scale))
                index <- JR.i32(index + 1)
            }
        }
        return(scaledBufferedImageArray)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImageForResize_3", ImageUtil.jvm_createBufferedImageForResize_3)

ImageUtil.jvm_createBufferedImage2_3 <- function(this, bufferedImageArray, percent, scale) {
        size <- JR.alength(bufferedImageArray)
        scaledBufferedImageArray <- JR.newArray(NULL, size)
        bufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            newWidth <- JR.d2i((JR.send(bufferedImage, "jm_getWidth_0") * percent))
            newHeight <- JR.d2i((JR.send(bufferedImage, "jm_getHeight_0") * percent))
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage_4", bufferedImage, newWidth, newHeight, scale))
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
            JR.aset(scaledBufferedImageArray, index, JR.send(this, "jm_createBufferedImage_4", JR.aget(bufferedImageArray, index), width, height, scale))
                index <- JR.i32(index + 1)
            }
        }
        return(scaledBufferedImageArray)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage3_4", ImageUtil.jvm_createBufferedImage3_4)

ImageUtil.jvm_createBufferedImageForSave_3 <- function(this, bufferedImage, newWidth, newHeight) {
        return(JR.send(this, "jm_createBufferedImage_4", bufferedImage, newWidth, newHeight, TRUE))
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImageForSave_3", ImageUtil.jvm_createBufferedImageForSave_3)

ImageUtil.jvm_createBufferedImage_4 <- function(this, bufferedImage, newWidth, newHeight, scale) {
        return(JR.send(this, "jm_createBufferedImageAllowTranslate_5", bufferedImage, newWidth, newHeight, scale, FALSE))
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImage_4", ImageUtil.jvm_createBufferedImage_4)

ImageUtil.jvm_createBufferedImageAllowTranslate_5 <- function(this, bufferedImage, newWidth, newHeight, scale, allowTranslate) {
        width <- JR.send(bufferedImage, "jm_getWidth_0")
        height <- JR.send(bufferedImage, "jm_getHeight_0")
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
        affineTransform <- AffineTransform.jm_getScaleInstance_2(ratioX, ratioY)
        if (!scale && allowTranslate) {
            dx <- (newWidth - width) / 2
            dy <- (newHeight - height) / 2
            JR.send(affineTransform, "jm_translate_2", dx, dy)
        }
        newBufferedImage <- BufferedImage.jnew_3(newWidth, newHeight, BufferedImage.jstatic_TYPE_INT_ARGB_PRE())
        graphics <- JR.send(newBufferedImage, "jm_createGraphics_0")
        JR.send(graphics, "jm_drawRenderedImage_2", bufferedImage, affineTransform)
        return(newBufferedImage)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImageAllowTranslate_5", ImageUtil.jvm_createBufferedImageAllowTranslate_5)

ImageUtil.jvm_createBufferedImageWithLargerCanvas_3 <- function(this, bufferedImage, newWidth, newHeight) {
        width <- JR.send(bufferedImage, "jm_getWidth_0")
        height <- JR.send(bufferedImage, "jm_getHeight_0")
        d_newWidth <- newWidth
        d_newHeight <- newHeight
        widthRatio <- d_newWidth / width
        heightRatio <- d_newHeight / height
        dx2 <- JR.d2i((newWidth - width))
        dy2 <- JR.d2i((newHeight - height))
        dx <- JR.idiv(dx2, 2)
        dy <- JR.idiv(dy2, 2)
        dx4 <- JR.idiv(dx2, 4)
        dy4 <- JR.idiv(dy2, 4)
        newBufferedImage <- BufferedImage.jnew_3(newWidth, newHeight, BufferedImage.jstatic_TYPE_INT_ARGB_PRE())
        graphics <- JR.send(newBufferedImage, "jm_createGraphics_0")
        JR.send(graphics, "jm_drawImage_4", bufferedImage, dx4, dy4, NULL)
        return(newBufferedImage)
}
JR.defineMethod(ImageUtil.jclass, "jm_createBufferedImageWithLargerCanvas_3", ImageUtil.jvm_createBufferedImageWithLargerCanvas_3)

ImageUtil.jvm_convertToBufferedImage_1 <- function(this, toolkitImage) {
        if (is.null(toolkitImage)) {
            return(NULL)
        }
        bufferedImage <- BufferedImage.jnew_3(JR.send(toolkitImage, "jm_getWidth_1", NULL), JR.send(toolkitImage, "jm_getHeight_1", NULL), BufferedImage.jstatic_TYPE_INT_ARGB())
        g2d <- JR.send(bufferedImage, "jm_createGraphics_0")
        JR.send(g2d, "jm_drawImage_4", toolkitImage, 0, 0, NULL)
        JR.send(g2d, "jm_dispose_0")
        return(bufferedImage)
}
JR.defineMethod(ImageUtil.jclass, "jm_convertToBufferedImage_1", ImageUtil.jvm_convertToBufferedImage_1)

ImageUtil.jvm_getBufferedImage_1 <- function(this, image) {
        bufferedImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            j2seImage <- image
            bufferedImage <- JR.send(j2seImage, "jm_getImage_0")
        } else {
            j2seImage <- image
            bufferedImage <- JR.send(j2seImage, "jm_getImage_0")
        }
        return(bufferedImage)
}
JR.defineMethod(ImageUtil.jclass, "jm_getBufferedImage_1", ImageUtil.jvm_getBufferedImage_1)

ImageUtil.jvm_toString_1 <- function(this, bufferedImage) {
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", " BufferedImage -")
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(bufferedImage, "jm_getWidth_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(bufferedImage, "jm_getHeight_0"))
        JR.send(stringBuffer, "jm_append_1", " Type: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(bufferedImage, "jm_getType_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageUtil.jclass, "jm_toString_1", ImageUtil.jvm_toString_1)



