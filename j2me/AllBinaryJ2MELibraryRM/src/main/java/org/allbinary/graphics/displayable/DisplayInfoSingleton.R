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
# package org.allbinary.graphics.displayable

DisplayInfoSingleton.jclass <- JR.newClass("DisplayInfoSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonLabels = NULL, commonSeps = NULL, commonStrings = NULL, ORIENTATION = NULL, ADJUSTING_FOR_SCALING_IN_PORTRAIT = NULL, ADJUSTING_FOR_SCALING_IN_LANDSCAPE = NULL, last = NULL, lastHalf = NULL, full = NULL, top = 0, left = 0, xOffset = 0, yOffset = 0, scaleLargestTo = 0, WIDTH = 0, HEIGHT = 0, CUSTOM_WIDTH = 0, CUSTOM_HEIGHT = 0, scalableListener = NULL, displayRatio = 0, ratio = 0, SET_LAST_SIZE_METHOD_NAME = NULL, FULL_WIDTH = NULL, FULL_HEIGHT = NULL, LAST_WIDTH = NULL, LAST_HEIGHT = NULL, PORTRAIT = NULL, LANDSCAPE = NULL, displayChangeEvent = NULL, FIRE_METHOD_NAME = NULL, REASON = NULL, UPDATE_FROM_ORIENTATION_CHANGE = NULL, list = NULL, DISPLAY_INFO = NULL, FULL = NULL, LAST = NULL, LAST_HALF = NULL), FALSE)
DisplayInfoSingleton.jcell_SINGLETON <- NULL
DisplayInfoSingleton.jclinitDone <- FALSE
DisplayInfoSingleton.jclinit <- function() {
    if (!DisplayInfoSingleton.jclinitDone) {
        DisplayInfoSingleton.jclinitDone <<- TRUE
        DisplayInfoSingleton.jcell_SINGLETON <<- DisplayInfoSingleton.jnew_0()
    }
    invisible(NULL)
}
DisplayInfoSingleton.jstatic_SINGLETON <- function() { DisplayInfoSingleton.jclinit(); DisplayInfoSingleton.jcell_SINGLETON }
DisplayInfoSingleton.jsetstatic_SINGLETON <- function(jvalue) { DisplayInfoSingleton.jclinit(); DisplayInfoSingleton.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

DisplayInfoSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonLabels <- CommonLabels.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$ORIENTATION <- "ORIENTATION"
    this$ADJUSTING_FOR_SCALING_IN_PORTRAIT <- "Adjusting for Scaling in portrait display ratio: "
    this$ADJUSTING_FOR_SCALING_IN_LANDSCAPE <- "Adjusting for Scaling in landscape display ratio: "
    this$last <- JR.newArray(0, 4)
    this$lastHalf <- JR.newArray(0, 4)
    this$full <- JR.newArray(0, 4)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$WIDTH <- 0
    this$HEIGHT <- 1
    this$CUSTOM_WIDTH <- 2
    this$CUSTOM_HEIGHT <- 3
    this$scalableListener <- BaseScalable.jnew_0()
    invisible(NULL)
    this$ratio <- 1.0
    this$SET_LAST_SIZE_METHOD_NAME <- "setLastSize"
    this$FULL_WIDTH <- " FullWidth: "
    this$FULL_HEIGHT <- " FullHeight: "
    this$LAST_WIDTH <- "LastWidth: "
    this$LAST_HEIGHT <- " LastHeight: "
    this$PORTRAIT <- "Portrait"
    this$LANDSCAPE <- "Landscape"
    this$displayChangeEvent <- DisplayChangeEvent.jnew_1(this)
    this$FIRE_METHOD_NAME <- "fire"
    this$REASON <- "reason: "
    this$UPDATE_FROM_ORIENTATION_CHANGE <- "Updating from Orientation Change "
    this$list <- BasicArrayListD.jnew_0()
    this$DISPLAY_INFO <- "Display Info: "
    this$FULL <- "full"
    this$LAST <- "last"
    this$LAST_HALF <- "lastHalf"
    invisible(NULL)
}

DisplayInfoSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DisplayInfoSingleton.jfields(this)
        size <- JR.alength(this$last)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$last, index, 0)
            JR.aset(this$lastHalf, index, 0)
            JR.aset(this$full, index, 0)
                index <- JR.i32(index + 1)
            }
        }
        if (AndroidUtil.jm_isAndroid_0()) {
            this$scaleLargestTo <- 640
        } else {
            this$scaleLargestTo <- 1080
        }
    invisible(this)
}
DisplayInfoSingleton.jnew_0 <- function() { this <- JR.newObject(DisplayInfoSingleton.jclass); DisplayInfoSingleton.jinit_0(this); this }

