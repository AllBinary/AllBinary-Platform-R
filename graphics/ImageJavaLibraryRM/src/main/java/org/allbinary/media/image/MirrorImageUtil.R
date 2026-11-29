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

MirrorImageUtil.jclass <- JR.newClass("MirrorImageUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, imageUtil = NULL), FALSE)
MirrorImageUtil.jcell_instance <- NULL
MirrorImageUtil.jclinitDone <- FALSE
MirrorImageUtil.jclinit <- function() {
    if (!MirrorImageUtil.jclinitDone) {
        MirrorImageUtil.jclinitDone <<- TRUE
        MirrorImageUtil.jcell_instance <<- MirrorImageUtil.jnew_0()
    }
    invisible(NULL)
}
MirrorImageUtil.jstatic_instance <- function() { MirrorImageUtil.jclinit(); MirrorImageUtil.jcell_instance }
MirrorImageUtil.jsetstatic_instance <- function(jvalue) { MirrorImageUtil.jclinit(); MirrorImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MirrorImageUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    invisible(NULL)
}

MirrorImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MirrorImageUtil.jfields(this)
    invisible(this)
}
MirrorImageUtil.jnew_0 <- function() { this <- JR.newObject(MirrorImageUtil.jclass); MirrorImageUtil.jinit_0(this); this }

MirrorImageUtil.jm_getInstance_0 <- function() {
        return(MirrorImageUtil.jstatic_instance())
}

MirrorImageUtil.jvm_getImage_3 <- function(this, bufferedImage, verticle, horizontal) {
        JR.send(this$logUtil, "jm_putF_3", "Starting", this, "getImage")
        newBufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.send(bufferedImage, "jm_getWidth_1", NULL), JR.send(bufferedImage, "jm_getHeight_1", NULL))
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        if (verticle) {
            tx <- AffineTransform.jm_getScaleInstance_2(1, JR.i32(-1))
            JR.send(tx, "jm_translate_2", 0, JR.i32(-JR.send(bufferedImage, "jm_getHeight_1", NULL)))
            op <- AffineTransformOp.jnew_2(tx, AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR())
            bufferedImage <- JR.send(op, "jm_filter_2", bufferedImage, NULL)
        }
        if (horizontal) {
            tx <- AffineTransform.jm_getScaleInstance_2(JR.i32(-1), 1)
            JR.send(tx, "jm_translate_2", JR.i32(-JR.send(bufferedImage, "jm_getWidth_1", NULL)), 0)
            op <- AffineTransformOp.jnew_2(tx, AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR())
            bufferedImage <- JR.send(op, "jm_filter_2", bufferedImage, NULL)
        }
        JR.send(g, "jm_drawImage_6", bufferedImage, 0, 0, JR.send(bufferedImage, "jm_getWidth_1", NULL), JR.send(bufferedImage, "jm_getHeight_1", NULL), NULL)
        JR.send(g, "jm_dispose_0")
        return(newBufferedImage)
}
JR.defineMethod(MirrorImageUtil.jclass, "jm_getImage_3", MirrorImageUtil.jvm_getImage_3)

MirrorImageUtil.jvm_getImages_3 <- function(this, bufferedImage, verticle, horizontal) {
        width <- JR.send(bufferedImage, "jm_getWidth_0")
        height <- JR.send(bufferedImage, "jm_getHeight_0")
        cellHeight <- height
        cellWidth <- height
        numberOfFramesPerOrientation <- JR.idiv(width, cellWidth)
        numberOfFrames <- numberOfFramesPerOrientation
        if (verticle) {
            numberOfFrames <- JR.imul(numberOfFrames, (2))
        }
        if (horizontal) {
            numberOfFrames <- JR.imul(numberOfFrames, (2))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("numberOfFramesPerOrientation: ", JR.str(numberOfFramesPerOrientation))), " numberOfFrames: ")), JR.str(numberOfFrames)), this, "getImages")
        bufferedImageArray <- JR.newArray(NULL, numberOfFrames)
        y <- 0
        {
            index <- 0
            while (index < numberOfFramesPerOrientation) {
            x <- JR.imul(index, cellWidth)
            JR.aset(bufferedImageArray, index, JR.send(bufferedImage, "jm_getSubimage_4", x, y, cellWidth, cellHeight))
                index <- JR.i32(index + 1)
            }
        }
        {
            index <- 0
            while (index < numberOfFramesPerOrientation) {
            JR.aset(bufferedImageArray, JR.i32(index + numberOfFramesPerOrientation), JR.send(this, "jm_getImage_3", JR.aget(bufferedImageArray, index), verticle, horizontal))
                index <- JR.i32(index + 1)
            }
        }
        return(bufferedImageArray)
}
JR.defineMethod(MirrorImageUtil.jclass, "jm_getImages_3", MirrorImageUtil.jvm_getImages_3)



