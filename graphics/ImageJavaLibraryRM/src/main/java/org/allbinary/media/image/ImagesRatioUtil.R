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

ImagesRatioUtil.jclass <- JR.newClass("ImagesRatioUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, imageUtil = NULL), FALSE)
ImagesRatioUtil.jcell_instance <- NULL
ImagesRatioUtil.jclinitDone <- FALSE
ImagesRatioUtil.jclinit <- function() {
    if (!ImagesRatioUtil.jclinitDone) {
        ImagesRatioUtil.jclinitDone <<- TRUE
        ImagesRatioUtil.jcell_instance <<- ImagesRatioUtil.jnew_0()
    }
    invisible(NULL)
}
ImagesRatioUtil.jstatic_instance <- function() { ImagesRatioUtil.jclinit(); ImagesRatioUtil.jcell_instance }
ImagesRatioUtil.jsetstatic_instance <- function(jvalue) { ImagesRatioUtil.jclinit(); ImagesRatioUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImagesRatioUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    invisible(NULL)
}

ImagesRatioUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImagesRatioUtil.jfields(this)
    invisible(this)
}
ImagesRatioUtil.jnew_0 <- function() { this <- JR.newObject(ImagesRatioUtil.jclass); ImagesRatioUtil.jinit_0(this); this }

ImagesRatioUtil.jm_getInstance_0 <- function() {
        return(ImagesRatioUtil.jstatic_instance())
}

