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

ComparisonImageInputOutput.jclass <- JR.newClass("ComparisonImageInputOutput", function() JObject.jclass, function() list(ImageIOInterface.jclass),
    list(logUtil = NULL), FALSE)
ComparisonImageInputOutput.jcell_ROOT_NAME <- NULL
ComparisonImageInputOutput.jclinitDone <- FALSE
ComparisonImageInputOutput.jclinit <- function() {
    if (!ComparisonImageInputOutput.jclinitDone) {
        ComparisonImageInputOutput.jclinitDone <<- TRUE
        ComparisonImageInputOutput.jcell_ROOT_NAME <<- "_Changed_"
    }
    invisible(NULL)
}
ComparisonImageInputOutput.jstatic_ROOT_NAME <- function() { ComparisonImageInputOutput.jclinit(); ComparisonImageInputOutput.jcell_ROOT_NAME }
ComparisonImageInputOutput.jsetstatic_ROOT_NAME <- function(jvalue) { ComparisonImageInputOutput.jclinit(); ComparisonImageInputOutput.jcell_ROOT_NAME <<- jvalue; invisible(jvalue) }

ComparisonImageInputOutput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ComparisonImageInputOutput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ComparisonImageInputOutput.jfields(this)
    invisible(this)
}
ComparisonImageInputOutput.jnew_0 <- function() { this <- JR.newObject(ComparisonImageInputOutput.jclass); ComparisonImageInputOutput.jinit_0(this); this }

ComparisonImageInputOutput.jvm_save_1 <- function(this, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        if (frame > 0) {
            imageComparisonResultFrameCacheable <- JR.send((ImageComparisonResultCacheSingleton.jm_getInstance_0()), "jm_get_1", frame)
            if (!is.null(imageComparisonResultFrameCacheable)) {
                imageComparisonResult <- JR.send(imageComparisonResultFrameCacheable, "jm_getImageComparisonResult_0")
                JR.send(this, "jm_save_2", imageComparisonResult, JR.send(imageComparisonResultFrameCacheable, "jm_getFrame_0"))
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Comparison Results Not Available for Output: ", JR.str(frame)), this, JR.get(commonStrings, "SAVE"))
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No Comparison Results: for first frame: ", JR.str(frame)), this, JR.get(commonStrings, "SAVE"))
        }
}
JR.defineMethod(ComparisonImageInputOutput.jclass, "jm_save_1", ComparisonImageInputOutput.jvm_save_1)

ComparisonImageInputOutput.jvm_save_2 <- function(this, imageComparisonResult, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        filePathStringBuffer <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer, "jm_append_1", ImageOutputData.jstatic_SAVE_PATH())
        JR.send(filePathStringBuffer, "jm_append_1", LongUtil.jm_fillIn_1(JR.toString(frame)))
        JR.send(filePathStringBuffer, "jm_append_1", ComparisonImageInputOutput.jstatic_ROOT_NAME())
        filePathStringBuffer1 <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer1, "jm_append_1", JR.toString(filePathStringBuffer))
        JR.send(filePathStringBuffer1, "jm_append_1", "_1")
        JR.send(filePathStringBuffer1, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        filePath1 <- JR.toString(filePathStringBuffer1)
        filePathStringBuffer2 <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer2, "jm_append_1", JR.toString(filePathStringBuffer))
        JR.send(filePathStringBuffer2, "jm_append_1", "_2")
        JR.send(filePathStringBuffer2, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        filePath2 <- JR.toString(filePathStringBuffer2)
        bufferedImageCacheables <- ChangedPixelsUtil.jm_generateBufferedImageChacheables_1(imageComparisonResult)
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Comparison Image File Path 1: ", JR.str(filePath1)), this, JR.get(commonStrings, "SAVE"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Comparison Image File Path 2: ", JR.str(filePath2)), this, JR.get(commonStrings, "SAVE"))
        bufferedImageArray <- JR.newArray(NULL, 2)
        JR.aset(bufferedImageArray, 0, JR.send(JR.aget(bufferedImageCacheables, 0), "jm_getBufferedImage_0"))
        JR.aset(bufferedImageArray, 1, JR.send(JR.aget(bufferedImageCacheables, 1), "jm_getBufferedImage_0"))
        imagePersistanceUtil <- ImagePersistanceUtil.jm_getInstance_0()
        JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", filePath1, JR.aget(bufferedImageArray, 0))
        JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", filePath2, JR.aget(bufferedImageArray, 1))
}
JR.defineMethod(ComparisonImageInputOutput.jclass, "jm_save_2", ComparisonImageInputOutput.jvm_save_2)



