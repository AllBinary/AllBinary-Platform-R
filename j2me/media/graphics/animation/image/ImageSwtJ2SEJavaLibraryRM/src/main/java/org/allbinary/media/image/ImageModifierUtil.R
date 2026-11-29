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
    list(logUtil = NULL, imageCopyUtil = NULL, features = NULL), FALSE)
ImageModifierUtil.jcell_instance <- NULL
ImageModifierUtil.jclinitDone <- FALSE
ImageModifierUtil.jclinit <- function() {
    if (!ImageModifierUtil.jclinitDone) {
        ImageModifierUtil.jclinitDone <<- TRUE
        ImageModifierUtil.jcell_instance <<- ImageModifierUtil.jnew_0()
    }
    invisible(NULL)
}
ImageModifierUtil.jstatic_instance <- function() { ImageModifierUtil.jclinit(); ImageModifierUtil.jcell_instance }
ImageModifierUtil.jsetstatic_instance <- function(jvalue) { ImageModifierUtil.jclinit(); ImageModifierUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageModifierUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$imageCopyUtil <- ImageCopyUtil.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    invisible(NULL)
}
ImageModifierUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageModifierUtil.jfields(this)
    invisible(this)
}
ImageModifierUtil.jnew_0 <- function() { this <- JR.newObject(ImageModifierUtil.jclass); ImageModifierUtil.jinit_0(this); this }

ImageModifierUtil.jm_getInstanceOrCreate_0 <- function() {
        return(ImageModifierUtil.jstatic_instance())
}

ImageModifierUtil.jvm_setBasicColorP_1 <- function(this, basicColor) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setBasicColorP_1", ImageModifierUtil.jvm_setBasicColorP_1)

