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
# package org.allbinary.game.input

ScrollMapPlayerGameInput.jclass <- JR.newClass("ScrollMapPlayerGameInput", function() PlayerGameInput.jclass, function() list(),
    list(inputProcessorArray = NULL, border = 0, inputList = NULL, isSingleKeyProcessing = FALSE, geographicMapInterface = NULL, maxBottom = 0, maxRight = 0, scrollMapEvent = NULL), FALSE)
ScrollMapPlayerGameInput.jclinitDone <- FALSE
ScrollMapPlayerGameInput.jclinit <- function() {
    if (!ScrollMapPlayerGameInput.jclinitDone) {
        ScrollMapPlayerGameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollMapPlayerGameInput.jfields <- function(this) {
    this$inputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    this$border <- 150
    invisible(NULL)
    this$isSingleKeyProcessing <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS")) || JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_PRESS"))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$scrollMapEvent <- ScrollMapEvent.jnew_1(this)
    invisible(NULL)
}

ScrollMapPlayerGameInput.jinit_3 <- function(this, geographicMapInterface, list, playerInputId) {
        PlayerGameInput.jinit_3(this, list, BasicArrayListD.jnew_0(), playerInputId)
        ScrollMapPlayerGameInput.jfields(this)
        JR.send(this, "jm_initInputProcessors_0")
        this$geographicMapInterface <- geographicMapInterface
        this$inputList <- list
        JR.send(this, "jm_init_0")
    invisible(this)
}
ScrollMapPlayerGameInput.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ScrollMapPlayerGameInput.jclass); ScrollMapPlayerGameInput.jinit_3(this, jp1, jp2, jp3); this }

