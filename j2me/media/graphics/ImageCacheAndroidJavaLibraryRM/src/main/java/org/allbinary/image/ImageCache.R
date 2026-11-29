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

ImageCache.jclass <- JR.newClass("ImageCache", function() ImageCacheBase.jclass, function() list(),
    list(commonStrings = NULL, systemWrapper = NULL, tsUtil = NULL), FALSE)
ImageCache.jcell_NULL_IMAGE_CACHE <- NULL
ImageCache.jclinitDone <- FALSE
ImageCache.jclinit <- function() {
    if (!ImageCache.jclinitDone) {
        ImageCache.jclinitDone <<- TRUE
        ImageCache.jcell_NULL_IMAGE_CACHE <<- ImageCache.jnew_0()
    }
    invisible(NULL)
}
ImageCache.jstatic_NULL_IMAGE_CACHE <- function() { ImageCache.jclinit(); ImageCache.jcell_NULL_IMAGE_CACHE }
ImageCache.jsetstatic_NULL_IMAGE_CACHE <- function(jvalue) { ImageCache.jclinit(); ImageCache.jcell_NULL_IMAGE_CACHE <<- jvalue; invisible(jvalue) }

ImageCache.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$systemWrapper <- ABSystemWrapper.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageCache.jinit_0 <- function(this) {
    ImageCacheBase.jinit_0(this)
    ImageCache.jfields(this)
    invisible(this)
}
ImageCache.jnew_0 <- function() { this <- JR.newObject(ImageCache.jclass); ImageCache.jinit_0(this); this }

ImageCache.jvm_addListener_1 <- function(this, renderer) {
}
JR.defineMethod(ImageCache.jclass, "jm_addListener_1", ImageCache.jvm_addListener_1)

ImageCache.jvm_getIndex_1 <- function(this, key) {
        gdResources <- GDResources.jm_getInstance_0()
        resourceStringArray <- JR.get(gdResources, "resourceStringArray")
        size <- JR.alength(resourceStringArray)
        {
            index <- 0
            while (index < size) {
            if (JR.same(JR.aget(resourceStringArray, index), key)) {
                return(index)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "unable to find key: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", key))), this, JR.get(this$commonStrings, "RUN"))
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ImageCache.jclass, "jm_getIndex_1", ImageCache.jvm_getIndex_1)

ImageCache.jvm_get_3 <- function(this, caller, width, height) {
        foundIndex <- JR.send(this, "jm_getIndexWH_2", width, height)
        image <- JR.send(this, "jm_getFromAvailable_3", foundIndex, width, height)
        if (JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
            this$volume <- JR.i32(this$volume + (JR.imul(width, height)))
            if (this$volume > 32000) {
                JR.send(this$tsUtil, "jm_gc_0")
                this$volume <- 0
            }
            image <- JR.send(this, "jm_createImage_3", caller, width, height)
            if (foundIndex == JR.i32(-1)) {
                foundIndex <- this$nextIndex
                JR.aset(this$widths, this$nextIndex, width)
                JR.aset(this$heights, this$nextIndex, height)
                this$nextIndex <- JR.i32(this$nextIndex + 1)
            }
            JR.send(JR.aget(this$listOfList, foundIndex), "jm_add_1", image)
        }
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_get_3", ImageCache.jvm_get_3)

ImageCache.jvm_getWithKey_1 <- function(this, key) {
        resourceUtil <- ResourceUtil.jm_getInstance_0()
        resourceId <- JR.send(resourceUtil, "jm_getResourceId_1", key)
        image <- JR.send(this, "jm_getImage_1", resourceId)
        if (JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
            inputStream <- JR.send(resourceUtil, "jm_getResourceAsStream_1", key)
            jcaught1 <- tryCatch({
                JR.send(this$logUtil, "jm_putF_3", Memory.jm_getInfo_0(), this, JR.get(this$commonStrings, "GET"))
                image <- JR.send(this, "jm_createImageFromInputStream_2", key, inputStream)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", "Exception: Trying Again After GC", this, JR.get(this$commonStrings, "GET"), e)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "InputStream: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", inputStream))), this, JR.get(this$commonStrings, "GET"))
                JR.send(this$tsUtil, "jm_gc_0")
                JR.send(this$tsUtil, "jm_gc_0")
                JR.send(this$logUtil, "jm_putF_3", Memory.jm_getInfo_0(), this, JR.get(this$commonStrings, "GET"))
                Thread.jm_sleep_1(100)
                image <- JR.send(this, "jm_createImageFromInputStream_2", key, inputStream)
                } else JR.throw(jcaught1)
            }
            JR.send(inputStream, "jm_close_0")
            JR.send(this$hashtable, "jm_put_2", resourceId, image)
        }
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_getWithKey_1", ImageCache.jvm_getWithKey_1)

ImageCache.jvm_runTask_0 <- function(this) {
}
JR.defineMethod(ImageCache.jclass, "jm_runTask_0", ImageCache.jvm_runTask_0)

ImageCache.jvm_isLazy_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ImageCache.jclass, "jm_isLazy_0", ImageCache.jvm_isLazy_0)



