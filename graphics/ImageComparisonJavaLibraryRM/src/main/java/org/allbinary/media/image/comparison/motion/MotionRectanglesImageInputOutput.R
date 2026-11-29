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
# package org.allbinary.media.image.comparison.motion

MotionRectanglesImageInputOutput.jclass <- JR.newClass("MotionRectanglesImageInputOutput", function() JObject.jclass, function() list(ImageIOInterface.jclass),
    list(logUtil = NULL, NUMBER_OF_IMAGES = 0), FALSE)
MotionRectanglesImageInputOutput.jclinitDone <- FALSE
MotionRectanglesImageInputOutput.jclinit <- function() {
    if (!MotionRectanglesImageInputOutput.jclinitDone) {
        MotionRectanglesImageInputOutput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectanglesImageInputOutput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NUMBER_OF_IMAGES <- 1
    invisible(NULL)
}

MotionRectanglesImageInputOutput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionRectanglesImageInputOutput.jfields(this)
    invisible(this)
}
MotionRectanglesImageInputOutput.jnew_0 <- function() { this <- JR.newObject(MotionRectanglesImageInputOutput.jclass); MotionRectanglesImageInputOutput.jinit_0(this); this }

MotionRectanglesImageInputOutput.jvm_save_1 <- function(this, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        motionRectanglesResultsFrameCacheable <- JR.send((AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0()), "jm_get_1", frame)
        if (!is.null(motionRectanglesResultsFrameCacheable)) {
            motionRectangles <- JR.send(motionRectanglesResultsFrameCacheable, "jm_getMotionRectangles_0")
            JR.send(this, "jm_save_2", motionRectangles, frame)
            motionRectanglesResultsFrameCacheable <- JR.send((ConsolidatedMotionRectanglesResultsCacheSingleton.jm_getInstance_0()), "jm_get_1", frame)
            motionRectangles <- JR.send(motionRectanglesResultsFrameCacheable, "jm_getMotionRectangles_0")
            JR.send(this, "jm_save_2", motionRectangles, frame)
            motionRectanglesResultsFrameCacheable <- JR.send((ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0()), "jm_get_1", frame)
            motionRectangles <- JR.send(motionRectanglesResultsFrameCacheable, "jm_getMotionRectangles_0")
            JR.send(this, "jm_save_2", motionRectangles, frame)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No Motion Rectangle Results for Frame: ", JR.str(frame)), this, JR.get(commonStrings, "SAVE"))
        }
}
JR.defineMethod(MotionRectanglesImageInputOutput.jclass, "jm_save_1", MotionRectanglesImageInputOutput.jvm_save_1)