ImageModifierUtil.jvm_setColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
        newBufferedImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        } else {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        }
        r <- JR.get(basicColor, "red")
        g <- JR.get(basicColor, "green")
        b <- JR.get(basicColor, "blue")
        width <- JR.send(image, "jm_getWidth_0")
        height <- JR.send(image, "jm_getHeight_0")
        imageData <- JR.send(newBufferedImage, "jm_getImageData_0")
        if (JR.get(imageData, "depth") == 24) {
            rx <- 0
            gx <- 0
            bx <- 0
            index3 <- 0
            {
                index <- 0
                while (index < width) {
                {
                    index2 <- 0
                    while (index2 < height) {
                    index3 <- JR.i32((JR.imul(index2, JR.get(imageData, "bytesPerLine"))) + (JR.imul(index, 4)))
                    rx <- JR.shl((JR.band(JR.aget(JR.get(imageData, "data"), index3), 0xFF)), 16)
                    gx <- JR.shl((JR.band(JR.aget(JR.get(imageData, "data"), JR.i32(index3 + 1)), 0xFF)), 8)
                    bx <- (JR.band(JR.aget(JR.get(imageData, "data"), JR.i32(index3 + 2)), 0xFF))
                    if (rx != 0 || gx != 0 || bx != 0) {
                        JR.aset(JR.get(imageData, "data"), index3, JR.i8(r))
                        JR.aset(JR.get(imageData, "data"), JR.i32(index3 + 1), JR.i8(g))
                        JR.aset(JR.get(imageData, "data"), JR.i32(index3 + 2), JR.i8(b))
                    }
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setColor_4", ImageModifierUtil.jvm_setColor_4)

ImageModifierUtil.jvm_changeColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
        if (JR.send(this$features, "jm_isFeature_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            if (JR.send(image, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(image)
                JR.set(openGLESImage, "imageProcessor", ModifierOpenGLESImageProcessor.jm_getInstance_0())
                JR.set(JR.get(openGLESImage, "openGLESImageProperties"), "redf", JR.send(basicColor, "jm_getRedComponent_0"))
                JR.set(JR.get(openGLESImage, "openGLESImageProperties"), "greenf", JR.send(basicColor, "jm_getGreenComponent_0"))
                JR.set(JR.get(openGLESImage, "openGLESImageProperties"), "bluef", JR.send(basicColor, "jm_getBlueComponent_0"))
                return(invisible(NULL))
            }
        }
        newBufferedImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        } else {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        }
        MAX <- 255
        r <- (JR.get(basicColor, "red")) / MAX
        g <- (JR.get(basicColor, "green")) / MAX
        b <- (JR.get(basicColor, "blue")) / MAX
        rx <- 0
        gx <- 0
        bx <- 0
        imageData <- JR.send(newBufferedImage, "jm_getImageData_0")
        if (JR.get(imageData, "depth") == 24) {
            size <- JR.alength(JR.get(imageData, "data"))
            {
                index <- 0
                while (index < size) {
                rx <- JR.shl((JR.band(JR.aget(JR.get(imageData, "data"), index), 0xFF)), 16)
                gx <- JR.shl((JR.band(JR.aget(JR.get(imageData, "data"), JR.i32(index + 1)), 0xFF)), 8)
                bx <- (JR.band(JR.aget(JR.get(imageData, "data"), JR.i32(index + 2)), 0xFF))
                rx <- JR.d2i(rx * r)
                gx <- JR.d2i(gx * g)
                bx <- JR.d2i(bx * b)
                JR.aset(JR.get(imageData, "data"), index, JR.i8(rx))
                JR.aset(JR.get(imageData, "data"), JR.i32(index + 1), JR.i8(gx))
                JR.aset(JR.get(imageData, "data"), JR.i32(index + 2), JR.i8(bx))
                    index <- JR.i32(index + (4))
                }
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_changeColor_4", ImageModifierUtil.jvm_changeColor_4)

ImageModifierUtil.jvm_setAlpha_4 <- function(this, unusedOriginalImage, image, imageIndex, alphaInt) {
        if (JR.send(this$features, "jm_isFeature_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            if (JR.send(image, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(image)
                JR.set(openGLESImage, "imageProcessor", ModifierOpenGLESImageProcessor.jm_getInstance_0())
                JR.set(JR.get(openGLESImage, "openGLESImageProperties"), "alphaf", (alphaInt) / 255)
                return(invisible(NULL))
            }
        }
        JR.send(this, "jm_setAlphaSWT_2", image, alphaInt)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha_4", ImageModifierUtil.jvm_setAlpha_4)

ImageModifierUtil.jvm_setAlphaSWT_2 <- function(this, image, alphaInt) {
        alpha <- JR.i8(alphaInt)
        newBufferedImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        } else {
            swtImage <- image
            newBufferedImage <- JR.send(swtImage, "jm_getImage_0")
        }
        JR.set(JR.send(newBufferedImage, "jm_getImageData_0"), "alpha", alpha)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlphaSWT_2", ImageModifierUtil.jvm_setAlphaSWT_2)

ImageModifierUtil.jvm_getImageArray_1 <- function(this, originalImageArray) {
        jcaught1 <- tryCatch({
            newImageArray <- JR.newArray(NULL, JR.alength(originalImageArray))
            size <- JR.alength(newImageArray)
            originalImage <- NULL
            {
                index <- 0
                while (index < size) {
                originalImage <- JR.aget(originalImageArray, index)
                image <- JR.send(this$imageCopyUtil, "jm_createImage_1", originalImage)
                JR.aset(newImageArray, index, image)
                    index <- JR.i32(index + 1)
                }
            }
            return(newImageArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, "getImageArray", e)
            return(originalImageArray)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_getImageArray_1", ImageModifierUtil.jvm_getImageArray_1)

ImageModifierUtil.jvm_handleImage_3 <- function(this, imageArray, index, image) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_handleImage_3", ImageModifierUtil.jvm_handleImage_3)

ImageModifierUtil.jvm_reset_0 <- function(this) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_reset_0", ImageModifierUtil.jvm_reset_0)



