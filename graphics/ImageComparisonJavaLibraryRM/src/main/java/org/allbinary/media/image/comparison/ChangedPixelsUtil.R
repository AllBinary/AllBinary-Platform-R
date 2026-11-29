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
# package org.allbinary.media.image.comparison

ChangedPixelsUtil.jclass <- JR.newClass("ChangedPixelsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ChangedPixelsUtil.jcell_START_X <- 0
ChangedPixelsUtil.jcell_START_Y <- 0
ChangedPixelsUtil.jcell_OFFSET <- 0
ChangedPixelsUtil.jcell_SCAN_SIZE <- 0
ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY <- NULL
ChangedPixelsUtil.jclinitDone <- FALSE
ChangedPixelsUtil.jclinit <- function() {
    if (!ChangedPixelsUtil.jclinitDone) {
        ChangedPixelsUtil.jclinitDone <<- TRUE
        ChangedPixelsUtil.jcell_START_X <<- 0
        ChangedPixelsUtil.jcell_START_Y <<- 0
        ChangedPixelsUtil.jcell_OFFSET <<- 0
        ChangedPixelsUtil.jcell_SCAN_SIZE <<- 0
        ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY <<- JR.newArray(0, JR.imul(1800, 1600))
    }
    invisible(NULL)
}
ChangedPixelsUtil.jstatic_START_X <- function() { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_START_X }
ChangedPixelsUtil.jsetstatic_START_X <- function(jvalue) { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_START_X <<- jvalue; invisible(jvalue) }
ChangedPixelsUtil.jstatic_START_Y <- function() { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_START_Y }
ChangedPixelsUtil.jsetstatic_START_Y <- function(jvalue) { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_START_Y <<- jvalue; invisible(jvalue) }
ChangedPixelsUtil.jstatic_OFFSET <- function() { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_OFFSET }
ChangedPixelsUtil.jsetstatic_OFFSET <- function(jvalue) { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_OFFSET <<- jvalue; invisible(jvalue) }
ChangedPixelsUtil.jstatic_SCAN_SIZE <- function() { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_SCAN_SIZE }
ChangedPixelsUtil.jsetstatic_SCAN_SIZE <- function(jvalue) { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_SCAN_SIZE <<- jvalue; invisible(jvalue) }
ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY <- function() { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY }
ChangedPixelsUtil.jsetstatic_CLEAR_INT_ARRAY <- function(jvalue) { ChangedPixelsUtil.jclinit(); ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY <<- jvalue; invisible(jvalue) }

ChangedPixelsUtil.jfields <- function(this) {
    invisible(NULL)
}

ChangedPixelsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ChangedPixelsUtil.jfields(this)
    invisible(this)
}
ChangedPixelsUtil.jnew_0 <- function() { this <- JR.newObject(ChangedPixelsUtil.jclass); ChangedPixelsUtil.jinit_0(this); this }

ChangedPixelsUtil.jm_generateBufferedImageChacheables_1 <- function(imageComparisonInfo) {
        bufferedImageCacheables <- NULL
        originalBufferedImage <- JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 0)
        bufferedImageCacheables <- JR.newArray(NULL, 2)
        bufferedImageInfo <- BufferedImageInfoFactory.jm_getInstance_3(JR.get(imageComparisonInfo, "imageWidth"), JR.get(imageComparisonInfo, "imageHeight"), JR.send(originalBufferedImage, "jm_getType_0"))
        poolInterface <- BufferedImagePoolSingleton.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(bufferedImageCacheables)) {
            bufferedImageCacheable <- JR.send(poolInterface, "jm_remove_1", bufferedImageInfo)
            JR.aset(bufferedImageCacheables, index, bufferedImageCacheable)
            JR.send(JR.send(JR.aget(bufferedImageCacheables, index), "jm_getBufferedImage_0"), "jm_setRGB_7", ChangedPixelsUtil.jstatic_START_X(), ChangedPixelsUtil.jstatic_START_Y(), JR.send(bufferedImageInfo, "jm_getWidth_0"), JR.send(bufferedImageInfo, "jm_getHeight_0"), ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY(), ChangedPixelsUtil.jstatic_OFFSET(), ChangedPixelsUtil.jstatic_SCAN_SIZE())
                index <- JR.i32(index + 1)
            }
        }
        vector <- JR.send(imageComparisonInfo, "jm_getNonMatchingPixelVector_0")
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            pixelDelta <- JR.send(vector, "jm_get_1", index)
            if (is.null(JR.send(pixelDelta, "jm_getColorDelta_0"))) {
                JR.print("ColorDelta")
                System.jm_exit_1(0)
            }
            JR.send(JR.send(JR.aget(bufferedImageCacheables, 0), "jm_getBufferedImage_0"), "jm_setRGB_3", JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0"), JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0"), JR.send(JR.send(pixelDelta, "jm_getColorDelta_0"), "jm_getRgb1_0"))
            JR.send(JR.send(JR.aget(bufferedImageCacheables, 1), "jm_getBufferedImage_0"), "jm_setRGB_3", JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getX_0"), JR.send(JR.send(pixelDelta, "jm_getPoint_0"), "jm_getY_0"), JR.send(JR.send(pixelDelta, "jm_getColorDelta_0"), "jm_getRgb2_0"))
                index <- JR.i32(index + 1)
            }
        }
        return(bufferedImageCacheables)
}



