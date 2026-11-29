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
# package org.allbinary.image

ImageCacheBase.jclass <- JR.newClass("ImageCacheBase", function() JObject.jclass, function() list(),
    list(logUtil = NULL, imageFactory = NULL, hashtable = NULL, SIZE = 0, widths = NULL, heights = NULL, listOfList = NULL, availableListOfList = NULL, volume = 0, nextIndex = 0), FALSE)
ImageCacheBase.jclinitDone <- FALSE
ImageCacheBase.jclinit <- function() {
    if (!ImageCacheBase.jclinitDone) {
        ImageCacheBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCacheBase.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$imageFactory <- ImageFactory.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    this$SIZE <- 128
    this$widths <- JR.newArray(0, this$SIZE)
    this$heights <- JR.newArray(0, this$SIZE)
    this$listOfList <- JR.newArray(NULL, this$SIZE)
    this$availableListOfList <- JR.newArray(NULL, this$SIZE)
    this$volume <- 0
    this$nextIndex <- 0
    invisible(NULL)
}

ImageCacheBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCacheBase.jfields(this)
        {
            index <- JR.i32(JR.alength(this$listOfList) - 1)
            while (index >= 0) {
            JR.aset(this$listOfList, index, BasicArrayListD.jnew_0())
                index <- JR.i32(index - 1)
            }
        }
        {
            index <- JR.i32(JR.alength(this$availableListOfList) - 1)
            while (index >= 0) {
            JR.aset(this$availableListOfList, index, BasicArrayListD.jnew_0())
                index <- JR.i32(index - 1)
            }
        }
    invisible(this)
}
ImageCacheBase.jnew_0 <- function() { this <- JR.newObject(ImageCacheBase.jclass); ImageCacheBase.jinit_0(this); this }

ImageCacheBase.jvm_getImage_1 <- function(this, resourceId) {
        imageCanBeNull <- JR.send(this$hashtable, "jm_get_1", resourceId)
        if (is.null(imageCanBeNull)) {
            return(NullImage.jstatic_NULL_IMAGE())
        }
        return(imageCanBeNull)
}
JR.defineMethod(ImageCacheBase.jclass, "jm_getImage_1", ImageCacheBase.jvm_getImage_1)

ImageCacheBase.jvm_releaseAll_0 <- function(this) {
        {
            index <- JR.i32(JR.alength(this$listOfList) - 1)
            while (index >= 0) {
            JR.send(JR.aget(this$availableListOfList, index), "jm_clear_0")
            JR.send(JR.aget(this$availableListOfList, index), "jm_addAllList_1", JR.aget(this$listOfList, index))
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "ImageCache: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, "releaseAll")
}
JR.defineMethod(ImageCacheBase.jclass, "jm_releaseAll_0", ImageCacheBase.jvm_releaseAll_0)

ImageCacheBase.jvm_getIndexWH_2 <- function(this, width, height) {
        foundIndex <- JR.i32(-1)
        size <- JR.alength(this$widths)
        {
            index <- 0
            while (index < size) {
            if (JR.aget(this$widths, index) == width && JR.aget(this$heights, index) == height) {
                foundIndex <- index
                return(foundIndex)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(foundIndex)
}
JR.defineMethod(ImageCacheBase.jclass, "jm_getIndexWH_2", ImageCacheBase.jvm_getIndexWH_2)

ImageCacheBase.jvm_getFromAvailable_3 <- function(this, foundIndex, width, height) {
        if (foundIndex != JR.i32(-1)) {
            if (JR.send(JR.aget(this$availableListOfList, foundIndex), "jm_size_0") > 0) {
                list <- JR.aget(this$availableListOfList, foundIndex)
                return(JR.send(list, "jm_removeAt_1", JR.i32(JR.send(list, "jm_size_0") - 1)))
            }
        }
        return(NullImage.jstatic_NULL_IMAGE())
}
JR.defineMethod(ImageCacheBase.jclass, "jm_getFromAvailable_3", ImageCacheBase.jvm_getFromAvailable_3)

ImageCacheBase.jvm_get_3 <- function(this, caller, width, height) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ImageCacheBase.jclass, "jm_get_3", ImageCacheBase.jvm_get_3)

ImageCacheBase.jvm_getWithKey_1 <- function(this, key) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ImageCacheBase.jclass, "jm_getWithKey_1", ImageCacheBase.jvm_getWithKey_1)

ImageCacheBase.jvm_createImage_3 <- function(this, caller, width, height) {
        return(JR.send(this$imageFactory, "jm_createImage_3", caller, width, height))
}
JR.defineMethod(ImageCacheBase.jclass, "jm_createImage_3", ImageCacheBase.jvm_createImage_3)

ImageCacheBase.jvm_createImageFromInputStream_2 <- function(this, key, inputStream) {
        return(JR.send(this$imageFactory, "jm_createImageFromInputStream_2", key, inputStream))
}
JR.defineMethod(ImageCacheBase.jclass, "jm_createImageFromInputStream_2", ImageCacheBase.jvm_createImageFromInputStream_2)

ImageCacheBase.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        {
            index <- JR.i32(this$nextIndex - 1)
            while (index >= 0) {
            width <- JR.aget(this$widths, index)
            height <- JR.aget(this$heights, index)
            total <- JR.send(JR.aget(this$listOfList, index), "jm_size_0")
            totalAvailable <- JR.send(JR.aget(this$availableListOfList, index), "jm_size_0")
            JR.send(stringBuffer, "jm_append_1", " w: ")
            JR.send(stringBuffer, "jm_appendint_1", width)
            JR.send(stringBuffer, "jm_append_1", " h: ")
            JR.send(stringBuffer, "jm_appendint_1", height)
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", total)
            JR.send(stringBuffer, "jm_append_1", " available: ")
            JR.send(stringBuffer, "jm_appendint_1", totalAvailable)
                index <- JR.i32(index - 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageCacheBase.jclass, "jm_toString_0", ImageCacheBase.jvm_toString_0)

ImageCacheBase.jvm_getHashtableP_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(ImageCacheBase.jclass, "jm_getHashtableP_0", ImageCacheBase.jvm_getHashtableP_0)

ImageCacheBase.jvm_init_1 <- function(this, image) {
}
JR.defineMethod(ImageCacheBase.jclass, "jm_init_1", ImageCacheBase.jvm_init_1)

ImageCacheBase.jvm_initProgress_0 <- function(this) {
}
JR.defineMethod(ImageCacheBase.jclass, "jm_initProgress_0", ImageCacheBase.jvm_initProgress_0)



