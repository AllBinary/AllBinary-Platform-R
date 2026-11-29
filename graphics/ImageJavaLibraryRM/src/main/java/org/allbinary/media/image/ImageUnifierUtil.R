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

ImageUnifierUtil.jclass <- JR.newClass("ImageUnifierUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, imageUtil = NULL), FALSE)
ImageUnifierUtil.jcell_instance <- NULL
ImageUnifierUtil.jclinitDone <- FALSE
ImageUnifierUtil.jclinit <- function() {
    if (!ImageUnifierUtil.jclinitDone) {
        ImageUnifierUtil.jclinitDone <<- TRUE
        ImageUnifierUtil.jcell_instance <<- ImageUnifierUtil.jnew_0()
    }
    invisible(NULL)
}
ImageUnifierUtil.jstatic_instance <- function() { ImageUnifierUtil.jclinit(); ImageUnifierUtil.jcell_instance }
ImageUnifierUtil.jsetstatic_instance <- function(jvalue) { ImageUnifierUtil.jclinit(); ImageUnifierUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageUnifierUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageUnifierUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageUnifierUtil.jfields(this)
    invisible(this)
}
ImageUnifierUtil.jnew_0 <- function() { this <- JR.newObject(ImageUnifierUtil.jclass); ImageUnifierUtil.jinit_0(this); this }

ImageUnifierUtil.jm_getInstance_0 <- function() {
        return(ImageUnifierUtil.jstatic_instance())
}

ImageUnifierUtil.jvm_getDefaultConfiguration_0 <- function(this) {
        ge <- GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0()
        gd <- JR.send(ge, "jm_getDefaultScreenDevice_0")
        return(JR.send(gd, "jm_getDefaultConfiguration_0"))
}
JR.defineMethod(ImageUnifierUtil.jclass, "jm_getDefaultConfiguration_0", ImageUnifierUtil.jvm_getDefaultConfiguration_0)

ImageUnifierUtil.jvm_getImage_2 <- function(this, bufferedImageArray, imageUnifierProperties) {
        newBufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.send(imageUnifierProperties, "jm_getWidth_0"), JR.send(imageUnifierProperties, "jm_getHeight_0"))
        commonLabels <- CommonLabels.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Setting Image - ", JR.str(JR.get(commonLabels, "WIDTH_LABEL")))), JR.str(JR.send(newBufferedImage, "jm_getWidth_0")))), JR.str(JR.get(commonLabels, "HEIGHT_LABEL")))), JR.str(JR.send(newBufferedImage, "jm_getHeight_0"))), this, "getImage")
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        columnIndex <- 0
        rowIndex <- 0
        {
            index <- 0
            while (index < JR.alength(bufferedImageArray)) {
            x <- JR.imul(JR.send(JR.send(JR.send(imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getWidth_0"), "jm_intValue_0"), { jvalue <- columnIndex; columnIndex <- JR.i32(jvalue + 1); jvalue })
            y <- JR.imul(JR.send(JR.send(JR.send(imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getHeight_0"), "jm_intValue_0"), rowIndex)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Adding Image: ", JR.str(index))), " x: ")), JR.str(x))), " y: ")), JR.str(y)), this, "getImage")
            JR.send(g, "jm_drawImage_6", JR.aget(bufferedImageArray, index), x, y, JR.send(JR.send(JR.send(imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getWidth_0"), "jm_intValue_0"), JR.send(JR.send(JR.send(imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getHeight_0"), "jm_intValue_0"), NULL)
            totalColumnsMinusOne <- (JR.i32(JR.send(JR.send(imageUnifierProperties, "jm_getColumns_0"), "jm_intValue_0") - 1))
            if (columnIndex > totalColumnsMinusOne) {
                rowIndex <- JR.i32(rowIndex + 1)
                columnIndex <- 0
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(g, "jm_dispose_0")
        return(newBufferedImage)
}
JR.defineMethod(ImageUnifierUtil.jclass, "jm_getImage_2", ImageUnifierUtil.jvm_getImage_2)



