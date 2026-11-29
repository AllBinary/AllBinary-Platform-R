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
# package org.allbinary.graphics.form

CommandCurrentSelectionForm.jclass <- JR.newClass("CommandCurrentSelectionForm", function() ScrollCurrentSelectionForm.jclass, function() list(UpdateMyFontInterface.jclass),
    list(selectedAnimationArray = NULL, unSelectedAnimationArray = NULL), FALSE)
CommandCurrentSelectionForm.jclinitDone <- FALSE
CommandCurrentSelectionForm.jclinit <- function() {
    if (!CommandCurrentSelectionForm.jclinitDone) {
        CommandCurrentSelectionForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandCurrentSelectionForm.jfields <- function(this) {
    this$selectedAnimationArray <- JR.newArray(NULL, 16)
    this$unSelectedAnimationArray <- JR.newArray(NULL, 16)
    invisible(NULL)
}

CommandCurrentSelectionForm.jinit_6 <- function(this, title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) {
        ScrollCurrentSelectionForm.jinit_8(this, title, items, ItemPaintableFactory.jm_getInstance_0(), border, JR.i32(-3), moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
        CommandCurrentSelectionForm.jfields(this)
        JR.send(this, "jm_initAnimations_0")
        JR.send(this, "jm_addAll_1", items)
    invisible(this)
}
CommandCurrentSelectionForm.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(CommandCurrentSelectionForm.jclass); CommandCurrentSelectionForm.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

CommandCurrentSelectionForm.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.send(this, "jm_updateAll_2", graphics, JR.send(this, "jm_getAllitems_0"))
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_updateMeasurement_1", CommandCurrentSelectionForm.jvm_updateMeasurement_1)

CommandCurrentSelectionForm.jvm_initAnimations_0 <- function(this) {
        nullAnimation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        {
            index <- JR.alength(this$selectedAnimationArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.aset(this$selectedAnimationArray, index, nullAnimation)
            }
        }
        {
            index <- JR.alength(this$unSelectedAnimationArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.aset(this$unSelectedAnimationArray, index, nullAnimation)
            }
        }
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_initAnimations_0", CommandCurrentSelectionForm.jvm_initAnimations_0)

CommandCurrentSelectionForm.jvm_addAll_1 <- function(this, items) {
        {
            index <- JR.alength(items)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(this, "jm_addAt_2", index, JR.aget(items, index))
            }
        }
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_addAll_1", CommandCurrentSelectionForm.jvm_addAll_1)

CommandCurrentSelectionForm.jvm_addAt_2 <- function(this, index, item) {
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        buttonColor <- JR.get(basicColorFactory, "TRANSPARENT_GREY")
        selectedButtonColor <- JR.get(basicColorFactory, "TRANSPARENT_RED")
        width <- JR.send(item, "jm_getMinimumWidth_0")
        height <- JR.send(item, "jm_getMinimumHeight_0")
        adjustedBorder <- 3
        offset <- JR.i32(-(JR.i32(this$halfBorder + adjustedBorder)))
        rectWidth <- JR.i32(JR.i32(width + this$border) - adjustedBorder)
        rectHeight <- JR.i32(JR.i32(height + this$border) - adjustedBorder)
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            JR.aset(this$selectedAnimationArray, index, RectangleAdjustedAnimation.jnew_5(rectWidth, rectHeight, offset, offset, selectedButtonColor))
        } else {
            JR.aset(this$selectedAnimationArray, index, RectangleFilledAdjustedAnimation.jnew_5(rectWidth, rectHeight, offset, offset, selectedButtonColor))
        }
        adjustedBorder <- 4
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            JR.aset(this$unSelectedAnimationArray, index, RectangleAdjustedAnimation.jnew_5(rectWidth, rectHeight, offset, offset, buttonColor))
        } else {
            JR.aset(this$unSelectedAnimationArray, index, RectangleFilledAdjustedAnimation.jnew_5(rectWidth, rectHeight, offset, offset, buttonColor))
        }
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_addAt_2", CommandCurrentSelectionForm.jvm_addAt_2)

CommandCurrentSelectionForm.jvm_updateAll_2 <- function(this, graphics, items) {
        {
            index <- JR.alength(items)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(items, index), "jm_preMeasurement_1", graphics)
            JR.send(this, "jm_updateAt_2", index, JR.aget(items, index))
            }
        }
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_updateAll_2", CommandCurrentSelectionForm.jvm_updateAll_2)

CommandCurrentSelectionForm.jvm_updateAt_2 <- function(this, index, item) {
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        buttonColor <- JR.get(basicColorFactory, "TRANSPARENT_GREY")
        selectedButtonColor <- JR.get(basicColorFactory, "TRANSPARENT_RED")
        width <- JR.send(item, "jm_getMinimumWidth_0")
        height <- JR.send(item, "jm_getMinimumHeight_0")
        adjustedBorder <- 3
        offset <- JR.i32(-(JR.i32(this$halfBorder + adjustedBorder)))
        rectWidth <- JR.i32(JR.i32(width + this$border) - adjustedBorder)
        rectHeight <- JR.i32(JR.i32(height + this$border) - adjustedBorder)
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            rectangleAdjustedAnimation <- JR.aget(this$selectedAnimationArray, index)
            JR.send(rectangleAdjustedAnimation, "jm_setWidth_1", rectWidth)
            JR.send(rectangleAdjustedAnimation, "jm_setHeight_1", rectHeight)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetX_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetY_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setBasicColorP_1", selectedButtonColor)
        } else {
            rectangleAdjustedAnimation <- JR.aget(this$selectedAnimationArray, index)
            JR.send(rectangleAdjustedAnimation, "jm_setWidth_1", rectWidth)
            JR.send(rectangleAdjustedAnimation, "jm_setHeight_1", rectHeight)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetX_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetY_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setBasicColorP_1", selectedButtonColor)
        }
        adjustedBorder <- 4
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            rectangleAdjustedAnimation <- JR.aget(this$unSelectedAnimationArray, index)
            JR.send(rectangleAdjustedAnimation, "jm_setWidth_1", rectWidth)
            JR.send(rectangleAdjustedAnimation, "jm_setHeight_1", rectHeight)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetX_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetY_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setBasicColorP_1", buttonColor)
        } else {
            rectangleAdjustedAnimation <- JR.aget(this$unSelectedAnimationArray, index)
            JR.send(rectangleAdjustedAnimation, "jm_setWidth_1", rectWidth)
            JR.send(rectangleAdjustedAnimation, "jm_setHeight_1", rectHeight)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetX_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setOffsetY_1", offset)
            JR.send(rectangleAdjustedAnimation, "jm_setBasicColorP_1", buttonColor)
        }
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_updateAt_2", CommandCurrentSelectionForm.jvm_updateAt_2)

CommandCurrentSelectionForm.jvm_getSelectedCommand_0 <- function(this) {
        index <- JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_getSelectedIndex_0")
        commandTextItem <- JR.send(this, "jm_get_1", index)
        return(JR.send(commandTextItem, "jm_getCommand_0"))
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_getSelectedCommand_0", CommandCurrentSelectionForm.jvm_getSelectedCommand_0)

CommandCurrentSelectionForm.jvm_append_1 <- function(this, item) {
        result <- JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_append_1", item)
        JR.send(this, "jm_addAt_2", result, item)
        return(result)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_append_1", CommandCurrentSelectionForm.jvm_append_1)

CommandCurrentSelectionForm.jvm_delete_1 <- function(this, itemNum) {
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_delete_1", itemNum)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_delete_1", CommandCurrentSelectionForm.jvm_delete_1)

CommandCurrentSelectionForm.jvm_deleteAll_0 <- function(this) {
        JR.send(this, "jm_initAnimations_0")
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_deleteAll_0")
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_deleteAll_0", CommandCurrentSelectionForm.jvm_deleteAll_0)

CommandCurrentSelectionForm.jvm_insert_2 <- function(this, itemNum, item) {
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_insert_2", itemNum, item)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_insert_2", CommandCurrentSelectionForm.jvm_insert_2)

CommandCurrentSelectionForm.jvm_set_2 <- function(this, itemNum, item) {
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_set_2", itemNum, item)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_set_2", CommandCurrentSelectionForm.jvm_set_2)

CommandCurrentSelectionForm.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_paint_1", CommandCurrentSelectionForm.jvm_paint_1)

CommandCurrentSelectionForm.jvm_paintItem_5 <- function(this, graphics, index, item, x, y) {
        JR.send(JR.aget(this$selectedAnimationArray, index), "jm_paintXY_3", graphics, x, y)
        return(JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_paintItem_5", graphics, index, item, x, y))
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_paintItem_5", CommandCurrentSelectionForm.jvm_paintItem_5)

CommandCurrentSelectionForm.jvm_paintUnselectedItem_5 <- function(this, graphics, index, item, x, y) {
        JR.send(JR.aget(this$unSelectedAnimationArray, index), "jm_paintXY_3", graphics, x, y)
        return(JR.sendSuper(CommandCurrentSelectionForm.jclass, this, "jm_paintUnselectedItem_5", graphics, index, item, x, y))
}
JR.defineMethod(CommandCurrentSelectionForm.jclass, "jm_paintUnselectedItem_5", CommandCurrentSelectionForm.jvm_paintUnselectedItem_5)



