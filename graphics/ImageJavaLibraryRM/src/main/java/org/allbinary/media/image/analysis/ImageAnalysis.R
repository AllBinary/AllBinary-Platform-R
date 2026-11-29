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
# package org.allbinary.media.image.analysis

ImageAnalysis.jclass <- JR.newClass("ImageAnalysis", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ImageAnalysis.jcell_instance <- NULL
ImageAnalysis.jclinitDone <- FALSE
ImageAnalysis.jclinit <- function() {
    if (!ImageAnalysis.jclinitDone) {
        ImageAnalysis.jclinitDone <<- TRUE
        ImageAnalysis.jcell_instance <<- ImageAnalysis.jnew_0()
    }
    invisible(NULL)
}
ImageAnalysis.jstatic_instance <- function() { ImageAnalysis.jclinit(); ImageAnalysis.jcell_instance }
ImageAnalysis.jsetstatic_instance <- function(jvalue) { ImageAnalysis.jclinit(); ImageAnalysis.jcell_instance <<- jvalue; invisible(jvalue) }

ImageAnalysis.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageAnalysis.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageAnalysis.jfields(this)
    invisible(this)
}
ImageAnalysis.jnew_0 <- function() { this <- JR.newObject(ImageAnalysis.jclass); ImageAnalysis.jinit_0(this); this }

ImageAnalysis.jm_getInstance_0 <- function() {
        return(ImageAnalysis.jstatic_instance())
}

ImageAnalysis.jvm_process_2 <- function(this, bufferedImageArray, colorRangeInterface) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(JR.toString(colorRangeInterface))), this, JR.get(commonStrings, "PROCESS"))
        imageAnalysisResultsArray <- JR.newArray(NULL, JR.alength(bufferedImageArray))
        {
            index <- 0
            while (index < JR.alength(bufferedImageArray)) {
            JR.aset(imageAnalysisResultsArray, index, ImageAnalysis.jm_process_2(JR.aget(bufferedImageArray, index), colorRangeInterface))
                index <- JR.i32(index + 1)
            }
        }
        return(imageAnalysisResultsArray)
}
JR.defineMethod(ImageAnalysis.jclass, "jm_process_2", ImageAnalysis.jvm_process_2)

ImageAnalysis.jm_process_2 <- function(bufferedImage, colorRangeInterface) {
        imageAnalysisResults <- ImageAnalysisResults.jnew_0()
        redTotal <- 0
        greenTotal <- 0
        blueTotal <- 0
        {
            indexY <- 0
            while (indexY < JR.send(bufferedImage, "jm_getHeight_0")) {
            {
                indexX <- 0
                while (indexX < JR.send(bufferedImage, "jm_getWidth_0")) {
                keyInteger <- Integer.jm_valueOf_1(JR.send(bufferedImage, "jm_getRGB_2", indexX, indexY))
                colorCacheable <- JR.send(ColorCacheFactory.jm_getInstance_0(), "jm_get_1", keyInteger)
                color <- JR.send(colorCacheable, "jm_getColor_0")
                ImageAnalysis.jm_processColorRangeResults_3(imageAnalysisResults, colorRangeInterface, color)
                ImageAnalysis.jm_processImageColorResults_3(JR.send(imageAnalysisResults, "jm_getImageColorResults_0"), colorRangeInterface, color)
                redTotal <- JR.i64(redTotal + (JR.send(color, "jm_getRed_0")))
                greenTotal <- JR.i64(greenTotal + (JR.send(color, "jm_getGreen_0")))
                blueTotal <- JR.i64(blueTotal + (JR.send(color, "jm_getBlue_0")))
                    indexX <- JR.i32(indexX + 1)
                }
            }
                indexY <- JR.i32(indexY + 1)
            }
        }
        totalPixels <- JR.send(JR.send(imageAnalysisResults, "jm_getImageColorRangeResults_0"), "jm_getTotalPixelsChecked_0")
        colorAverage <- JR.send(JR.send(imageAnalysisResults, "jm_getImageColorResults_0"), "jm_getColorAverage_0")
        JR.send(colorAverage, "jm_setAvgRed_1", redTotal / totalPixels)
        JR.send(colorAverage, "jm_setAvgGreen_1", greenTotal / totalPixels)
        JR.send(colorAverage, "jm_setAvgBlue_1", blueTotal / totalPixels)
        return(imageAnalysisResults)
}

ImageAnalysis.jm_processColorRangeResults_3 <- function(imageAnalysisResults, colorRangeInterface, color) {
        if (JR.send(colorRangeInterface, "jm_isInRange_1", color)) {
            JR.send(JR.send(imageAnalysisResults, "jm_getImageColorRangeResults_0"), "jm_addMatchingPixelsChecked_0")
        } else {
            invisible(NULL)
        }
        JR.send(JR.send(imageAnalysisResults, "jm_getImageColorRangeResults_0"), "jm_addTotalPixelsChecked_0")
}

ImageAnalysis.jm_processImageColorResults_3 <- function(imageColorResults, colorRangeInterface, color) {
        if (JR.send(color, "jm_getRed_0") < JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinRed_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMinRed_1", JR.send(color, "jm_getRed_0"))
        }
        if (JR.send(color, "jm_getGreen_0") < JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinGreen_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMinGreen_1", JR.send(color, "jm_getGreen_0"))
        }
        if (JR.send(color, "jm_getBlue_0") < JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMinBlue_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMinBlue_1", JR.send(color, "jm_getBlue_0"))
        }
        if (JR.send(color, "jm_getRed_0") > JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxRed_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMaxRed_1", JR.send(color, "jm_getRed_0"))
        }
        if (JR.send(color, "jm_getGreen_0") > JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxGreen_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMaxGreen_1", JR.send(color, "jm_getGreen_0"))
        }
        if (JR.send(color, "jm_getBlue_0") > JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_getMaxBlue_0")) {
            JR.send(JR.send(imageColorResults, "jm_getColorRange_0"), "jm_setMaxBlue_1", JR.send(color, "jm_getBlue_0"))
        }
}



