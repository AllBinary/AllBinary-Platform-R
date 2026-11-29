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
# package org.allbinary.graphics.canvas.transition.progress

AndroidBasicTitleProgressBar.jclass <- JR.newClass("AndroidBasicTitleProgressBar", function() ProgressCanvas.jclass, function() list(DisplayChangeEventListener.jclass),
    list(showTitleProgressBarRunnable = NULL, dismissTitleProgressBarRunnable = NULL, titleProgressDialogPortionSetProgressRunnable = NULL, titleProgressDialogSetProgressRunnable = NULL, midletActivity = NULL, portion = 0, IMAGE = NULL, image = NULL, animation = NULL), FALSE)
AndroidBasicTitleProgressBar.jcell_RESOURCE <- NULL
AndroidBasicTitleProgressBar.jcell_background <- 0
AndroidBasicTitleProgressBar.jclinitDone <- FALSE
AndroidBasicTitleProgressBar.jclinit <- function() {
    if (!AndroidBasicTitleProgressBar.jclinitDone) {
        AndroidBasicTitleProgressBar.jclinitDone <<- TRUE
        AndroidBasicTitleProgressBar.jcell_RESOURCE <<- "ProgressImage"
    }
    invisible(NULL)
}
AndroidBasicTitleProgressBar.jstatic_RESOURCE <- function() { AndroidBasicTitleProgressBar.jclinit(); AndroidBasicTitleProgressBar.jcell_RESOURCE }
AndroidBasicTitleProgressBar.jsetstatic_RESOURCE <- function(jvalue) { AndroidBasicTitleProgressBar.jclinit(); AndroidBasicTitleProgressBar.jcell_RESOURCE <<- jvalue; invisible(jvalue) }
AndroidBasicTitleProgressBar.jstatic_background <- function() { AndroidBasicTitleProgressBar.jclinit(); AndroidBasicTitleProgressBar.jcell_background }
AndroidBasicTitleProgressBar.jsetstatic_background <- function(jvalue) { AndroidBasicTitleProgressBar.jclinit(); AndroidBasicTitleProgressBar.jcell_background <<- jvalue; invisible(jvalue) }

AndroidBasicTitleProgressBar.jfields <- function(this) {
    this$showTitleProgressBarRunnable <- NullRunnable.jm_getInstance_0()
    this$dismissTitleProgressBarRunnable <- NullRunnable.jm_getInstance_0()
    this$titleProgressDialogPortionSetProgressRunnable <- NullRunnable.jm_getInstance_0()
    this$titleProgressDialogSetProgressRunnable <- NullRunnable.jm_getInstance_0()
    this$midletActivity <- AndroidUtil.jstatic_NULL_ACTIVITY()
    this$portion <- 0
    this$IMAGE <- JR.newArray(NULL, 4)
    this$image <- NullImage.jstatic_NULL_IMAGE()
    this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
}

AndroidBasicTitleProgressBar.jinit_3 <- function(this, title, backgroundBasicColor, foregroundBasicColor) {
        ProgressCanvas.jinit_3(this, title, backgroundBasicColor, foregroundBasicColor)
        AndroidBasicTitleProgressBar.jfields(this)
        JR.send(this, "jm_init_0")
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        size <- JR.alength(this$IMAGE)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$IMAGE, index, NullImage.jstatic_NULL_IMAGE())
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
AndroidBasicTitleProgressBar.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AndroidBasicTitleProgressBar.jclass); AndroidBasicTitleProgressBar.jinit_3(this, jp1, jp2, jp3); this }