ScrollMapPlayerGameInput.jvm_move_2 <- function(this, dx, dy) {
        terrainTiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        JR.send(terrainTiledLayer, "jm_moveDXY_2", JR.i32(-dx), JR.i32(-dy))
        JR.send(this$scrollMapEvent, "jm_setDxDy_2", JR.i32(-dx), JR.i32(-dy))
        JR.send(ScrollMapEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$scrollMapEvent)
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_move_2", ScrollMapPlayerGameInput.jvm_move_2)

ScrollMapPlayerGameInput.jvm_init_0 <- function(this) {
        this$maxBottom <- JR.send(this, "jm_getSpecialHeight_0")
        this$maxRight <- JR.send(this, "jm_getSpecialWidth_0")
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_init_0", ScrollMapPlayerGameInput.jvm_init_0)

ScrollMapPlayerGameInput.jvm_scrollMiddleX_0 <- function(this) {
        terrainTiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        JR.send(this, "jm_move_2", JR.i32(-JR.send(terrainTiledLayer, "jm_getXP_0")), 0)
        if (JR.send(terrainTiledLayer, "jm_getWidth_0") < JR.send(displayInfo, "jm_getLastWidth_0")) {
            diffX <- (JR.shr((JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - JR.send(terrainTiledLayer, "jm_getWidth_0"))), 1))
            JR.send(this, "jm_move_2", JR.i32(-diffX), 0)
        } else {
            diffX <- (JR.shr((JR.i32(JR.send(terrainTiledLayer, "jm_getWidth_0") - JR.send(displayInfo, "jm_getLastWidth_0"))), 1))
            JR.send(this, "jm_move_2", diffX, 0)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_scrollMiddleX_0", ScrollMapPlayerGameInput.jvm_scrollMiddleX_0)

ScrollMapPlayerGameInput.jvm_scrollY_1 <- function(this, anchor) {
        terrainTiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (anchor == Graphics.jstatic_TOP()) {
            JR.send(this$logUtil, "jm_putF_3", "Top", this, "scrollY")
        } else if (anchor == Graphics.jstatic_BOTTOM()) {
            JR.send(this$logUtil, "jm_putF_3", "Bottom", this, "scrollY")
            diffY <- (JR.i32(JR.send(terrainTiledLayer, "jm_getHeight_0") - JR.send(displayInfo, "jm_getLastHeight_0")))
            JR.send(this, "jm_move_2", 0, diffY)
        } else if (anchor == Graphics.jstatic_VCENTER()) {
            JR.send(this$logUtil, "jm_putF_3", "Center", this, "scrollY")
            diffY <- JR.idiv((JR.i32(JR.send(terrainTiledLayer, "jm_getHeight_0") - JR.send(displayInfo, "jm_getLastHeight_0"))), 2)
            JR.send(this, "jm_move_2", 0, diffY)
        } else {
            JR.throw(Exception.jnew_1("No Such Anchor Supported"))
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_scrollY_1", ScrollMapPlayerGameInput.jvm_scrollY_1)

ScrollMapPlayerGameInput.jvm_up_0 <- function(this) {
        y <- JR.i32(JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0") - 10)
        if (JR.send(this, "jm_keepOnMapMinY_1", y)) {
            JR.send(this, "jm_move_2", 0, JR.i32(-10))
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_up_0", ScrollMapPlayerGameInput.jvm_up_0)

ScrollMapPlayerGameInput.jvm_down_0 <- function(this) {
        y <- JR.i32(JR.i32(-JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0")) + 10)
        if (JR.send(this, "jm_keepOnMapMaxY_1", y)) {
            JR.send(this, "jm_move_2", 0, 10)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_down_0", ScrollMapPlayerGameInput.jvm_down_0)

ScrollMapPlayerGameInput.jvm_right_0 <- function(this) {
        x <- JR.i32(JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0") + 10)
        if (JR.send(this, "jm_keepOnMapMinX_1", x)) {
            JR.send(this, "jm_move_2", 10, 0)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_right_0", ScrollMapPlayerGameInput.jvm_right_0)

ScrollMapPlayerGameInput.jvm_left_0 <- function(this) {
        x <- JR.i32(JR.i32(-JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0")) - 10)
        if (JR.send(this, "jm_keepOnMapMaxX_1", x)) {
            JR.send(this, "jm_move_2", JR.i32(-10), 0)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_left_0", ScrollMapPlayerGameInput.jvm_left_0)

ScrollMapPlayerGameInput.jvm_initInputProcessors_0 <- function(this) {
        JR.aset(this$inputProcessorArray, Canvas.jstatic_UP(), ScrollMapUpGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_DOWN(), ScrollMapDownGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM9(), ScrollMapRightGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM7(), ScrollMapLeftGameInputProcessor.jnew_1(this))
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_initInputProcessors_0", ScrollMapPlayerGameInput.jvm_initInputProcessors_0)

ScrollMapPlayerGameInput.jvm_processInputKey_1 <- function(this, key) {
        JR.send(JR.aget(this$inputProcessorArray, key), "jm_processEvent_2", AllBinaryGameLayerManager.jm_getNullInstance_0(), GameKeyEvent.jstatic_NONE())
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_processInputKey_1", ScrollMapPlayerGameInput.jvm_processInputKey_1)

ScrollMapPlayerGameInput.jvm_processInput_1 <- function(this, layerManager) {
        jcaught1 <- tryCatch({
            size <- JR.send(this$inputList, "jm_size_0")
            key <- 0
            {
                index <- 0
                while (index < size) {
                gameKeyEvent <- JR.send(this$inputList, "jm_get_1", index)
                key <- JR.send(gameKeyEvent, "jm_getKey_0")
                JR.send(this, "jm_processInputKey_1", key)
                    index <- JR.i32(index + 1)
                }
            }
            if (this$isSingleKeyProcessing) {
                JR.send(this, "jm_clear_0")
            } else {
                JR.send(this, "jm_update_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "PROCESS_INPUT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_processInput_1", ScrollMapPlayerGameInput.jvm_processInput_1)

ScrollMapPlayerGameInput.jvm_getSpecialHeight_0 <- function(this) {
        terrainTiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (JR.send(terrainTiledLayer, "jm_getHeight_0") > JR.send(displayInfo, "jm_getLastHeight_0")) {
            return(JR.i32(JR.send(terrainTiledLayer, "jm_getHeight_0") - JR.send(displayInfo, "jm_getLastHeight_0")))
        } else {
            return(JR.i32(JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - JR.send(terrainTiledLayer, "jm_getHeight_0")) + JR.send(terrainTiledLayer, "jm_getCellHeight_0")))
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_getSpecialHeight_0", ScrollMapPlayerGameInput.jvm_getSpecialHeight_0)

ScrollMapPlayerGameInput.jvm_getSpecialWidth_0 <- function(this) {
        terrainTiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (JR.send(terrainTiledLayer, "jm_getWidth_0") > JR.send(displayInfo, "jm_getLastWidth_0")) {
            return(JR.i32(JR.send(terrainTiledLayer, "jm_getWidth_0") - JR.send(displayInfo, "jm_getLastWidth_0")))
        } else {
            return(JR.i32(JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - JR.send(terrainTiledLayer, "jm_getWidth_0")) + JR.send(terrainTiledLayer, "jm_getCellWidth_0")))
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_getSpecialWidth_0", ScrollMapPlayerGameInput.jvm_getSpecialWidth_0)

ScrollMapPlayerGameInput.jvm_keepOnMapMaxY_1 <- function(this, newY) {
        y <- JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0")
        if (y > JR.i32(this$maxBottom + this$border)) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_keepOnMapMaxY_1", ScrollMapPlayerGameInput.jvm_keepOnMapMaxY_1)

ScrollMapPlayerGameInput.jvm_keepOnMapMinY_1 <- function(this, newY) {
        y <- JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getYP_0")
        if (y < JR.i32(-this$border)) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_keepOnMapMinY_1", ScrollMapPlayerGameInput.jvm_keepOnMapMinY_1)

ScrollMapPlayerGameInput.jvm_keepOnMapMaxX_1 <- function(this, newX) {
        x <- JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getXP_0")
        if (x < JR.i32(JR.i32(-this$maxRight) - this$border)) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_keepOnMapMaxX_1", ScrollMapPlayerGameInput.jvm_keepOnMapMaxX_1)

ScrollMapPlayerGameInput.jvm_keepOnMapMinX_1 <- function(this, newX) {
        x <- JR.send(JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getXP_0")
        if (x > this$border) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(ScrollMapPlayerGameInput.jclass, "jm_keepOnMapMinX_1", ScrollMapPlayerGameInput.jvm_keepOnMapMinX_1)



