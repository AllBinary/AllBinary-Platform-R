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
    list(tsUtil = NULL, concurrentImageLoadingProcessor = NULL, commonStrings = NULL, commonSeps = NULL, resourceUtil = NULL, gameGlobalsFactory = NULL, gdResources = NULL, loadNowList = NULL, loadSoonList = NULL, loadList = NULL, loadAfterList = NULL, lock = NULL, firstTime = FALSE, totalLoaded = 0, progressEnded = FALSE, hasAnyLazyAnimationFactories = FALSE, processor = NULL, endProcessor = NULL, LOAD_IMAGE_FOR_ANIMATION = NULL), FALSE)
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
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$concurrentImageLoadingProcessor <- ConcurrentImageLoadingProcessor.jnew_1(this)
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$resourceUtil <- ResourceUtil.jm_getInstance_0()
    this$gameGlobalsFactory <- GameGlobalsFactory.jm_getInstance_0()
    this$gdResources <- GDResources.jm_getInstance_0()
    this$loadNowList <- BasicArrayListD.jnew_0()
    this$loadSoonList <- BasicArrayListD.jnew_0()
    this$loadList <- BasicArrayListD.jnew_0()
    this$loadAfterList <- BasicArrayListD.jnew_0()
    this$lock <- SynchObject.jnew_0()
    this$firstTime <- TRUE
    this$totalLoaded <- 0
    this$progressEnded <- FALSE
    this$hasAnyLazyAnimationFactories <- FALSE
    this$processor <- ImageCache_FirstProcessor.jnew_0()
    this$endProcessor <- Processor.jm_getInstance_0()
    this$LOAD_IMAGE_FOR_ANIMATION <- "Load Image Animation"
    invisible(NULL)
}

ImageCache.jinit_0 <- function(this) {
    ImageCacheBase.jinit_0(this)
    ImageCache.jfields(this)
    invisible(this)
}
ImageCache.jnew_0 <- function() { this <- JR.newObject(ImageCache.jclass); ImageCache.jinit_0(this); this }