DisplayInfoSingleton.jm_getInstance_0 <- function() {
        return(DisplayInfoSingleton.jstatic_SINGLETON())
}

DisplayInfoSingleton.jvm_getLastHalf_0 <- function(this) {
        return(this$lastHalf)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLastHalf_0", DisplayInfoSingleton.jvm_getLastHalf_0)

DisplayInfoSingleton.jvm_getLast_0 <- function(this) {
        return(this$last)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLast_0", DisplayInfoSingleton.jvm_getLast_0)

DisplayInfoSingleton.jvm_getFull_0 <- function(this) {
        return(this$full)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getFull_0", DisplayInfoSingleton.jvm_getFull_0)

DisplayInfoSingleton.jvm_getScaleLargestTo_0 <- function(this) {
        return(this$scaleLargestTo)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getScaleLargestTo_0", DisplayInfoSingleton.jvm_getScaleLargestTo_0)

DisplayInfoSingleton.jvm_setScaleLargestTo_1 <- function(this, scaleLargestTo) {
        this$scaleLargestTo <- scaleLargestTo
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setScaleLargestTo_1", DisplayInfoSingleton.jvm_setScaleLargestTo_1)

DisplayInfoSingleton.jvm_setLastSize_3 <- function(this, aLastWidth, aLastHeight, reason) {
        if (JR.aget(this$full, this$WIDTH) != aLastWidth || JR.aget(this$full, this$HEIGHT) != aLastHeight) {
            JR.send(this, "jm_setLastSizeForce_3", aLastWidth, aLastHeight, reason)
        }
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setLastSize_3", DisplayInfoSingleton.jvm_setLastSize_3)

DisplayInfoSingleton.jvm_setLastSizeForce_3 <- function(this, aLastWidth, aLastHeight, reason) {
        stringMaker <- StringMaker.jnew_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", reason)), this, this$SET_LAST_SIZE_METHOD_NAME)
        aFullWidth <- aLastWidth
        aFullHeight <- aLastHeight
        JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", this$FULL_WIDTH), "jm_appendint_1", aFullWidth), "jm_append_1", this$FULL_HEIGHT), "jm_appendint_1", aFullHeight), "jm_append_1", JR.send(this, "jm_toString_0"))), this, this$SET_LAST_SIZE_METHOD_NAME)
        operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
        if (JR.send(operatingSystemInterface, "jm_isOverScan_0")) {
            aLastWidth <- JR.idiv(JR.imul(aLastWidth, JR.send(operatingSystemInterface, "jm_getOverScanXPercent_0")), 100)
            aLastHeight <- JR.idiv(JR.imul(aLastHeight, JR.send(operatingSystemInterface, "jm_getOverScanYPercent_0")), 100)
        }
        if (JR.send(operatingSystemInterface, "jm_isScalable_0")) {
            if (JR.send(this, "jm_isPortraitWH_2", aLastWidth, aLastHeight)) {
                if (aLastHeight > this$scaleLargestTo) {
                    this$displayRatio <- this$scaleLargestTo / aLastHeight
                    this$ratio <- aLastHeight / this$scaleLargestTo
                    JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$ADJUSTING_FOR_SCALING_IN_PORTRAIT), "jm_appendfloat_1", this$displayRatio)), this, this$SET_LAST_SIZE_METHOD_NAME)
                    aLastWidth <- JR.d2i((aLastWidth * this$displayRatio))
                    aLastHeight <- JR.d2i((aLastHeight * this$displayRatio))
                    JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                } else {
                    this$ratio <- 1.0
                    JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                }
            } else {
                if (aLastWidth > this$scaleLargestTo) {
                    this$displayRatio <- this$scaleLargestTo / aLastWidth
                    this$ratio <- aLastWidth / this$scaleLargestTo
                    JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$ADJUSTING_FOR_SCALING_IN_LANDSCAPE), "jm_appendfloat_1", this$displayRatio)), this, this$SET_LAST_SIZE_METHOD_NAME)
                    aLastWidth <- JR.d2i((aLastWidth * this$displayRatio))
                    aLastHeight <- JR.d2i((aLastHeight * this$displayRatio))
                    JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                } else {
                    this$ratio <- 1.0
                    JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                }
            }
        }
        JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", this$LAST_WIDTH), "jm_appendint_1", aLastWidth), "jm_append_1", this$LAST_HEIGHT), "jm_appendint_1", aLastHeight)), this, this$SET_LAST_SIZE_METHOD_NAME)
        this$xOffset <- JR.i32(aFullWidth - aLastWidth)
        this$yOffset <- JR.i32(aFullHeight - aLastHeight)
        this$left <- JR.send(this$scalableListener, "jm_getLeft_1", this$xOffset)
        this$top <- JR.send(this$scalableListener, "jm_getTop_1", this$yOffset)
        JR.aset(this$full, this$WIDTH, aFullWidth)
        JR.aset(this$full, this$HEIGHT, aFullHeight)
        JR.aset(this$last, this$WIDTH, aLastWidth)
        JR.aset(this$lastHalf, this$WIDTH, (JR.shr(JR.aget(this$last, this$WIDTH), 1)))
        JR.aset(this$last, this$HEIGHT, aLastHeight)
        JR.aset(this$lastHalf, this$HEIGHT, (JR.shr(JR.aget(this$last, this$HEIGHT), 1)))
        JR.send(SWTJOGLProcessor.jm_getInstance_0(), "jm_setCustom_3", aLastWidth, aLastHeight, this$ratio)
        JR.send(this, "jm_add_1", this$SET_LAST_SIZE_METHOD_NAME)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setLastSizeForce_3", DisplayInfoSingleton.jvm_setLastSizeForce_3)

