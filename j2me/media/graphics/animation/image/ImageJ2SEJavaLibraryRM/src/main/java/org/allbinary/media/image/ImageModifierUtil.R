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
    list(imageUtil = NULL, colorArray = NULL), FALSE)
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
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    this$colorArray <- JR.newArray(0, 1)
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
        newBufferedImage <- JR.send(this$imageUtil, "jm_getBufferedImage_1", image)
        r <- JR.get(basicColor, "red")
        g <- JR.get(basicColor, "green")
        b <- JR.get(basicColor, "blue")
        width <- JR.send(image, "jm_getWidth_0")
        height <- JR.send(image, "jm_getHeight_0")
        colorModel <- NULL
        dataElements <- NULL
        ax <- 0
        rx <- 0
        gx <- 0
        bx <- 0
        {
            index <- 0
            while (index < width) {
            {
                index2 <- 0
                while (index2 < height) {
                colorModel <- JR.send(newBufferedImage, "jm_getColorModel_0")
                dataElements <- JR.send(JR.send(newBufferedImage, "jm_getRaster_0"), "jm_getDataElements_3", index, index2, NULL)
                ax <- JR.send(colorModel, "jm_getAlpha_1", dataElements)
                rx <- JR.send(colorModel, "jm_getRed_1", dataElements)
                gx <- JR.send(colorModel, "jm_getGreen_1", dataElements)
                bx <- JR.send(colorModel, "jm_getBlue_1", dataElements)
                if (rx != 0 || gx != 0 || bx != 0) {
                    JR.send(newBufferedImage, "jm_setRGB_3", index, index2, JR.bor(JR.bor(JR.bor((JR.shl(ax, 24)), (JR.shl(r, 16))), (JR.shl(g, 8))), (b)))
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setColor_4", ImageModifierUtil.jvm_setColor_4)

ImageModifierUtil.jvm_changeColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
        newBufferedImage <- JR.send(this$imageUtil, "jm_getBufferedImage_1", image)
        MAX <- 255
        r <- (JR.get(basicColor, "red")) / MAX
        g <- (JR.get(basicColor, "green")) / MAX
        b <- (JR.get(basicColor, "blue")) / MAX
        width <- JR.send(image, "jm_getWidth_0")
        height <- JR.send(image, "jm_getHeight_0")
        colorModel <- NULL
        dataElements <- NULL
        ax <- 0
        rx <- 0
        gx <- 0
        bx <- 0
        {
            index <- 0
            while (index < width) {
            {
                index2 <- 0
                while (index2 < height) {
                colorModel <- JR.send(newBufferedImage, "jm_getColorModel_0")
                dataElements <- JR.send(JR.send(newBufferedImage, "jm_getRaster_0"), "jm_getDataElements_3", index, index2, NULL)
                ax <- JR.send(colorModel, "jm_getAlpha_1", dataElements)
                rx <- JR.send(colorModel, "jm_getRed_1", dataElements)
                gx <- JR.send(colorModel, "jm_getGreen_1", dataElements)
                bx <- JR.send(colorModel, "jm_getBlue_1", dataElements)
                rx <- JR.d2i(rx * r)
                gx <- JR.d2i(gx * g)
                bx <- JR.d2i(bx * b)
                JR.send(newBufferedImage, "jm_setRGB_3", index, index2, JR.bor(JR.bor(JR.bor((JR.shl(ax, 24)), (JR.shl(rx, 16))), (JR.shl(gx, 8))), (bx)))
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_changeColor_4", ImageModifierUtil.jvm_changeColor_4)

ImageModifierUtil.jvm_setAlpha_4 <- function(this, unusedOriginalImage, image, imageIndex, alphaInt) {
        alpha <- JR.i8(alphaInt)
        newBufferedImage <- JR.send(this$imageUtil, "jm_getBufferedImage_1", image)
        width <- JR.send(image, "jm_getWidth_0")
        height <- JR.send(image, "jm_getHeight_0")
        raster <- JR.send(newBufferedImage, "jm_getAlphaRaster_0")
        {
            index <- 0
            while (index < width) {
            {
                index2 <- 0
                while (index2 < height) {
                JR.send(raster, "jm_getPixel_3", index, index2, this$colorArray)
                JR.aset(this$colorArray, 0, JR.band(alpha, JR.aget(this$colorArray, 0)))
                JR.send(raster, "jm_setPixel_3", index, index2, this$colorArray)
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha_4", ImageModifierUtil.jvm_setAlpha_4)

ImageModifierUtil.jvm_getImageArray_1 <- function(this, originalImageArray) {
        jcaught1 <- tryCatch({
            newImageArray <- JR.newArray(NULL, JR.alength(originalImageArray))
            size <- JR.alength(newImageArray)
            originalImage <- NULL
            {
                index <- 0
                while (index < size) {
                originalImage <- JR.aget(originalImageArray, index)
                image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_createImageWH_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
                JR.send(JR.send(image, "jm_getGraphics_0"), "jm_drawImage_4", originalImage, 0, 0, Anchor.jstatic_TOP_LEFT())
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



