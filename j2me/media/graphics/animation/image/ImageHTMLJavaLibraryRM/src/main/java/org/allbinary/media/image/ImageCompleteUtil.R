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

ImageCompleteUtil.jclass <- JR.newClass("ImageCompleteUtil", function() JObject.jclass, function() list(),
    list(timeDelayHelper = NULL, allTimeDelayHelper = NULL), FALSE)
ImageCompleteUtil.jcell_instance <- NULL
ImageCompleteUtil.jclinitDone <- FALSE
ImageCompleteUtil.jclinit <- function() {
    if (!ImageCompleteUtil.jclinitDone) {
        ImageCompleteUtil.jclinitDone <<- TRUE
        ImageCompleteUtil.jcell_instance <<- ImageCompleteUtil.jnew_0()
    }
    invisible(NULL)
}
ImageCompleteUtil.jstatic_instance <- function() { ImageCompleteUtil.jclinit(); ImageCompleteUtil.jcell_instance }
ImageCompleteUtil.jsetstatic_instance <- function(jvalue) { ImageCompleteUtil.jclinit(); ImageCompleteUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageCompleteUtil.jfields <- function(this) {
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(18000)
    this$allTimeDelayHelper <- TimeDelayHelper.jnew_1(120000)
    invisible(NULL)
}
ImageCompleteUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCompleteUtil.jfields(this)
    invisible(this)
}
ImageCompleteUtil.jnew_0 <- function() { this <- JR.newObject(ImageCompleteUtil.jclass); ImageCompleteUtil.jinit_0(this); this }

ImageCompleteUtil.jm_getInstance_0 <- function() {
        return(ImageCompleteUtil.jstatic_instance())
}

ImageCompleteUtil.jvm_waitForImage_2 <- function(this, image, name) {
        JR.send(this$timeDelayHelper, "jm_setStartTime_0")
        JR.send(this, "jm_waitForATime_3", image, name, this$timeDelayHelper)
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForImage_2", ImageCompleteUtil.jvm_waitForImage_2)

ImageCompleteUtil.jvm_isReady_3 <- function(this, image, name, timeDelayHelper) {
        playnImage <- image
        if (!JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_isReady_0") && JR.same(JR.i32(JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_width_0") + JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_height_0")), 0)) {
            if (JR.send(timeDelayHelper, "jm_isTime_0")) {
                JR.throw(Exception.jnew_1(JR.concat("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name))))
            }
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_isReady_3", ImageCompleteUtil.jvm_isReady_3)

ImageCompleteUtil.jvm_waitForATime_3 <- function(this, image, name, timeDelayHelper) {
        playnImage <- image
        while (!JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_isReady_0") && JR.same(JR.i32(JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_width_0") + JR.send(JR.send(playnImage, "jm_getImage_0"), "jm_height_0")), 0)) {
            if (JR.send(timeDelayHelper, "jm_isTime_0")) {
                JR.throw(Exception.jnew_1(JR.concat("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ", JR.str(name))))
            }
        }
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForATime_3", ImageCompleteUtil.jvm_waitForATime_3)

ImageCompleteUtil.jvm_waitForAll_0 <- function(this) {
        JR.send(this$allTimeDelayHelper, "jm_setStartTime_0")
        hashtable <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_getHashtable_0")
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        size <- JR.alength(objectArray)
        PreLogUtil.jm_put_3(JR.concat("Total: ", JR.str(size)), this, "waitForAll")
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_waitForATime_3", JR.send(hashtable, "jm_get_1", JR.aget(objectArray, index)), JR.aget(objectArray, index), this$allTimeDelayHelper)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForAll_0", ImageCompleteUtil.jvm_waitForAll_0)



