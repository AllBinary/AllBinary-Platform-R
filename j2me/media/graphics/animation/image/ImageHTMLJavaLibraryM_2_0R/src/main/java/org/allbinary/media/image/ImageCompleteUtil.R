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
    list(ISREADY = NULL, COMPLETE = NULL), FALSE)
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
    this$ISREADY <- "isReady"
    this$COMPLETE <- "Image loading complete for: "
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
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForImage_2", ImageCompleteUtil.jvm_waitForImage_2)

ImageCompleteUtil.jvm_isReady_3 <- function(this, image, name, timeDelayHelper) {
        playnImage <- image
        playnCoreImage <- JR.send(playnImage, "jm_getImage_0")
        if (!JR.send(playnCoreImage, "jm_isReady_0") || JR.i32(JR.send(playnCoreImage, "jm_width_0") + JR.send(playnCoreImage, "jm_height_0")) <= 0) {
            JR.send(this, "jm_handleTimeout_1", name)
            return(FALSE)
        }
        if (!JR.send(image, "jm_isReady_0")) {
            JR.send(image, "jm_init_1", JR.send(image, "jm_getImage_0"))
            if (!JR.send(image, "jm_isReady_0")) {
                PreLogUtil.jm_put_3(JR.concat("Waiting for Not Ready Image: ", JR.str(JR.send(image, "jm_getName_0"))), this, this$ISREADY)
            }
        }
        commonStrings <- CommonStrings.jm_getInstance_0()
        PreLogUtil.jm_put_3(JR.concat(JR.str(this$COMPLETE), JR.str(JR.send(image, "jm_getName_0"))), this, JR.get(commonStrings, "SUCCESS"))
        return(TRUE)
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_isReady_3", ImageCompleteUtil.jvm_isReady_3)

ImageCompleteUtil.jvm_handleTimeout_1 <- function(this, name) {
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_handleTimeout_1", ImageCompleteUtil.jvm_handleTimeout_1)

ImageCompleteUtil.jvm_waitForAll_0 <- function(this) {
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForAll_0", ImageCompleteUtil.jvm_waitForAll_0)