DisplayInfoSingleton.jvm_isPortraitWH_2 <- function(this, lastWidth, lastHeight) {
        if (lastHeight > lastWidth) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_isPortraitWH_2", DisplayInfoSingleton.jvm_isPortraitWH_2)

DisplayInfoSingleton.jvm_isPortrait_0 <- function(this) {
        return(JR.send(this, "jm_isPortraitWH_2", JR.aget(this$last, this$WIDTH), JR.aget(this$last, this$HEIGHT)))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_isPortrait_0", DisplayInfoSingleton.jvm_isPortrait_0)

DisplayInfoSingleton.jvm_add_1 <- function(this, reason) {
        stringMaker <- StringMaker.jnew_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$REASON), "jm_append_1", reason)), this, this$FIRE_METHOD_NAME)
        JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_toStringAppend_1", stringMaker), this, this$FIRE_METHOD_NAME)
        JR.send(this$list, "jm_add_1", reason)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_add_1", DisplayInfoSingleton.jvm_add_1)

DisplayInfoSingleton.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this$list, "jm_size_0") > 0) {
                JR.send(this, "jm_processForced_0")
            }
            JR.send(this$list, "jm_clear_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this, this$FIRE_METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_process_0", DisplayInfoSingleton.jvm_process_0)

DisplayInfoSingleton.jvm_processForced_0 <- function(this) {
        jcaught1 <- tryCatch({
            swtJOGLProcessor <- SWTJOGLProcessor.jm_getInstance_0()
            JR.send(swtJOGLProcessor, "jm_clear_0")
            JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$displayChangeEvent)
            JR.send(LastDisplayChangeEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$displayChangeEvent)
            JR.send(swtJOGLProcessor, "jm_onSurfaceChanged_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this, this$FIRE_METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_processForced_0", DisplayInfoSingleton.jvm_processForced_0)

DisplayInfoSingleton.jvm_update_2 <- function(this, displayable, reason) {
        aLastWidth <- JR.send(displayable, "jm_getWidth_0")
        aLastHeight <- JR.send(displayable, "jm_getHeight_0")
        aFullWidth <- aLastWidth
        aFullHeight <- aLastHeight
        stringMaker <- StringMaker.jnew_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", reason), "jm_append_1", this$LAST_WIDTH), "jm_appendint_1", aLastWidth), "jm_append_1", this$LAST_HEIGHT), "jm_appendint_1", aLastHeight), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.send(this, "jm_toString_0"))), this, JR.get(this$commonStrings, "UPDATE"))
        if (aLastWidth > 0 && aLastHeight > 0) {
            features <- Features.jm_getInstance_0()
            openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
            if (!JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL")) || JR.aget(this$last, this$WIDTH) != aLastWidth || JR.aget(this$last, this$HEIGHT) != aLastHeight) {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(stringMaker, "jm_append_1", this$UPDATE_FROM_ORIENTATION_CHANGE)), this, JR.get(this$commonStrings, "UPDATE"))
                operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
                if (JR.send(operatingSystemInterface, "jm_isOverScan_0")) {
                    aLastWidth <- JR.idiv(JR.imul(aLastWidth, JR.send(operatingSystemInterface, "jm_getOverScanXPercent_0")), 100)
                    aLastHeight <- JR.idiv(JR.imul(aLastHeight, JR.send(operatingSystemInterface, "jm_getOverScanYPercent_0")), 100)
                }
                if (JR.send(operatingSystemInterface, "jm_isScalable_0")) {
                    if (JR.send(this, "jm_isPortraitWH_2", aLastWidth, aLastHeight)) {
                        if (aLastHeight > this$scaleLargestTo) {
                            this$displayRatio <- this$scaleLargestTo / aLastHeight
                            this$ratio <- aLastHeight / this$scaleLargestTo
                            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$ADJUSTING_FOR_SCALING_IN_PORTRAIT), "jm_appendfloat_1", this$displayRatio)), this, JR.get(this$commonStrings, "UPDATE"))
                            aLastWidth <- JR.d2i((aLastWidth * this$displayRatio))
                            aLastHeight <- JR.d2i((aLastHeight * this$displayRatio))
                            JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                        } else {
                            this$ratio <- 1.0
                            JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                        }
                    } else {
                        if (aLastWidth > this$scaleLargestTo) {
                            this$displayRatio <- this$scaleLargestTo / aLastWidth
                            this$ratio <- aLastWidth / this$scaleLargestTo
                            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$ADJUSTING_FOR_SCALING_IN_LANDSCAPE), "jm_appendfloat_1", this$displayRatio)), this, JR.get(this$commonStrings, "UPDATE"))
                            aLastWidth <- JR.d2i((aLastWidth * this$displayRatio))
                            aLastHeight <- JR.d2i((aLastHeight * this$displayRatio))
                            JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                        } else {
                            this$ratio <- 1.0
                            JR.send(this$scalableListener, "jm_scale_1", this$ratio)
                        }
                    }
                }
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", this$UPDATE_FROM_ORIENTATION_CHANGE), "jm_append_1", this$LAST_WIDTH), "jm_appendint_1", aLastWidth), "jm_append_1", this$LAST_HEIGHT), "jm_appendint_1", aLastHeight)), this, JR.get(this$commonStrings, "UPDATE"))
                this$xOffset <- JR.i32(aFullWidth - aLastWidth)
                this$yOffset <- JR.i32(aFullHeight - aLastHeight)
                this$left <- JR.send(this$scalableListener, "jm_getLeft_1", this$xOffset)
                this$top <- JR.send(this$scalableListener, "jm_getTop_1", this$yOffset)
                JR.aset(this$full, this$WIDTH, aFullWidth)
                JR.aset(this$full, this$HEIGHT, aFullHeight)
                JR.aset(this$last, this$WIDTH, aLastWidth)
                JR.aset(this$lastHalf, this$WIDTH, (JR.shr(JR.aget(this$last, this$WIDTH), 1)))
                JR.aset(this$last, this$HEIGHT, aLastHeight)
                JR.aset(this$lastHalf, this$HEIGHT, (JR.shr(JR.aget(this$last, this$HEIGHT), 1)))
                JR.send(SWTJOGLProcessor.jm_getInstance_0(), "jm_setCustom_3", aLastWidth, aLastHeight, this$ratio)
                JR.send(this, "jm_add_1", JR.get(this$commonStrings, "UPDATE"))
            }
        }
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_update_2", DisplayInfoSingleton.jvm_update_2)

