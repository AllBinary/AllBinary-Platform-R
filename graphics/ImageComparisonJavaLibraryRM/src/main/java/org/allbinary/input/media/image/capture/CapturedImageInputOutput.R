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
# package org.allbinary.input.media.image.capture

CapturedImageInputOutput.jclass <- JR.newClass("CapturedImageInputOutput", function() JObject.jclass, function() list(ImageIOInterface.jclass),
    list(logUtil = NULL), FALSE)
CapturedImageInputOutput.jclinitDone <- FALSE
CapturedImageInputOutput.jclinit <- function() {
    if (!CapturedImageInputOutput.jclinitDone) {
        CapturedImageInputOutput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CapturedImageInputOutput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
CapturedImageInputOutput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CapturedImageInputOutput.jfields(this)
    invisible(this)
}
CapturedImageInputOutput.jnew_0 <- function() { this <- JR.newObject(CapturedImageInputOutput.jclass); CapturedImageInputOutput.jinit_0(this); this }

CapturedImageInputOutput.jvm_save_1 <- function(this, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        capturedBufferedImageCacheable <- (JR.send((CapturedBufferedImagesCacheSingleton.jm_getInstance_0()), "jm_get_1", frame))
        JR.send(this$logUtil, "jm_putF_3", (JR.concat("Saving: ", JR.str(JR.toString(capturedBufferedImageCacheable)))), this, JR.get(commonStrings, "SAVE"))
        JR.send(this, "jm_save_2", JR.send(capturedBufferedImageCacheable, "jm_getBufferedImage_0"), frame)
}
JR.defineMethod(CapturedImageInputOutput.jclass, "jm_save_1", CapturedImageInputOutput.jvm_save_1)

CapturedImageInputOutput.jvm_save_2 <- function(this, bufferedImage, frame) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        imageUtil <- ImageUtil.jm_getInstance_0()
        filePathStringBuffer <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer, "jm_append_1", ImageOutputData.jstatic_SAVE_PATH())
        JR.send(filePathStringBuffer, "jm_append_1", LongUtil.jm_fillIn_1(JR.toString(frame)))
        JR.send(filePathStringBuffer, "jm_append_1", JR.send(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"), "jm_getExtension_0"))
        filePath <- JR.toString(filePathStringBuffer)
        JR.send(this$logUtil, "jm_putF_3", (JR.concat(JR.str(JR.concat("Image File Path: ", JR.str(filePath))), JR.str(JR.send(imageUtil, "jm_toString_1", bufferedImage)))), this, JR.get(commonStrings, "SAVE"))
        imagePersistanceUtil <- ImagePersistanceUtil.jm_getInstance_0()
        JR.send(imagePersistanceUtil, "jm_saveWithImageIO_2", filePath, bufferedImage)
}
JR.defineMethod(CapturedImageInputOutput.jclass, "jm_save_2", CapturedImageInputOutput.jvm_save_2)



