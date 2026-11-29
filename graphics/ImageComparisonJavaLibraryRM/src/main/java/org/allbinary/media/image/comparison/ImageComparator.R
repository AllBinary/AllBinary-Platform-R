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

ImageComparator.jclass <- JR.newClass("ImageComparator", function() JObject.jclass, function() list(),
    list(imageComparatorConstraintsInterface = NULL), FALSE)
ImageComparator.jclinitDone <- FALSE
ImageComparator.jclinit <- function() {
    if (!ImageComparator.jclinitDone) {
        ImageComparator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparator.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageComparator.jinit_1 <- function(this, imageComparatorConstraintsInterface) {
    JObject.jinit_0(this)
    ImageComparator.jfields(this)
        this$imageComparatorConstraintsInterface <- imageComparatorConstraintsInterface
    invisible(this)
}
ImageComparator.jnew_1 <- function(jp1) { this <- JR.newObject(ImageComparator.jclass); ImageComparator.jinit_1(this, jp1); this }

ImageComparator.jvm_process_2 <- function(this, imageComparisonInfo, point) {
        isCollsionWithAvoidRectangles <- JR.send(this$imageComparatorConstraintsInterface, "jm_isCollisionWithAvoidRectangles_1", point)
        if (!isCollsionWithAvoidRectangles) {
            rgb1 <- JR.send(JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 0), "jm_getRGB_2", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))
            rgb2 <- JR.send(JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 1), "jm_getRGB_2", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))
            automaticCacheInterface <- ColorCacheFactory.jm_getInstance_0()
            colorInteger <- Integer.jm_valueOf_1(rgb1)
            colorCacheable <- JR.send(automaticCacheInterface, "jm_get_1", colorInteger)
            color <- JR.send(colorCacheable, "jm_getColor_0")
            colorInteger2 <- Integer.jm_valueOf_1(rgb2)
            colorCacheable2 <- JR.send(automaticCacheInterface, "jm_get_1", colorInteger)
            color2 <- JR.send(colorCacheable, "jm_getColor_0")
            if (JR.send(this$imageComparatorConstraintsInterface, "jm_isColorAllowed_3", 0, point, color) || JR.send(this$imageComparatorConstraintsInterface, "jm_isColorAllowed_3", 1, point, color2)) {
                if (Math.jm_abs_1(JR.i32(rgb1 - rgb2)) <= JR.send(imageComparisonInfo, "jm_getTolerance_0")) {
                    JR.set(imageComparisonInfo, "pixelsThatMatch", JR.i32(JR.get(imageComparisonInfo, "pixelsThatMatch") + 1))
                } else {
                    JR.send(imageComparisonInfo, "jm_add_1", PixelDeltaFactory.jm_getInstance_4(JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), rgb1, rgb2))
                }
            }
        } else {
            JR.set(imageComparisonInfo, "pixelsIgnored", JR.i32(JR.get(imageComparisonInfo, "pixelsIgnored") + 1))
        }
}
JR.defineMethod(ImageComparator.jclass, "jm_process_2", ImageComparator.jvm_process_2)

ImageComparator.jvm_compare_5 <- function(this, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance) {
        return(JR.send(this, "jm_compare_6", bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(ImageComparator.jclass, "jm_compare_5", ImageComparator.jvm_compare_5)

ImageComparator.jvm_compare_6 <- function(this, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, name) {
        if (is.null(bufferedImage1) || is.null(bufferedImage2)) {
            JR.throw(Exception.jnew_1("Input images must not be null."))
        }
        imageComparisonInfo <- ImageComparisonResult.jnew_6(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance)
        {
            indexY <- 0
            while (indexY < JR.get(imageComparisonInfo, "imageHeight")) {
            {
                indexX <- 0
                while (indexX < JR.get(imageComparisonInfo, "imageWidth")) {
                JR.send(this, "jm_process_2", imageComparisonInfo, JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", indexX, indexY))
                if (JR.send(JR.send(imageComparisonInfo, "jm_getNonMatchingPixelVector_0"), "jm_size_0") > JR.send(this$imageComparatorConstraintsInterface, "jm_getMaxNonMatchingPixelDeltas_0")) {
                    break
                }
                    indexX <- JR.i32(indexX + 1)
                }
            }
                indexY <- JR.i32(indexY + 1)
            }
        }
        return(imageComparisonInfo)
}
JR.defineMethod(ImageComparator.jclass, "jm_compare_6", ImageComparator.jvm_compare_6)