DisplayInfoSingleton.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        return(JR.send(this, "jm_toStringAppend_1", stringBuffer))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_toString_0", DisplayInfoSingleton.jvm_toString_0)

DisplayInfoSingleton.jvm_toStringAppend_1 <- function(this, stringBuffer) {
        JR.send(stringBuffer, "jm_append_1", this$DISPLAY_INFO)
        JR.send(stringBuffer, "jm_append_1", this$FULL)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$full, this$WIDTH))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$FULL)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$full, this$HEIGHT))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$LAST)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$last, this$WIDTH))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$LAST)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$last, this$HEIGHT))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$LAST_HALF)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$lastHalf, this$WIDTH))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$LAST_HALF)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.aget(this$lastHalf, this$HEIGHT))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", (if (JR.send(this, "jm_isPortrait_0")) this$PORTRAIT else this$LANDSCAPE))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_toStringAppend_1", DisplayInfoSingleton.jvm_toStringAppend_1)

DisplayInfoSingleton.jvm_getTop_0 <- function(this) {
        return(this$top)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getTop_0", DisplayInfoSingleton.jvm_getTop_0)

DisplayInfoSingleton.jvm_getLeft_0 <- function(this) {
        return(this$left)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLeft_0", DisplayInfoSingleton.jvm_getLeft_0)

DisplayInfoSingleton.jvm_getLastWidth_0 <- function(this) {
        return(JR.aget(this$last, this$WIDTH))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLastWidth_0", DisplayInfoSingleton.jvm_getLastWidth_0)

DisplayInfoSingleton.jvm_getLastHeight_0 <- function(this) {
        return(JR.aget(this$last, this$HEIGHT))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLastHeight_0", DisplayInfoSingleton.jvm_getLastHeight_0)

DisplayInfoSingleton.jvm_getLastHalfWidth_0 <- function(this) {
        return(JR.aget(this$lastHalf, this$WIDTH))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLastHalfWidth_0", DisplayInfoSingleton.jvm_getLastHalfWidth_0)

DisplayInfoSingleton.jvm_getLastHalfHeight_0 <- function(this) {
        return(JR.aget(this$lastHalf, this$HEIGHT))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getLastHalfHeight_0", DisplayInfoSingleton.jvm_getLastHalfHeight_0)

DisplayInfoSingleton.jvm_getCustomLastWidth_0 <- function(this) {
        return(JR.aget(this$last, this$CUSTOM_WIDTH))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getCustomLastWidth_0", DisplayInfoSingleton.jvm_getCustomLastWidth_0)

DisplayInfoSingleton.jvm_getCustomLastHeight_0 <- function(this) {
        return(JR.aget(this$last, this$CUSTOM_HEIGHT))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getCustomLastHeight_0", DisplayInfoSingleton.jvm_getCustomLastHeight_0)

DisplayInfoSingleton.jvm_getRawLastWidth_0 <- function(this) {
        return(JR.aget(this$last, this$WIDTH))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getRawLastWidth_0", DisplayInfoSingleton.jvm_getRawLastWidth_0)

DisplayInfoSingleton.jvm_getRawLastHeight_0 <- function(this) {
        return(JR.aget(this$last, this$HEIGHT))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getRawLastHeight_0", DisplayInfoSingleton.jvm_getRawLastHeight_0)

DisplayInfoSingleton.jvm_setCustom_2 <- function(this, width, height) {
        JR.aset(this$last, this$CUSTOM_WIDTH, width)
        JR.aset(this$lastHalf, this$CUSTOM_WIDTH, (JR.shr(JR.aget(this$last, this$CUSTOM_WIDTH), 1)))
        JR.aset(this$last, this$CUSTOM_HEIGHT, height)
        JR.aset(this$lastHalf, this$CUSTOM_HEIGHT, (JR.shr(JR.aget(this$last, this$CUSTOM_HEIGHT), 1)))
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setCustom_2", DisplayInfoSingleton.jvm_setCustom_2)

DisplayInfoSingleton.jvm_setScalableListener_1 <- function(this, scalableListener) {
        this$scalableListener <- scalableListener
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setScalableListener_1", DisplayInfoSingleton.jvm_setScalableListener_1)

DisplayInfoSingleton.jvm_getScalableListener_0 <- function(this) {
        return(this$scalableListener)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getScalableListener_0", DisplayInfoSingleton.jvm_getScalableListener_0)

DisplayInfoSingleton.jvm_getRatio_0 <- function(this) {
        return(this$ratio)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getRatio_0", DisplayInfoSingleton.jvm_getRatio_0)

DisplayInfoSingleton.jvm_getDisplayRatio_0 <- function(this) {
        return(this$displayRatio)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getDisplayRatio_0", DisplayInfoSingleton.jvm_getDisplayRatio_0)

DisplayInfoSingleton.jvm_setOffset_2 <- function(this, left, top) {
        this$left <- left
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_setOffset_2", DisplayInfoSingleton.jvm_setOffset_2)

DisplayInfoSingleton.jvm_getxOffset_0 <- function(this) {
        return(this$xOffset)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getxOffset_0", DisplayInfoSingleton.jvm_getxOffset_0)

DisplayInfoSingleton.jvm_getyOffset_0 <- function(this) {
        return(this$yOffset)
}
JR.defineMethod(DisplayInfoSingleton.jclass, "jm_getyOffset_0", DisplayInfoSingleton.jvm_getyOffset_0)



