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

ImageComparisonResultFrameCacheable.jclass <- JR.newClass("ImageComparisonResultFrameCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(frame = NULL, imageComparisonResult = NULL), FALSE)
ImageComparisonResultFrameCacheable.jclinitDone <- FALSE
ImageComparisonResultFrameCacheable.jclinit <- function() {
    if (!ImageComparisonResultFrameCacheable.jclinitDone) {
        ImageComparisonResultFrameCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageComparisonResultFrameCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageComparisonResultFrameCacheable.jinit_2 <- function(this, imageComparisonResult, frame) {
    JObject.jinit_0(this)
    ImageComparisonResultFrameCacheable.jfields(this)
        JR.send(this, "jm_setImageComparisonResult_1", imageComparisonResult)
        this$frame <- frame
    invisible(this)
}
ImageComparisonResultFrameCacheable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageComparisonResultFrameCacheable.jclass); ImageComparisonResultFrameCacheable.jinit_2(this, jp1, jp2); this }

ImageComparisonResultFrameCacheable.jvm_getKey_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_getKey_0", ImageComparisonResultFrameCacheable.jvm_getKey_0)

ImageComparisonResultFrameCacheable.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_getFrame_0", ImageComparisonResultFrameCacheable.jvm_getFrame_0)

ImageComparisonResultFrameCacheable.jvm_setFrame_1 <- function(this, frame) {
        this$frame <- frame
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_setFrame_1", ImageComparisonResultFrameCacheable.jvm_setFrame_1)

ImageComparisonResultFrameCacheable.jvm_getImageComparisonResult_0 <- function(this) {
        return(this$imageComparisonResult)
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_getImageComparisonResult_0", ImageComparisonResultFrameCacheable.jvm_getImageComparisonResult_0)

ImageComparisonResultFrameCacheable.jvm_setImageComparisonResult_1 <- function(this, imageComparisonResult) {
        this$imageComparisonResult <- imageComparisonResult
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_setImageComparisonResult_1", ImageComparisonResultFrameCacheable.jvm_setImageComparisonResult_1)

ImageComparisonResultFrameCacheable.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", " Frame: ")
        JR.send(stringBuffer, "jm_appendlong_1", JR.send(this, "jm_getFrame_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageComparisonResultFrameCacheable.jclass, "jm_toString_0", ImageComparisonResultFrameCacheable.jvm_toString_0)