ImagesRatioUtil.jvm_isEqual_2 <- function(this, bufferedImageArray, totalImages) {
        end <- totalImages
        if (JR.alength(bufferedImageArray) < totalImages) {
            end <- JR.alength(bufferedImageArray)
        }
        ratio <- (JR.send(JR.aget(bufferedImageArray, 0), "jm_getWidth_0") / JR.send(JR.aget(bufferedImageArray, 0), "jm_getHeight_0"))
        {
            index <- 1
            while (index < end) {
            if (ratio != (JR.send(JR.aget(bufferedImageArray, index), "jm_getWidth_0") / JR.send(JR.aget(bufferedImageArray, index), "jm_getHeight_0"))) {
                return(FALSE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(ImagesRatioUtil.jclass, "jm_isEqual_2", ImagesRatioUtil.jvm_isEqual_2)

ImagesRatioUtil.jvm_getAverage_2 <- function(this, bufferedImageArray, totalImages) {
        ratio <- 0
        end <- totalImages
        if (JR.alength(bufferedImageArray) < totalImages) {
            end <- JR.alength(bufferedImageArray)
        }
        {
            index <- 0
            while (index < end) {
            ratio <- ratio + ((JR.send(JR.aget(bufferedImageArray, index), "jm_getWidth_0") / JR.send(JR.aget(bufferedImageArray, index), "jm_getHeight_0")))
                index <- JR.i32(index + 1)
            }
        }
        return((ratio / end))
}
JR.defineMethod(ImagesRatioUtil.jclass, "jm_getAverage_2", ImagesRatioUtil.jvm_getAverage_2)

ImagesRatioUtil.jvm_fudge_2 <- function(this, bufferedImage, ratio) {
        imageRatio <- (JR.send(bufferedImage, "jm_getWidth_0") / JR.send(bufferedImage, "jm_getHeight_0"))
        point <- Point.jnew_0()
        newHeight <- JR.send(bufferedImage, "jm_getHeight_0")
        newWidth <- JR.send(bufferedImage, "jm_getWidth_0")
        if (ratio > imageRatio) {
            newWidth <- JR.d2i((JR.send(bufferedImage, "jm_getHeight_0") * ratio))
            JR.set(point, "x", JR.idiv((JR.i32(newWidth - JR.send(bufferedImage, "jm_getWidth_0"))), 2))
        } else {
            newHeight <- JR.d2i((JR.send(bufferedImage, "jm_getWidth_0") / ratio))
            JR.set(point, "y", JR.idiv((JR.i32(newHeight - JR.send(bufferedImage, "jm_getHeight_0"))), 2))
        }
        commonLabels <- CommonLabels.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.get(commonLabels, "WIDTH_LABEL")), JR.str(JR.send(bufferedImage, "jm_getWidth_0")))), " newWidth: ")), JR.str(newWidth))), JR.str(JR.get(commonLabels, "HEIGHT_LABEL")))), JR.str(JR.send(bufferedImage, "jm_getHeight_0")))), " newHeight: ")), JR.str(newHeight))), " needed ratio: ")), JR.float((newWidth / newHeight))), this, "fudge")
        newBufferedImage <- JR.send(this$imageUtil, "jm_create_2", newWidth, newHeight)
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        if (JR.get(point, "x") > 0) {
            firstColumnBufferedImage <- JR.send(bufferedImage, "jm_getSubimage_4", 0, 0, 1, JR.send(bufferedImage, "jm_getHeight_0"))
            lastColumnBufferedImage <- JR.send(bufferedImage, "jm_getSubimage_4", JR.i32(JR.send(bufferedImage, "jm_getWidth_0") - 1), 0, 1, JR.send(bufferedImage, "jm_getHeight_0"))
            JR.send(this$logUtil, "jm_putF_3", "Draw some columns to fill in gap", this, "fudge")
            {
                index <- 0
                while (index < JR.get(point, "x")) {
                JR.send(g, "jm_drawImage_4", firstColumnBufferedImage, index, 0, NULL)
                JR.send(g, "jm_drawImage_4", lastColumnBufferedImage, JR.i32(newWidth - index), 0, NULL)
                    index <- JR.i32(index + 1)
                }
            }
        }
        if (JR.get(point, "y") > 0) {
            firstRowBufferedImage <- JR.send(bufferedImage, "jm_getSubimage_4", 0, 0, JR.send(bufferedImage, "jm_getWidth_0"), 1)
            lastRowBufferedImage <- JR.send(bufferedImage, "jm_getSubimage_4", 0, JR.i32(JR.send(bufferedImage, "jm_getHeight_0") - 1), JR.send(bufferedImage, "jm_getWidth_0"), 1)
            JR.send(this$logUtil, "jm_putF_3", "Draw some rows to fill in gap", this, "fudge")
            {
                index <- 0
                while (index < JR.get(point, "y")) {
                JR.send(g, "jm_drawImage_4", firstRowBufferedImage, 0, index, NULL)
                JR.send(g, "jm_drawImage_4", lastRowBufferedImage, 0, JR.i32(newHeight - index), NULL)
                    index <- JR.i32(index + 1)
                }
            }
        }
        JR.send(g, "jm_drawImage_6", bufferedImage, JR.get(point, "x"), JR.get(point, "y"), JR.send(bufferedImage, "jm_getWidth_0"), JR.send(bufferedImage, "jm_getHeight_0"), NULL)
        return(newBufferedImage)
}
JR.defineMethod(ImagesRatioUtil.jclass, "jm_fudge_2", ImagesRatioUtil.jvm_fudge_2)

ImagesRatioUtil.jvm_fudge_3 <- function(this, bufferedImageArray, totalImages, ratio) {
        end <- totalImages
        if (JR.alength(bufferedImageArray) < totalImages) {
            end <- JR.alength(bufferedImageArray)
        }
        fudgedBufferedImageArray <- JR.newArray(NULL, end)
        {
            index <- 0
            while (index < end) {
            JR.aset(fudgedBufferedImageArray, index, JR.send(this, "jm_fudge_2", JR.aget(bufferedImageArray, index), ratio))
                index <- JR.i32(index + 1)
            }
        }
        return(fudgedBufferedImageArray)
}
JR.defineMethod(ImagesRatioUtil.jclass, "jm_fudge_3", ImagesRatioUtil.jvm_fudge_3)