ImageCache.jvm_firstProcess_0 <- function(this) {
        logUtil <- LogUtil.jm_getInstance_0()
        isHTML <- J2MEUtil.jm_isHTML_0()
        if (isHTML) {
            this$processor <- Processor.jm_getInstance_0()
            this$endProcessor <- ImageCache_HTMLEndProcessor.jnew_0()
        } else {
            this$processor <- ImageCache_NotHTMLProcessor.jnew_0()
            this$endProcessor <- ImageCache_NotHTMLEndProcessor.jnew_0()
            jcaught1 <- tryCatch({
                JR.send(this, "jm_runTask_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
                } else JR.throw(jcaught1)
            }
        }
}
JR.defineMethod(ImageCache.jclass, "jm_firstProcess_0", ImageCache.jvm_firstProcess_0)

ImageCache.jvm_addListener_1 <- function(this, renderer) {
}
JR.defineMethod(ImageCache.jclass, "jm_addListener_1", ImageCache.jvm_addListener_1)

ImageCache.jvm_waitForLoadNow_0 <- function(this) {
        if (this$firstTime) {
            abToGBUtil <- ABToGBUtil.jm_getInstance_0()
            abCanvas <- JR.get(abToGBUtil, "abCanvas")
            while (JR.send(this$loadNowList, "jm_isEmpty_0") && (!JR.send(abCanvas, "jm_isInitialized_0") || (JR.send(abCanvas, "jm_isInitialized_0") && this$hasAnyLazyAnimationFactories)) && !this$progressEnded) {
                Thread.jm_sleep_1(120)
            }
            this$firstTime <- FALSE
        }
}
JR.defineMethod(ImageCache.jclass, "jm_waitForLoadNow_0", ImageCache.jvm_waitForLoadNow_0)

ImageCache.jvm_loadImageForAnimation_0 <- function(this) {
        lazyImageRotationAnimation <- NULL
        {
            if (JR.send(this$loadNowList, "jm_isEmpty_0")) {
                JR.send(this$endProcessor, "jm_process_0")
                if (JR.send(this$loadSoonList, "jm_isEmpty_0")) {
                    if (JR.send(this$loadAfterList, "jm_isEmpty_0")) {
                        if (this$firstTime) {
                            invisible(NULL)
                        } else if (JR.get(this$gameGlobalsFactory, "newCanvas")) {
                            invisible(NULL)
                        } else {
                            JR.send(this, "jm_loadNextImage_0")
                        }
                        return(invisible(NULL))
                    } else {
                        lazyImageRotationAnimation <- JR.send(this$loadAfterList, "jm_get_1", 0)
                        if (JR.send(this, "jm_loadImageForLazyAnimation_1", lazyImageRotationAnimation)) {
                            JR.send(this$loadAfterList, "jm_remove_1", lazyImageRotationAnimation)
                        }
                    }
                } else {
                    lazyImageRotationAnimation <- JR.send(this$loadSoonList, "jm_get_1", 0)
                    if (JR.send(this, "jm_loadImageForLazyAnimation_1", lazyImageRotationAnimation)) {
                        JR.send(this$loadSoonList, "jm_remove_1", lazyImageRotationAnimation)
                    }
                }
                return(invisible(NULL))
            }
            lazyImageRotationAnimation <- JR.send(this$loadNowList, "jm_get_1", 0)
        }
        if (JR.send(this, "jm_loadImageForLazyAnimation_1", lazyImageRotationAnimation)) {
            {
                JR.send(this$loadNowList, "jm_remove_1", lazyImageRotationAnimation)
            }
            if (JR.get(lazyImageRotationAnimation, "layoutIndex") != 0) {
                list <- JR.send(this, "jm_getAssociated_1", lazyImageRotationAnimation)
                {
                    size <- JR.send(list, "jm_size_0")
                    if (size > 0) {
                        JR.send(this$loadSoonList, "jm_addAllList_1", list)
                    }
                }
            }
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            isHTML <- J2MEUtil.jm_isHTML_0()
            if (JR.send(this$loadNowList, "jm_isEmpty_0") && (!isHTML || this$firstTime)) {
                JR.send(progressCanvas, "jm_endFromInitialLazyLoadingComplete_0")
            } else {
                if (JR.irem(this$totalLoaded, 10) == 0) {
                    JR.send(progressCanvas, "jm_addNormalPortion_2", 1, this$LOAD_IMAGE_FOR_ANIMATION)
                }
            }
        }
}
JR.defineMethod(ImageCache.jclass, "jm_loadImageForAnimation_0", ImageCache.jvm_loadImageForAnimation_0)

ImageCache.jvm_loadImages_0 <- function(this) {
        while (!JR.send(this$loadList, "jm_isEmpty_0") || !JR.send(this$loadNowList, "jm_isEmpty_0")) {
            JR.send(this, "jm_loadImageForAnimations_0")
            JR.send(this, "jm_loadNextImage_0")
        }
}
JR.defineMethod(ImageCache.jclass, "jm_loadImages_0", ImageCache.jvm_loadImages_0)

ImageCache.jvm_loadImageForAnimations_0 <- function(this) {
        while (!JR.send(this$loadNowList, "jm_isEmpty_0")) {
            JR.send(this, "jm_loadImageForAnimation_0")
        }
}
JR.defineMethod(ImageCache.jclass, "jm_loadImageForAnimations_0", ImageCache.jvm_loadImageForAnimations_0)

ImageCache.jvm_loadRemainingAnimations_0 <- function(this) {
        while (!JR.send(this$loadAfterList, "jm_isEmpty_0") || !JR.send(this$loadNowList, "jm_isEmpty_0")) {
            while (!JR.send(this$loadNowList, "jm_isEmpty_0")) {
                JR.send(this, "jm_loadImageForAnimation_0")
            }
            lazyImageRotationAnimation <- NULL
            {
                if (!JR.send(this$loadAfterList, "jm_isEmpty_0")) {
                    lazyImageRotationAnimation <- JR.send(this$loadAfterList, "jm_removeAt_1", 0)
                }
            }
            if (!is.null(lazyImageRotationAnimation)) {
                JR.send(this, "jm_loadImageForLazyAnimation_1", lazyImageRotationAnimation)
            }
        }
}
JR.defineMethod(ImageCache.jclass, "jm_loadRemainingAnimations_0", ImageCache.jvm_loadRemainingAnimations_0)

ImageCache.jvm_loadImageForLazyAnimation_1 <- function(this, lazyImageRotationAnimation) {
        image <- JR.send(JR.get(lazyImageRotationAnimation, "animationInterfaceFactoryInterface"), "jm_getImage_0")
        if (JR.send(this, "jm_loadImage_1", image)) {
            JR.send(lazyImageRotationAnimation, "jm_setRealAnimation_0")
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(ImageCache.jclass, "jm_loadImageForLazyAnimation_1", ImageCache.jvm_loadImageForLazyAnimation_1)

ImageCache.jvm_loadNextImage_0 <- function(this) {
        image <- NULL
        {
            if (JR.send(this$loadList, "jm_size_0") == 0) {
                return(invisible(NULL))
            }
            image <- JR.send(this$loadList, "jm_removeAt_1", 0)
        }
        JR.send(this, "jm_loadImage_1", image)
}
JR.defineMethod(ImageCache.jclass, "jm_loadNextImage_0", ImageCache.jvm_loadNextImage_0)

ImageCache.jvm_loadImage_1 <- function(this, image) {
        if (JR.send(image, "jm_isReady_0")) {
            return(TRUE)
        } else {
            if (!is.null(JR.send(image, "jm_getImage_0"))) {
                if (JR.send(image, "jm_setReady_0")) {
                    if (JR.send(image, "jm_isReady_0")) {
                        this$totalLoaded <- JR.i32(this$totalLoaded + 1)
                        return(TRUE)
                    }
                }
            } else {
                key <- JR.send(image, "jm_getName_0")
                image2 <- JR.send(this, "jm_creatImage_1", key)
                if (JR.send(image2, "jm_isReady_0")) {
                    JR.send(this, "jm_init_2", image, image2)
                    return(TRUE)
                } else {
                    JR.send(image, "jm_setImage_1", JR.send(image2, "jm_getImage_0"))
                }
            }
        }
        return(FALSE)
}
JR.defineMethod(ImageCache.jclass, "jm_loadImage_1", ImageCache.jvm_loadImage_1)

ImageCache.jvm_init_2 <- function(this, image, image2) {
        JR.send(image, "jm_init_1", JR.send(image2, "jm_getImage_0"))
}
JR.defineMethod(ImageCache.jclass, "jm_init_2", ImageCache.jvm_init_2)

ImageCache.jvm_creatImage_1 <- function(this, key) {
        inputStream <- JR.send(this$resourceUtil, "jm_getResourceAsStream_1", key)
        image <- JR.send(ImageFactory.jm_getInstance_0(), "jm_createImageFromInputStream_1", inputStream)
        JR.send(image, "jm_setName_1", key)
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_creatImage_1", ImageCache.jvm_creatImage_1)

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
            if (this$nextIndex > JR.i32(JR.alength(this$widths) - 1)) {
                if (foundIndex == JR.i32(-1)) {
                    foundIndex <- this$nextIndex
                    JR.aset(this$widths, this$nextIndex, width)
                    JR.aset(this$heights, this$nextIndex, height)
                    this$nextIndex <- JR.i32(this$nextIndex + 1)
                }
                JR.send(JR.aget(this$listOfList, foundIndex), "jm_add_1", image)
            }
        }
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_get_3", ImageCache.jvm_get_3)

ImageCache.jvm_getWithKey_1 <- function(this, key) {
        image <- JR.send(this, "jm_getImage_1", key)
        if (JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
            inputStream <- NULL
            jcaught1 <- tryCatch({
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
            JR.send(this$hashtable, "jm_put_2", key, image)
        }
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_getWithKey_1", ImageCache.jvm_getWithKey_1)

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

ImageCache.jvm_createImageFromInputStream_2 <- function(this, key, inputStream) {
        gdLazyResources <- GDLazyResources.jm_getInstance_0()
        resourceStringArray <- JR.get(gdLazyResources, "requiredResourcesBeforeLoadingArray")
        size <- JR.alength(resourceStringArray)
        {
            index <- 0
            while (index < size) {
            if (JR.same(key, JR.aget(resourceStringArray, index))) {
                return(JR.send(this, "jm_creatImage_1", key))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_runTask_0")
        index <- JR.send(this, "jm_getIndex_1", key)
        width <- JR.aget(JR.get(gdLazyResources, "imageResourceWidthArray"), index)
        height <- JR.aget(JR.get(gdLazyResources, "imageResourceHeightArray"), index)
        image <- JR.send(this, "jm_createImageLater_3", key, width, height)
        {
            JR.send(this$loadList, "jm_add_1", image)
        }
        return(image)
}
JR.defineMethod(ImageCache.jclass, "jm_createImageFromInputStream_2", ImageCache.jvm_createImageFromInputStream_2)

ImageCache.jvm_createImageLater_3 <- function(this, key, width, height) {
        return(Image.jm_createImageLater_3(key, width, height))
}
JR.defineMethod(ImageCache.jclass, "jm_createImageLater_3", ImageCache.jvm_createImageLater_3)

ImageCache.jvm_getAssociated_1 <- function(this, lazyImageRotationAnimation) {
        list <- BasicArrayListD.jnew_0()
        {
            lazyImageRotationAnimation2 <- NULL
            size <- JR.send(this$loadAfterList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                lazyImageRotationAnimation2 <- JR.send(this$loadAfterList, "jm_get_1", index)
                if (JR.get(lazyImageRotationAnimation2, "instanceId") == JR.get(lazyImageRotationAnimation, "instanceId")) {
                    JR.send(list, "jm_add_1", lazyImageRotationAnimation2)
                }
                    index <- JR.i32(index + 1)
                }
            }
            size2 <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size2) {
                JR.send(this$loadAfterList, "jm_remove_1", JR.send(list, "jm_get_1", index))
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(list)
}
JR.defineMethod(ImageCache.jclass, "jm_getAssociated_1", ImageCache.jvm_getAssociated_1)

ImageCache.jvm_add_1 <- function(this, lazyImageRotationAnimation) {
        {
            JR.send(this$loadAfterList, "jm_add_1", lazyImageRotationAnimation)
        }
}
JR.defineMethod(ImageCache.jclass, "jm_add_1", ImageCache.jvm_add_1)

ImageCache.jvm_insertFirst_1 <- function(this, lazyImageRotationAnimation) {
        if (JR.send(this$loadNowList, "jm_contains_1", lazyImageRotationAnimation)) {
            invisible(NULL)
        } else {
            {
                JR.send(this$loadNowList, "jm_add_1", lazyImageRotationAnimation)
                JR.send(this$loadAfterList, "jm_remove_1", lazyImageRotationAnimation)
            }
        }
        JR.send(this, "jm_runTask_0")
}
JR.defineMethod(ImageCache.jclass, "jm_insertFirst_1", ImageCache.jvm_insertFirst_1)

ImageCache.jvm_progressEnded_0 <- function(this) {
        this$progressEnded <- TRUE
}
JR.defineMethod(ImageCache.jclass, "jm_progressEnded_0", ImageCache.jvm_progressEnded_0)

ImageCache.jvm_runTask_0 <- function(this) {
        JR.send(this$processor, "jm_process_0")
}
JR.defineMethod(ImageCache.jclass, "jm_runTask_0", ImageCache.jvm_runTask_0)

ImageCache.jvm_initProgress_0 <- function(this) {
        if (this$firstTime) {
            this$firstTime <- FALSE
        }
}
JR.defineMethod(ImageCache.jclass, "jm_initProgress_0", ImageCache.jvm_initProgress_0)

ImageCache.jvm_isLazy_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(ImageCache.jclass, "jm_isLazy_0", ImageCache.jvm_isLazy_0)

ImageCache_NotHTMLProcessor.jclass <- JR.newClass("ImageCache_NotHTMLProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
ImageCache_NotHTMLProcessor.jclinitDone <- FALSE
ImageCache_NotHTMLProcessor.jclinit <- function() {
    if (!ImageCache_NotHTMLProcessor.jclinitDone) {
        ImageCache_NotHTMLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCache_NotHTMLProcessor.jfields <- function(this) {
    invisible(NULL)
}
ImageCache_NotHTMLProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    ImageCache_NotHTMLProcessor.jfields(this)
    invisible(this)
}
ImageCache_NotHTMLProcessor.jnew_0 <- function() { this <- JR.newObject(ImageCache_NotHTMLProcessor.jclass); ImageCache_NotHTMLProcessor.jinit_0(this); this }

ImageCache_NotHTMLProcessor.jvm_process_0 <- function(this) {
            JR.send(this$concurrentImageLoadingProcessor, "jm_runTask_0")
}
JR.defineMethod(ImageCache_NotHTMLProcessor.jclass, "jm_process_0", ImageCache_NotHTMLProcessor.jvm_process_0)


ImageCache_NotHTMLEndProcessor.jclass <- JR.newClass("ImageCache_NotHTMLEndProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
ImageCache_NotHTMLEndProcessor.jclinitDone <- FALSE
ImageCache_NotHTMLEndProcessor.jclinit <- function() {
    if (!ImageCache_NotHTMLEndProcessor.jclinitDone) {
        ImageCache_NotHTMLEndProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCache_NotHTMLEndProcessor.jfields <- function(this) {
    invisible(NULL)
}
ImageCache_NotHTMLEndProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    ImageCache_NotHTMLEndProcessor.jfields(this)
    invisible(this)
}
ImageCache_NotHTMLEndProcessor.jnew_0 <- function() { this <- JR.newObject(ImageCache_NotHTMLEndProcessor.jclass); ImageCache_NotHTMLEndProcessor.jinit_0(this); this }

ImageCache_NotHTMLEndProcessor.jvm_process_0 <- function(this) {
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_endIfPaintedSinceStart_0")
}
JR.defineMethod(ImageCache_NotHTMLEndProcessor.jclass, "jm_process_0", ImageCache_NotHTMLEndProcessor.jvm_process_0)


ImageCache_HTMLEndProcessor.jclass <- JR.newClass("ImageCache_HTMLEndProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
ImageCache_HTMLEndProcessor.jclinitDone <- FALSE
ImageCache_HTMLEndProcessor.jclinit <- function() {
    if (!ImageCache_HTMLEndProcessor.jclinitDone) {
        ImageCache_HTMLEndProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCache_HTMLEndProcessor.jfields <- function(this) {
    invisible(NULL)
}
ImageCache_HTMLEndProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    ImageCache_HTMLEndProcessor.jfields(this)
    invisible(this)
}
ImageCache_HTMLEndProcessor.jnew_0 <- function() { this <- JR.newObject(ImageCache_HTMLEndProcessor.jclass); ImageCache_HTMLEndProcessor.jinit_0(this); this }

ImageCache_HTMLEndProcessor.jvm_process_0 <- function(this) {
            size <- JR.get(this$gdResources, "currentLayoutRequiredTotal")
            if (size == 0) {
                progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
                JR.send(progressCanvas, "jm_endIfPaintedSinceStart_0")
            } else if (this$totalLoaded > JR.idiv(size, 12)) {
                progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
                JR.send(progressCanvas, "jm_endIfPaintedSinceStart_0")
                this$endProcessor <- ImageCache_NotHTMLEndProcessor.jnew_0()
            }
}
JR.defineMethod(ImageCache_HTMLEndProcessor.jclass, "jm_process_0", ImageCache_HTMLEndProcessor.jvm_process_0)


ImageCache_FirstProcessor.jclass <- JR.newClass("ImageCache_FirstProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
ImageCache_FirstProcessor.jclinitDone <- FALSE
ImageCache_FirstProcessor.jclinit <- function() {
    if (!ImageCache_FirstProcessor.jclinitDone) {
        ImageCache_FirstProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCache_FirstProcessor.jfields <- function(this) {
    invisible(NULL)
}
ImageCache_FirstProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    ImageCache_FirstProcessor.jfields(this)
    invisible(this)
}
ImageCache_FirstProcessor.jnew_0 <- function() { this <- JR.newObject(ImageCache_FirstProcessor.jclass); ImageCache_FirstProcessor.jinit_0(this); this }

ImageCache_FirstProcessor.jvm_process_0 <- function(this) {
            JR.send(this, "jm_firstProcess_0")
}
JR.defineMethod(ImageCache_FirstProcessor.jclass, "jm_process_0", ImageCache_FirstProcessor.jvm_process_0)