AndroidBasicTitleProgressBar.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (AndroidBasicTitleProgressBar.jstatic_background() != 0) {
                JR.send(ResourceUtil.jm_getInstance_0(), "jm_addResource_2", AndroidBasicTitleProgressBar.jstatic_RESOURCE(), AndroidBasicTitleProgressBar.jstatic_background())
                GameFeatureImageCacheFactory.jm_init_0()
                this$image <- JR.send(ImageCacheFactory.jm_getInstance_0(), "jm_getWithKey_1", AndroidBasicTitleProgressBar.jstatic_RESOURCE())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_init_0", AndroidBasicTitleProgressBar.jvm_init_0)

AndroidBasicTitleProgressBar.jvm_initActivity_1 <- function(this, activity) {
        jcaught1 <- tryCatch({
            if (!JR.same(this$midletActivity, activity)) {
                this$midletActivity <- activity
                this$showTitleProgressBarRunnable <- ShowTitleProgressBarRunnable.jnew_2(this$midletActivity, this)
                this$dismissTitleProgressBarRunnable <- DismissTitleProgressBarRunnable.jnew_2(this$midletActivity, this)
                this$titleProgressDialogSetProgressRunnable <- TitleProgressBarSetProgressRunnable.jnew_2(this$midletActivity, this)
                this$titleProgressDialogPortionSetProgressRunnable <- TitleProgressBarPortionSetProgressRunnable.jnew_2(this$midletActivity, this)
                JR.send(this, "jm_loadProgressImages_0")
            }
            JR.send(this, "jm_updateCurrent_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_initActivity_1", AndroidBasicTitleProgressBar.jvm_initActivity_1)

AndroidBasicTitleProgressBar.jvm_updateCurrent_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!JR.send(this, "jm_isBackground_0")) {
                this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
            } else if (AndroidBasicTitleProgressBar.jstatic_background() != 0) {
                displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
                currentImage <- NULL
                if (JR.send(displayInfo, "jm_isPortrait_0")) {
                    currentImage <- JR.send(this, "jm_getImage_1", 0)
                } else {
                    currentImage <- JR.send(this, "jm_getImage_1", 2)
                }
                if (is.null(currentImage)) {
                    this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
                } else {
                    this$animation <- ImageAnimation.jnew_2(currentImage, AnimationBehavior.jm_getInstance_0())
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_updateCurrent_0", AndroidBasicTitleProgressBar.jvm_updateCurrent_0)

AndroidBasicTitleProgressBar.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_onEvent_1", AndroidBasicTitleProgressBar.jvm_onEvent_1)

AndroidBasicTitleProgressBar.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_loadProgressImages_0")
            JR.send(this, "jm_updateCurrent_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"))
            this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_onDisplayChangeEvent_1", AndroidBasicTitleProgressBar.jvm_onDisplayChangeEvent_1)

AndroidBasicTitleProgressBar.jvm_loadProgressImages_0 <- function(this) {
        jcaught1 <- tryCatch({
            displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
            lastWidth <- JR.send(displayInfo, "jm_getLastWidth_0")
            lastHeight <- JR.send(displayInfo, "jm_getLastHeight_0")
            if (JR.send(displayInfo, "jm_isPortraitWH_2", lastWidth, lastHeight)) {
                JR.send(this, "jm_setImages_3", 0, lastWidth, lastHeight)
            } else {
                JR.send(this, "jm_setImages_3", 2, lastWidth, lastHeight)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IllegalArgumentException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.concat("IllegalArgumentException ", JR.str(JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, "loadProgressImages")
            this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "EXCEPTION_LABEL")), JR.str(JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, "loadProgressImages")
            this$animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_loadProgressImages_0", AndroidBasicTitleProgressBar.jvm_loadProgressImages_0)

AndroidBasicTitleProgressBar.jvm_isInitialized_0 <- function(this) {
        if (!JR.same(this$midletActivity, AndroidUtil.jstatic_NULL_ACTIVITY())) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_isInitialized_0", AndroidBasicTitleProgressBar.jvm_isInitialized_0)

AndroidBasicTitleProgressBar.jvm_start_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "START_METHOD_NAME"))
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_start_0")
            JR.send(this$midletActivity, "jm_runOnUiThread_1", this$showTitleProgressBarRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "START_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_start_0", AndroidBasicTitleProgressBar.jvm_start_0)

AndroidBasicTitleProgressBar.jvm_end_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "END_METHOD_NAME"))
            JR.send(this$midletActivity, "jm_runOnUiThread_1", this$dismissTitleProgressBarRunnable)
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_end_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "END_METHOD_NAME"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_end_0", AndroidBasicTitleProgressBar.jvm_end_0)

AndroidBasicTitleProgressBar.jvm_addEarlyPortion_3 <- function(this, value, text, index) {
        jcaught1 <- tryCatch({
            this$portion <- value
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_addEarlyPortion_3", value, text, index)
            if (!JR.same(this$midletActivity, AndroidUtil.jstatic_NULL_ACTIVITY())) {
                JR.send(this$midletActivity, "jm_runOnUiThread_1", this$titleProgressDialogPortionSetProgressRunnable)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$ADD_PORTION, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_addEarlyPortion_3", AndroidBasicTitleProgressBar.jvm_addEarlyPortion_3)

AndroidBasicTitleProgressBar.jvm_addPortion_3 <- function(this, value, text, index) {
        jcaught1 <- tryCatch({
            this$portion <- value
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_addPortion_3", value, text, index)
            JR.send(this$midletActivity, "jm_runOnUiThread_1", this$titleProgressDialogPortionSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$ADD_PORTION, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_addPortion_3", AndroidBasicTitleProgressBar.jvm_addPortion_3)

AndroidBasicTitleProgressBar.jvm_addNormalPortion_2 <- function(this, value, text) {
        jcaught1 <- tryCatch({
            this$portion <- value
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_addNormalPortion_2", value, text)
            JR.send(this$midletActivity, "jm_runOnUiThread_1", this$titleProgressDialogPortionSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$ADD_PORTION, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_addNormalPortion_2", AndroidBasicTitleProgressBar.jvm_addNormalPortion_2)

AndroidBasicTitleProgressBar.jvm_setValue_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_setValue_1", value)
            JR.send(this$midletActivity, "jm_runOnUiThread_1", this$titleProgressDialogSetProgressRunnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setValue", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_setValue_1", AndroidBasicTitleProgressBar.jvm_setValue_1)

AndroidBasicTitleProgressBar.jvm_waitUntilDisplayed_0 <- function(this) {
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_waitUntilDisplayed_0", AndroidBasicTitleProgressBar.jvm_waitUntilDisplayed_0)

AndroidBasicTitleProgressBar.jvm_setImages_3 <- function(this, index, lastWidth, lastHeight) {
        image <- this$image
        if (!JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
            if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "FULL_SCREEN"))) {
                if (JR.same(JR.aget(this$IMAGE, index), NullImage.jstatic_NULL_IMAGE())) {
                    JR.aset(this$IMAGE, index, JR.send(ImageScaleUtil.jm_getInstance_0(), "jm_createImage2_7", ImageCacheFactory.jm_getInstance_0(), image, lastWidth, JR.send(image, "jm_getWidth_0"), lastHeight - 20, JR.send(image, "jm_getHeight_0"), FALSE))
                }
            } else {
                nextIndex <- JR.i32(index + 1)
                if (JR.same(JR.aget(this$IMAGE, nextIndex), NullImage.jstatic_NULL_IMAGE())) {
                    JR.aset(this$IMAGE, nextIndex, JR.send(ImageScaleUtil.jm_getInstance_0(), "jm_createImage2_7", ImageCacheFactory.jm_getInstance_0(), image, lastWidth, JR.send(image, "jm_getWidth_0"), lastHeight - 28, JR.send(image, "jm_getHeight_0"), FALSE))
                }
            }
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_setImages_3", AndroidBasicTitleProgressBar.jvm_setImages_3)

AndroidBasicTitleProgressBar.jvm_initOpenGL_1 <- function(this, graphics) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        this$image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_getWithKey_1", AndroidBasicTitleProgressBar.jstatic_RESOURCE())
        preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
        size <- JR.alength(this$IMAGE)
        {
            index <- 0
            while (index < size) {
            if (!JR.same(JR.aget(this$IMAGE, index), NullImage.jstatic_NULL_IMAGE())) {
                JR.aset(this$IMAGE, index, JR.send(preResourceImageUtil, "jm_encapsulate_1", JR.aget(this$IMAGE, index)))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_updateCurrent_0")
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_initOpenGL_1", AndroidBasicTitleProgressBar.jvm_initOpenGL_1)

AndroidBasicTitleProgressBar.jvm_update_1 <- function(this, graphics) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "UPDATE"))
        JR.send(this, "jm_initOpenGL_1", graphics)
        this$image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_getWithKey_1", AndroidBasicTitleProgressBar.jstatic_RESOURCE())
        preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
        size <- JR.alength(this$IMAGE)
        {
            index <- 0
            while (index < size) {
            if (!JR.same(JR.aget(this$IMAGE, index), NullImage.jstatic_NULL_IMAGE())) {
                JR.send(preResourceImageUtil, "jm_update_2", graphics, JR.aget(this$IMAGE, index))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_update_1", AndroidBasicTitleProgressBar.jvm_update_1)

AndroidBasicTitleProgressBar.jvm_getImage_1 <- function(this, index) {
        image <- NullImage.jstatic_NULL_IMAGE()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "FULL_SCREEN"))) {
            image <- JR.aget(this$IMAGE, index)
        } else {
            image <- JR.aget(this$IMAGE, JR.i32(index + 1))
        }
        return(image)
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_getImage_1", AndroidBasicTitleProgressBar.jvm_getImage_1)

AndroidBasicTitleProgressBar.jvm_paint2_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            JR.send(this$animation, "jm_paintXY_3", graphics, 0, 20)
            JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_paint2_1", graphics)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "PAINT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_paint2_1", AndroidBasicTitleProgressBar.jvm_paint2_1)

AndroidBasicTitleProgressBar.jm_setBackgroundResource_1 <- function(background) {
        AndroidBasicTitleProgressBar.jsetstatic_background(background)
}

AndroidBasicTitleProgressBar.jvm_setBackground_1 <- function(this, background) {
        JR.sendSuper(AndroidBasicTitleProgressBar.jclass, this, "jm_setBackground_1", background)
        JR.send(this, "jm_updateCurrent_0")
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_setBackground_1", AndroidBasicTitleProgressBar.jvm_setBackground_1)

AndroidBasicTitleProgressBar.jvm_setPortion_1 <- function(this, portion) {
        this$portion <- portion
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_setPortion_1", AndroidBasicTitleProgressBar.jvm_setPortion_1)

AndroidBasicTitleProgressBar.jvm_getPortion_0 <- function(this) {
        return(this$portion)
}
JR.defineMethod(AndroidBasicTitleProgressBar.jclass, "jm_getPortion_0", AndroidBasicTitleProgressBar.jvm_getPortion_0)



