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

ScrollCurrentSelectionForm.jclass <- JR.newClass("ScrollCurrentSelectionForm", function() ScrollSelectionForm.jclass, function() list(UpdateMyFontInterface.jclass),
    list(moveForSmallScreen = FALSE, updateMyFontProcessor = NULL, myFontProcessor = NULL, processor = NULL, preItemIndexDx = NULL, dx = 0, dy = 0, maxWidth = 0), FALSE)
ScrollCurrentSelectionForm.jclinitDone <- FALSE
ScrollCurrentSelectionForm.jclinit <- function() {
    if (!ScrollCurrentSelectionForm.jclinitDone) {
        ScrollCurrentSelectionForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollCurrentSelectionForm.jfields <- function(this) {
    invisible(NULL)
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$processor <- Processor.jm_getInstance_0()
    this$preItemIndexDx <- ItemIndexDx.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$maxWidth <- 0
    invisible(NULL)
}

ScrollCurrentSelectionForm.jinit_8 <- function(this, title, items, formPaintableFactory, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) {
        ScrollSelectionForm.jinit_7(this, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor)
        ScrollCurrentSelectionForm.jfields(this)
        this$moveForSmallScreen <- moveForSmallScreen
    invisible(this)
}
ScrollCurrentSelectionForm.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(ScrollCurrentSelectionForm.jclass); ScrollCurrentSelectionForm.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

ScrollCurrentSelectionForm.jvm_init_2 <- function(this, rectangle, formType) {
        JR.sendSuper(ScrollCurrentSelectionForm.jclass, this, "jm_init_2", rectangle, formType)
        formTypeFactory <- FormTypeFactory.jm_getInstance_0()
        if (JR.same(formType, JR.get(formTypeFactory, "TEMP_HORIZONTAL_FORM"))) {
            this$processor <- TempHorizontalFormProcessor.jnew_1(this)
            this$preItemIndexDx <- TempHorizontalItemIndexDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "HORIZONTAL_FORM"))) {
            this$processor <- HorizontalFormProcessor.jnew_1(this)
            this$preItemIndexDx <- HorizontalItemIndexDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
            this$processor <- VerticalFormProcessor.jnew_1(this)
            this$preItemIndexDx <- VerticalItemIndexDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "NULL_FORM_TYPE"))) {
            invisible(NULL)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.get(formTypeFactory, "UNK"), this, JR.get(this$commonStrings, "INIT"))
        }
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_init_2", ScrollCurrentSelectionForm.jvm_init_2)

