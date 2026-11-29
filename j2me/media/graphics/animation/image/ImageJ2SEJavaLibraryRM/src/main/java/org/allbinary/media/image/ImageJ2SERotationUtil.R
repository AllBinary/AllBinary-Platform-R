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

ImageJ2SERotationUtil.jclass <- JR.newClass("ImageJ2SERotationUtil", function() JObject.jclass, function() list(),
    list(imageUtil = NULL, imageJ2SEUtil = NULL, TWO_PIE = 0), FALSE)
ImageJ2SERotationUtil.jcell_instance <- NULL
ImageJ2SERotationUtil.jclinitDone <- FALSE
ImageJ2SERotationUtil.jclinit <- function() {
    if (!ImageJ2SERotationUtil.jclinitDone) {
        ImageJ2SERotationUtil.jclinitDone <<- TRUE
        ImageJ2SERotationUtil.jcell_instance <<- ImageJ2SERotationUtil.jnew_0()
    }
    invisible(NULL)
}
ImageJ2SERotationUtil.jstatic_instance <- function() { ImageJ2SERotationUtil.jclinit(); ImageJ2SERotationUtil.jcell_instance }
ImageJ2SERotationUtil.jsetstatic_instance <- function(jvalue) { ImageJ2SERotationUtil.jclinit(); ImageJ2SERotationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageJ2SERotationUtil.jfields <- function(this) {
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    this$imageJ2SEUtil <- ImageJ2SEUtil.jm_getInstance_0()
    this$TWO_PIE <- 2 * Math.jstatic_PI()
    invisible(NULL)
}

ImageJ2SERotationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageJ2SERotationUtil.jfields(this)
    invisible(this)
}
ImageJ2SERotationUtil.jnew_0 <- function() { this <- JR.newObject(ImageJ2SERotationUtil.jclass); ImageJ2SERotationUtil.jinit_0(this); this }

ImageJ2SERotationUtil.jm_getInstance_0 <- function() {
        return(ImageJ2SERotationUtil.jstatic_instance())
}

ImageJ2SERotationUtil.jvm_getRotatedImage_2 <- function(this, bufferedImage, totalAngle) {
        return(JR.send(this, "jm_getRotatedImageRadians_2", bufferedImage, this$TWO_PIE * totalAngle / 360))
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_getRotatedImage_2", ImageJ2SERotationUtil.jvm_getRotatedImage_2)

ImageJ2SERotationUtil.jvm_getRotatedImageRadians_2 <- function(this, bufferedImage, radians) {
        newBufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.send(bufferedImage, "jm_getWidth_1", NULL), JR.send(bufferedImage, "jm_getHeight_1", NULL))
        return(JR.send(this, "jm_drawRotatedImageRadians_4", bufferedImage, newBufferedImage, JR.send(newBufferedImage, "jm_createGraphics_0"), radians))
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_getRotatedImageRadians_2", ImageJ2SERotationUtil.jvm_getRotatedImageRadians_2)

ImageJ2SERotationUtil.jvm_drawRotatedImageRadians_4 <- function(this, bufferedImage, newBufferedImage, g, radians) {
        JR.send(g, "jm_rotate_3", radians, JR.idiv(JR.send(newBufferedImage, "jm_getWidth_1", NULL), 2), JR.idiv(JR.send(newBufferedImage, "jm_getHeight_1", NULL), 2))
        JR.send(g, "jm_drawImage_6", bufferedImage, 0, 0, JR.send(bufferedImage, "jm_getWidth_1", NULL), JR.send(bufferedImage, "jm_getHeight_1", NULL), NULL)
        JR.send(g, "jm_dispose_0")
        return(newBufferedImage)
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_drawRotatedImageRadians_4", ImageJ2SERotationUtil.jvm_drawRotatedImageRadians_4)

ImageJ2SERotationUtil.jvm_rotateImage_3 <- function(this, bufferedImage, newBufferedImage, totalAngle) {
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        JR.send(g, "jm_setBackground_1", JR.get(this$imageJ2SEUtil, "TRANSPARENT_COLOR"))
        JR.send(g, "jm_clearRect_4", 0, 0, JR.send(newBufferedImage, "jm_getWidth_0"), JR.send(newBufferedImage, "jm_getHeight_0"))
        return(JR.send(this, "jm_drawRotatedImageRadians_4", bufferedImage, newBufferedImage, g, this$TWO_PIE * totalAngle / 360))
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_rotateImage_3", ImageJ2SERotationUtil.jvm_rotateImage_3)

ImageJ2SERotationUtil.jvm_createRotatedImage_3 <- function(this, bufferedImage, newBufferedImage, totalAngle) {
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        return(JR.send(this, "jm_drawRotatedImageRadians_4", bufferedImage, newBufferedImage, g, this$TWO_PIE * totalAngle / 360))
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_createRotatedImage_3", ImageJ2SERotationUtil.jvm_createRotatedImage_3)

ImageJ2SERotationUtil.jvm_getRotatedImages_3 <- function(this, bufferedImage, numberOfFrames, totalAngle) {
        bufferedImageArray <- JR.newArray(NULL, numberOfFrames)
        arc <- (this$TWO_PIE) * totalAngle / 360
        size <- JR.alength(bufferedImageArray)
        {
            index <- 0
            while (index < size) {
            radians <- (arc / size) * index
            JR.aset(bufferedImageArray, index, JR.send(this, "jm_getRotatedImageRadians_2", bufferedImage, radians))
                index <- JR.i32(index + 1)
            }
        }
        return(bufferedImageArray)
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_getRotatedImages_3", ImageJ2SERotationUtil.jvm_getRotatedImages_3)

ImageJ2SERotationUtil.jvm_createSpriteImage_1 <- function(this, bufferedImageArray) {
        columns <- 9
        rows <- 0
        size <- JR.alength(bufferedImageArray)
        if (size < columns) {
            columns <- size
        }
        rows <- (JR.idiv(size, columns))
        if (JR.irem(size, columns) != 0) {
            rows <- JR.i32(rows + 1)
        }
        firstBufferedImage <- JR.aget(bufferedImageArray, 0)
        bufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.imul(JR.send(firstBufferedImage, "jm_getWidth_1", NULL), columns), JR.imul(JR.send(firstBufferedImage, "jm_getHeight_1", NULL), rows))
        g <- JR.send(bufferedImage, "jm_createGraphics_0")
        columnIndex <- 0
        rowIndex <- 0
        nextBufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            if (JR.idiv(index, 9) != 0 && JR.irem(index, 9) == 0) {
                rowIndex <- JR.i32(rowIndex + 1)
                columnIndex <- 0
            }
            nextBufferedImage <- JR.aget(bufferedImageArray, index)
            JR.send(g, "jm_drawImage_6", nextBufferedImage, JR.imul(JR.send(nextBufferedImage, "jm_getWidth_1", NULL), columnIndex), JR.imul(JR.send(nextBufferedImage, "jm_getHeight_1", NULL), rowIndex), JR.send(nextBufferedImage, "jm_getWidth_1", NULL), JR.send(nextBufferedImage, "jm_getHeight_1", NULL), NULL)
            columnIndex <- JR.i32(columnIndex + 1)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(g, "jm_dispose_0")
        return(bufferedImage)
}
JR.defineMethod(ImageJ2SERotationUtil.jclass, "jm_createSpriteImage_1", ImageJ2SERotationUtil.jvm_createSpriteImage_1)