MotionRectanglesImageInputOutput.jvm_save_2 <- function(this, motionRectangles, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        filePathStringBuffer <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer, "jm_append_1", ImageOutputData.jstatic_SAVE_PATH())
        JR.send(filePathStringBuffer, "jm_append_1", LongUtil.jm_fillIn_1(JR.toString(frame)))
        JR.send(filePathStringBuffer, "jm_append_1", "_")
        JR.send(filePathStringBuffer, "jm_append_1", JR.send(motionRectangles, "jm_getName_0"))
        filePathStringBuffer1 <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer1, "jm_append_1", JR.toString(filePathStringBuffer))
        JR.send(filePathStringBuffer1, "jm_append_1", "_1")
        JR.send(filePathStringBuffer1, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        filePathStringBuffer2 <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer2, "jm_append_1", JR.toString(filePathStringBuffer))
        JR.send(filePathStringBuffer2, "jm_append_1", "_2")
        JR.send(filePathStringBuffer2, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        filePathStringBuffer3 <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer3, "jm_append_1", JR.toString(filePathStringBuffer))
        JR.send(filePathStringBuffer3, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Motion Image File Path 1: ", JR.str(JR.toString(filePathStringBuffer1))), this, JR.get(commonStrings, "SAVE"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Motion Image File Path 2: ", JR.str(JR.toString(filePathStringBuffer2))), this, JR.get(commonStrings, "SAVE"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Motion Image File Path 2: ", JR.str(JR.toString(filePathStringBuffer3))), this, JR.get(commonStrings, "SAVE"))
        bufferedImageCacheables <- JR.newArray(NULL, this$NUMBER_OF_IMAGES)
        imageComparisonInfo <- JR.send(motionRectangles, "jm_getImageComparisonResult_0")
        originalBufferedImage <- JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 0)
        bufferedImageInfo <- BufferedImageInfoFactory.jm_getInstance_3(JR.get(imageComparisonInfo, "imageWidth"), JR.get(imageComparisonInfo, "imageHeight"), JR.send(originalBufferedImage, "jm_getType_0"))
        poolInterface <- BufferedImagePoolSingleton.jm_getInstance_0()
        {
            index <- 0
            while (index < this$NUMBER_OF_IMAGES) {
            JR.aset(bufferedImageCacheables, index, JR.send(poolInterface, "jm_remove_1", bufferedImageInfo))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(JR.send(JR.aget(bufferedImageCacheables, 0), "jm_getBufferedImage_0"), "jm_setData_1", JR.send(JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 1), "jm_getData_0"))
        if (this$NUMBER_OF_IMAGES > 1) {
            JR.send(JR.send(JR.aget(bufferedImageCacheables, 1), "jm_getBufferedImage_0"), "jm_setData_1", JR.send(JR.aget(JR.send(imageComparisonInfo, "jm_getBufferedImages_0"), 1), "jm_getData_0"))
        }
        bufferedImageGraphicsArray <- NULL
        bufferedImageGraphicsArray <- JR.newArray(NULL, this$NUMBER_OF_IMAGES)
        {
            index <- 0
            while (index < this$NUMBER_OF_IMAGES) {
            JR.aset(bufferedImageGraphicsArray, index, JR.send(JR.send(JR.aget(bufferedImageCacheables, index), "jm_getBufferedImage_0"), "jm_getGraphics_0"))
                index <- JR.i32(index + 1)
            }
        }
        rectangelList <- JR.send(motionRectangles, "jm_getVector_0")
        size <- JR.send(rectangelList, "jm_size_0")
        {
            index2 <- 0
            while (index2 < size) {
            motionRectangle <- JR.send(rectangelList, "jm_get_1", index2)
            rectangle <- JR.send(motionRectangle, "jm_getRectangle_0")
            {
                index <- 0
                while (index < this$NUMBER_OF_IMAGES) {
                JR.send(JR.aget(bufferedImageGraphicsArray, index), "jm_setColor_1", Color.jstatic_ORANGE())
                JR.send(JR.aget(bufferedImageGraphicsArray, index), "jm_drawRect_4", JR.get(rectangle, "x"), JR.get(rectangle, "y"), JR.get(rectangle, "width"), JR.get(rectangle, "height"))
                    index <- JR.i32(index + 1)
                }
            }
                index2 <- JR.i32(index2 + 1)
            }
        }
        imagePersistanceUtil <- ImagePersistanceUtil.jm_getInstance_0()
        if (this$NUMBER_OF_IMAGES > 1) {
            JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", JR.toString(filePathStringBuffer1), JR.send(JR.aget(bufferedImageCacheables, 1), "jm_getBufferedImage_0"))
        }
        JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", JR.toString(filePathStringBuffer2), JR.send(JR.aget(bufferedImageCacheables, 0), "jm_getBufferedImage_0"))
        if (this$NUMBER_OF_IMAGES > 2) {
            JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", JR.toString(filePathStringBuffer3), JR.send(JR.aget(bufferedImageCacheables, 2), "jm_getBufferedImage_0"))
        }
}
JR.defineMethod(MotionRectanglesImageInputOutput.jclass, "jm_save_2", MotionRectanglesImageInputOutput.jvm_save_2)