ScrollCurrentSelectionForm.jvm_updateMeasurement_1 <- function(this, graphics) {
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_updateMeasurement_1", ScrollCurrentSelectionForm.jvm_updateMeasurement_1)

ScrollCurrentSelectionForm.jvm_processTempHorizontalForm_0 <- function(this) {
        this$dx <- JR.i32(JR.i32(this$x - 30) + (JR.shr(JR.send(this$rectangle, "jm_getWidth_0"), 1)))
        this$dy <- this$y
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_processTempHorizontalForm_0", ScrollCurrentSelectionForm.jvm_processTempHorizontalForm_0)

ScrollCurrentSelectionForm.jvm_processHorizontalForm_0 <- function(this) {
        size <- JR.send(this, "jm_size_0")
        totalWidth <- 0
        item <- NULL
        {
            index <- 0
            while (index < size) {
            item <- JR.send(this, "jm_get_1", index)
            totalWidth <- JR.i32(totalWidth + (JR.i32(JR.send(item, "jm_getMinimumWidth_0") + this$border)))
                index <- JR.i32(index + 1)
            }
        }
        this$dx <- JR.i32(JR.i32(this$x + (JR.shr(JR.send(this$rectangle, "jm_getWidth_0"), 1))) - (JR.shr(totalWidth, 1)))
        this$dy <- JR.i32(this$y + (JR.shr(JR.send(this$rectangle, "jm_getHeight_0"), 1)))
        if (this$moveForSmallScreen) {
            maxTitleHeight <- 175
            if (this$dy < maxTitleHeight) {
                this$dy <- maxTitleHeight
            }
        }
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_processHorizontalForm_0", ScrollCurrentSelectionForm.jvm_processHorizontalForm_0)

ScrollCurrentSelectionForm.jvm_processVerticalForm_0 <- function(this) {
        totalHeight <- 0
        size <- JR.send(this, "jm_size_0")
        item2 <- NULL
        {
            index <- 0
            while (index < size) {
            item2 <- JR.send(this, "jm_get_1", index)
            if (this$maxWidth < JR.send(item2, "jm_getMinimumWidth_0")) {
                this$maxWidth <- JR.send(item2, "jm_getMinimumWidth_0")
            }
            totalHeight <- JR.i32(totalHeight + (JR.i32(JR.send(item2, "jm_getMinimumHeight_0") + this$border)))
                index <- JR.i32(index + 1)
            }
        }
        this$dx <- (JR.idiv((JR.i32(JR.send(this$rectangle, "jm_getWidth_0") - this$maxWidth)), 2))
        if (JR.send(this, "jm_size_0") > 0) {
            this$dy <- JR.i32(this$y + (JR.idiv((JR.i32(JR.send(this$rectangle, "jm_getHeight_0") - totalHeight)), 2)))
            if (this$moveForSmallScreen) {
                maxTitleHeight <- 175
                if (this$dy < maxTitleHeight) {
                    this$dy <- maxTitleHeight
                }
            }
        } else {
            this$dy <- this$y
        }
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_processVerticalForm_0", ScrollCurrentSelectionForm.jvm_processVerticalForm_0)

ScrollCurrentSelectionForm.jvm_getXTempHorizontalForm_4 <- function(this, index, item, dx, dy) {
        return(JR.send(this, "jm_getDiffX_1", item))
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getXTempHorizontalForm_4", ScrollCurrentSelectionForm.jvm_getXTempHorizontalForm_4)

ScrollCurrentSelectionForm.jvm_getXHorizontalForm_4 <- function(this, index, item, dx, dy) {
        return(0)
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getXHorizontalForm_4", ScrollCurrentSelectionForm.jvm_getXHorizontalForm_4)

ScrollCurrentSelectionForm.jvm_getXVerticalForm_4 <- function(this, index, item, dx, dy) {
        return(JR.i32(JR.send(this, "jm_getDiffX_1", item) + this$halfBorder))
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getXVerticalForm_4", ScrollCurrentSelectionForm.jvm_getXVerticalForm_4)

ScrollCurrentSelectionForm.jvm_getDiffX_1 <- function(this, item) {
        return((JR.shr((JR.i32(this$maxWidth - JR.send(item, "jm_getMinimumWidth_0"))), 1)))
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getDiffX_1", ScrollCurrentSelectionForm.jvm_getDiffX_1)

ScrollCurrentSelectionForm.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getDx_0", ScrollCurrentSelectionForm.jvm_getDx_0)

ScrollCurrentSelectionForm.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_getDy_0", ScrollCurrentSelectionForm.jvm_getDy_0)

ScrollCurrentSelectionForm.jvm_paint_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            JR.send(this$processor, "jm_process_0")
            delta <- 0
            deltaX <- JR.send(this, "jm_getDx_0")
            deltaY <- JR.send(this, "jm_getDy_0")
            size <- JR.send(this, "jm_size_0")
            formTypeFactory <- FormTypeFactory.jm_getInstance_0()
            item <- NULL
            {
                index <- 0
                while (index < size) {
                item <- JR.send(this, "jm_get_1", index)
                diffX <- JR.send(this$preItemIndexDx, "jm_getDx_4", index, item, this$dx, this$dy)
                if (index == JR.send(this, "jm_getSelectedIndex_0")) {
                    delta <- JR.send(this, "jm_paintItem_5", graphics, index, item, JR.i32(deltaX + diffX), deltaY)
                    JR.send(this$paintable, "jm_paint_4", graphics, index, JR.i32(deltaX + diffX), deltaY)
                } else {
                    delta <- JR.send(this, "jm_paintUnselectedItem_5", graphics, index, item, JR.i32(deltaX + diffX), deltaY)
                    JR.send(this$paintable, "jm_paint_4", graphics, index, JR.i32(deltaX + diffX), deltaY)
                }
                if (JR.same(this$formType, JR.get(formTypeFactory, "TEMP_HORIZONTAL_FORM"))) {
                    invisible(NULL)
                } else if (JR.same(this$formType, JR.get(formTypeFactory, "HORIZONTAL_FORM"))) {
                    deltaX <- delta
                } else if (JR.same(this$formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
                    deltaY <- delta
                } else {
                    JR.throw(Exception.jnew_1(JR.get(formTypeFactory, "UNK")))
                }
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "PAINT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ScrollCurrentSelectionForm.jclass, "jm_paint_1", ScrollCurrentSelectionForm.jvm_paint_1)



