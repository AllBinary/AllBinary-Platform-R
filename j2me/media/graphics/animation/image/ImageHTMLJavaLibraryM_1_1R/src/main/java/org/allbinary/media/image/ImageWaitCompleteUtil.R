# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ImageWaitCompleteUtil.jclass <- JR.newClass("ImageWaitCompleteUtil", function() ImageCompleteUtil.jclass, function() list(),
    list(logUtil = NULL, timeDelayHelper = NULL, allTimeDelayHelper = NULL), FALSE)
ImageWaitCompleteUtil.jclinitDone <- FALSE
ImageWaitCompleteUtil.jclinit <- function() {
    if (!ImageWaitCompleteUtil.jclinitDone) {
        ImageWaitCompleteUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageWaitCompleteUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(18000)
    this$allTimeDelayHelper <- TimeDelayHelper.jnew_1(120000)
    invisible(NULL)
}

ImageWaitCompleteUtil.jinit_0 <- function(this) {
    ImageCompleteUtil.jinit_0(this)
    ImageWaitCompleteUtil.jfields(this)
    invisible(this)
}
ImageWaitCompleteUtil.jnew_0 <- function() { this <- JR.newObject(ImageWaitCompleteUtil.jclass); ImageWaitCompleteUtil.jinit_0(this); this }

ImageWaitCompleteUtil.jvm_waitForImage_2 <- function(this, image, name) {
        JR.send(this$timeDelayHelper, "jm_setStartTimeTNT_0")
        JR.send(this, "jm_waitForATime_3", image, name, this$timeDelayHelper)
}
JR.defineMethod(ImageWaitCompleteUtil.jclass, "jm_waitForImage_2", ImageWaitCompleteUtil.jvm_waitForImage_2)

ImageWaitCompleteUtil.jvm_handleTimeout_1 <- function(this, name) {
        if (JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
            JR.throw(Exception.jnew_1(JR.concat("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name))))
        }
}
JR.defineMethod(ImageWaitCompleteUtil.jclass, "jm_handleTimeout_1", ImageWaitCompleteUtil.jvm_handleTimeout_1)

ImageWaitCompleteUtil.jvm_waitForATime_3 <- function(this, image, name, timeDelayHelper) {
        playnImage <- image
        playnCoreImage <- JR.send(playnImage, "jm_getImage_0")
        while (!JR.send(playnCoreImage, "jm_isReady_0") || JR.i32(JR.send(playnCoreImage, "jm_width_0") + JR.send(playnCoreImage, "jm_height_0")) <= 0) {
            if (JR.send(timeDelayHelper, "jm_isTimeTNT_0")) {
                JR.throw(Exception.jnew_1(JR.concat("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name))))
            }
        }
        if (!JR.send(image, "jm_isReady_0")) {
            JR.send(image, "jm_init_1", JR.send(image, "jm_getImage_0"))
        }
}
JR.defineMethod(ImageWaitCompleteUtil.jclass, "jm_waitForATime_3", ImageWaitCompleteUtil.jvm_waitForATime_3)

ImageWaitCompleteUtil.jvm_waitForAll_0 <- function(this) {
        JR.send(this$allTimeDelayHelper, "jm_setStartTimeTNT_0")
        hashtable <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_getHashtableP_0")
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        size <- JR.alength(objectArray)
        PreLogUtil.jm_put_3(JR.concat("Image Total: ", JR.str(size)), this, "waitForAll")
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_waitForATime_3", JR.send(hashtable, "jm_get_1", JR.aget(objectArray, index)), JR.aget(objectArray, index), this$allTimeDelayHelper)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageWaitCompleteUtil.jclass, "jm_waitForAll_0", ImageWaitCompleteUtil.jvm_waitForAll_0)



