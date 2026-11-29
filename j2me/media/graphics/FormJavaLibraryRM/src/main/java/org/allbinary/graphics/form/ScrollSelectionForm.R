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

ScrollSelectionForm.jclass <- JR.newClass("ScrollSelectionForm", function() PaintableForm.jclass, function() list(),
    list(rectangleCollisionUtil = NULL, border = 0, halfBorder = 0, buttonBasicColor = NULL, scrollSelectionFormFormTypeItemIndexPaintable = NULL, formTypeItemIndexDx = NULL, paintable = NULL, adjustedExtraBorder = 0), FALSE)
ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM <- NULL
ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM <- NULL
ScrollSelectionForm.jcell_INSIDE_FORM <- NULL
ScrollSelectionForm.jcell_IS_IN_FORM <- NULL
ScrollSelectionForm.jcell_GET_SELECTED_INDEX <- NULL
ScrollSelectionForm.jclinitDone <- FALSE
ScrollSelectionForm.jclinit <- function() {
    if (!ScrollSelectionForm.jclinitDone) {
        ScrollSelectionForm.jclinitDone <<- TRUE
        ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        ScrollSelectionForm.jcell_INSIDE_FORM <<- " inside form"
        ScrollSelectionForm.jcell_IS_IN_FORM <<- "isInForm"
        ScrollSelectionForm.jcell_GET_SELECTED_INDEX <<- "getSelectedIndexForPoint"
    }
    invisible(NULL)
}
ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM <- function() { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM }
ScrollSelectionForm.jsetstatic_NULL_SCROLL_SELECTION_FORM <- function(jvalue) { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM <<- jvalue; invisible(jvalue) }
ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM <- function() { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM }
ScrollSelectionForm.jsetstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM <- function(jvalue) { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM <<- jvalue; invisible(jvalue) }
ScrollSelectionForm.jstatic_INSIDE_FORM <- function() { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_INSIDE_FORM }
ScrollSelectionForm.jsetstatic_INSIDE_FORM <- function(jvalue) { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_INSIDE_FORM <<- jvalue; invisible(jvalue) }
ScrollSelectionForm.jstatic_IS_IN_FORM <- function() { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_IS_IN_FORM }
ScrollSelectionForm.jsetstatic_IS_IN_FORM <- function(jvalue) { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_IS_IN_FORM <<- jvalue; invisible(jvalue) }
ScrollSelectionForm.jstatic_GET_SELECTED_INDEX <- function() { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_GET_SELECTED_INDEX }
ScrollSelectionForm.jsetstatic_GET_SELECTED_INDEX <- function(jvalue) { ScrollSelectionForm.jclinit(); ScrollSelectionForm.jcell_GET_SELECTED_INDEX <<- jvalue; invisible(jvalue) }

ScrollSelectionForm.jfields <- function(this) {
    this$rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$scrollSelectionFormFormTypeItemIndexPaintable <- ItemIndexPaintable.jm_getInstance_0()
    this$formTypeItemIndexDx <- ItemIndexDx.jm_getInstance_0()
    this$paintable <- ItemPaintableFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ScrollSelectionForm.jinit_7 <- function(this, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor) {
        PaintableForm.jinit_4(this, title, items, backgroundBasicColor, foregroundBasicColor)
        ScrollSelectionForm.jfields(this)
        this$adjustedExtraBorder <- adjustedExtraBorder
        this$buttonBasicColor <- foregroundBasicColor
        this$border <- border
        this$halfBorder <- (JR.shr(border, 1))
        this$paintable <- JR.send(formPaintableFactory, "jm_getInstanceItemPaintable_1", this)
    invisible(this)
}
ScrollSelectionForm.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(ScrollSelectionForm.jclass); ScrollSelectionForm.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

ScrollSelectionForm.jm_createForm_6 <- function(title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) {
        jcaught1 <- tryCatch({
            if (JR.same(formPaintableFactory, ItemPaintableFactory.jm_getInstance_0())) {
                return(ScrollSelectionForm.jnew_7(title, items, formPaintableFactory, border, JR.i32(-3), backgroundBasicColor, foregroundBasicColor))
            } else {
                commonStrings <- CommonStrings.jm_getInstance_0()
                logUtil <- LogUtil.jm_getInstance_0()
                JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "EXCEPTION"), logUtil, JR.get(commonStrings, "EXCEPTION"))
                return(PaintableForm.jm_getNullPaintableForm_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), logUtil, JR.get(commonStrings, "EXCEPTION"), e)
            return(PaintableForm.jm_getNullPaintableForm_0())
            } else JR.throw(jcaught1)
        }
}

ScrollSelectionForm.jm_getNullScrollSelectionForm_0 <- function() {
        if (JR.same(ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ScrollSelectionForm.jsetstatic_NULL_SCROLL_SELECTION_FORM(ScrollSelectionForm.jm_createForm_6(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.newArray(NULL, 0), ItemPaintableFactory.jm_getInstance_0(), 0, JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM())
}

ScrollSelectionForm.jm_getNullScrollSelectionFormHorizontal_0 <- function() {
        if (JR.same(ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ScrollSelectionForm.jsetstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(ScrollSelectionForm.jm_createForm_6(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.newArray(NULL, 0), ItemPaintableFactory.jm_getInstance_0(), 0, JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM())
}

ScrollSelectionForm.jvm_init_2 <- function(this, rectangle, formType) {
        JR.sendSuper(ScrollSelectionForm.jclass, this, "jm_init_2", rectangle, formType)
        formTypeFactory <- FormTypeFactory.jm_getInstance_0()
        if (JR.same(formType, JR.get(formTypeFactory, "HORIZONTAL_FORM"))) {
            this$scrollSelectionFormFormTypeItemIndexPaintable <- ScrollSelectionFormHorizontalPaintable.jnew_1(this)
            this$formTypeItemIndexDx <- ScrollSelectionFormHorizontalDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
            this$scrollSelectionFormFormTypeItemIndexPaintable <- ScrollSelectionFormVerticalPaintable.jnew_1(this)
            this$formTypeItemIndexDx <- ScrollSelectionFormVericalDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "TEMP_HORIZONTAL_FORM"))) {
            this$scrollSelectionFormFormTypeItemIndexPaintable <- ScrollSelectionFormTempHorizontalPaintable.jnew_1(this)
            this$formTypeItemIndexDx <- ScrollSelectionFormTempHorizontalDx.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "NULL_FORM_TYPE"))) {
            invisible(NULL)
        } else {
            JR.throw(Exception.jnew_1(JR.get(formTypeFactory, "UNK")))
        }
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_init_2", ScrollSelectionForm.jvm_init_2)

ScrollSelectionForm.jvm_paintItemHorizontal_5 <- function(this, graphics, index, item, x, y) {
        width <- JR.send(item, "jm_getMinimumWidth_0")
        return(JR.i32(JR.i32(x + width) + this$border))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_paintItemHorizontal_5", ScrollSelectionForm.jvm_paintItemHorizontal_5)

ScrollSelectionForm.jvm_paintItemVertical_5 <- function(this, graphics, index, item, x, y) {
        height <- JR.send(item, "jm_getMinimumHeight_0")
        return(JR.i32(JR.i32(y + height) + this$border))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_paintItemVertical_5", ScrollSelectionForm.jvm_paintItemVertical_5)

ScrollSelectionForm.jvm_paintItemTempHorizontal_5 <- function(this, graphics, index, item, x, y) {
        return(0)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_paintItemTempHorizontal_5", ScrollSelectionForm.jvm_paintItemTempHorizontal_5)

ScrollSelectionForm.jvm_getSelectedIndexForPointHorizontalDx_4 <- function(this, index, item, dx, dy) {
        return(JR.i32(dx - this$halfBorder))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getSelectedIndexForPointHorizontalDx_4", ScrollSelectionForm.jvm_getSelectedIndexForPointHorizontalDx_4)

ScrollSelectionForm.jvm_getSelectedIndexForPointVerticalDx_4 <- function(this, index, item, dx, dy) {
        return(JR.i32(dx + JR.send(this, "jm_getDiffX_1", item)))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getSelectedIndexForPointVerticalDx_4", ScrollSelectionForm.jvm_getSelectedIndexForPointVerticalDx_4)

ScrollSelectionForm.jvm_getSelectedIndexForPointTempHorizontalDx_4 <- function(this, index, item, dx, dy) {
        return(JR.i32(dx + JR.send(this, "jm_getDiffX_1", item)))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getSelectedIndexForPointTempHorizontalDx_4", ScrollSelectionForm.jvm_getSelectedIndexForPointTempHorizontalDx_4)

ScrollSelectionForm.jvm_append_1 <- function(this, item) {
        return(JR.sendSuper(ScrollSelectionForm.jclass, this, "jm_append_1", item))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_append_1", ScrollSelectionForm.jvm_append_1)

ScrollSelectionForm.jvm_getSelectedItem_1 <- function(this, point) {
        index <- JR.send(this, "jm_getSelectedIndexForPoint_1", point)
        if (index != JR.i32(-1)) {
            return(JR.send(this, "jm_get_1", index))
        } else {
            return(ABCustomItem.jm_getNullInstance_0())
        }
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getSelectedItem_1", ScrollSelectionForm.jvm_getSelectedItem_1)

ScrollSelectionForm.jvm_getItemIndex_1 <- function(this, item) {
        nextItem <- NULL
        size <- JR.send(this, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextItem <- JR.send(this, "jm_get_1", index)
            if (JR.same(nextItem, item)) {
                return(index)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getItemIndex_1", ScrollSelectionForm.jvm_getItemIndex_1)

ScrollSelectionForm.jvm_getStartIndex_0 <- function(this) {
        return(0)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getStartIndex_0", ScrollSelectionForm.jvm_getStartIndex_0)

ScrollSelectionForm.jvm_getSelectedIndexForPoint_1 <- function(this, point) {
        start <- JR.send(this, "jm_getStartIndex_0")
        size <- JR.send(this, "jm_size_0")
        dx <- JR.send(this, "jm_getDx_0")
        dy <- JR.send(this, "jm_getDy_0")
        formTypeFactory <- FormTypeFactory.jm_getInstance_0()
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "START_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", start)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "TOTAL_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", size)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, ScrollSelectionForm.jstatic_GET_SELECTED_INDEX())
        item <- NULL
        width <- 0
        height <- 0
        diffX <- 0
        {
            index <- start
            while (index < size) {
            item <- JR.send(this, "jm_get_1", index)
            width <- JR.send(item, "jm_getMinimumWidth_0")
            height <- JR.send(item, "jm_getMinimumHeight_0")
            diffX <- JR.send(this$formTypeItemIndexDx, "jm_getDx_4", index, item, dx, dy)
            if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", diffX, JR.i32(dy - this$halfBorder), JR.i32(JR.i32(diffX + width) + this$border), JR.i32(JR.i32(JR.i32(dy + height) + this$halfBorder) + 1), JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "ITEM_LABEL"))
                JR.send(stringBuffer, "jm_append_1", JR.send(item, "jm_getLabel_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "INDEX_LABEL"))
                JR.send(stringBuffer, "jm_appendint_1", index)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, ScrollSelectionForm.jstatic_GET_SELECTED_INDEX())
                return(index)
            }
            if (JR.same(this$formType, JR.get(formTypeFactory, "HORIZONTAL_FORM"))) {
                dx <- JR.i32(JR.i32(dx + width) + this$border)
                if (dx > JR.send(this$rectangle, "jm_getMaxX_0")) {
                    break
                }
            } else if (JR.same(this$formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
                dy <- JR.i32(JR.i32(dy + height) + this$border)
                if (dy > JR.send(this$rectangle, "jm_getMaxY_0")) {
                    break
                }
            } else if (JR.same(this$formType, JR.get(formTypeFactory, "NULL_FORM_TYPE"))) {
                invisible(NULL)
            } else {
                JR.throw(Exception.jnew_1(JR.get(formTypeFactory, "UNK")))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getSelectedIndexForPoint_1", ScrollSelectionForm.jvm_getSelectedIndexForPoint_1)

ScrollSelectionForm.jvm_processInputKey_1 <- function(this, gameKeyCode) {
        formTypeFactory <- FormTypeFactory.jm_getInstance_0()
        if (JR.send(this, "jm_size_0") == 0) {
            return(JR.i32(-1))
        }
        index <- JR.send(this, "jm_getSelectedIndex_0")
        if (JR.same(this$formType, JR.get(formTypeFactory, "HORIZONTAL_FORM")) || JR.same(this$formType, JR.get(formTypeFactory, "TEMP_HORIZONTAL_FORM"))) {
            if (JR.same(gameKeyCode, Canvas.jstatic_RIGHT())) {
                index <- JR.i32(index + 1)
            } else if (JR.same(gameKeyCode, Canvas.jstatic_LEFT())) {
                index <- JR.i32(index - 1)
            }
        } else if (JR.same(this$formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
            if (JR.same(gameKeyCode, Canvas.jstatic_DOWN())) {
                index <- JR.i32(index + 1)
            } else if (JR.same(gameKeyCode, Canvas.jstatic_UP())) {
                index <- JR.i32(index - 1)
            }
        } else if (JR.same(this$formType, JR.get(formTypeFactory, "NULL_FORM_TYPE"))) {
            invisible(NULL)
        } else {
            JR.throw(Exception.jnew_1(JR.get(formTypeFactory, "UNK")))
        }
        max <- JR.i32(JR.send(this, "jm_size_0") - 1)
        if (index < 0) {
            JR.send(this, "jm_setSelectedIndex_1", 0)
        } else if (index > max) {
            JR.send(this, "jm_setSelectedIndex_1", max)
        } else {
            JR.send(this, "jm_setSelectedIndex_1", index)
        }
        return(JR.i32(-1))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_processInputKey_1", ScrollSelectionForm.jvm_processInputKey_1)

ScrollSelectionForm.jvm_isInForm_1 <- function(this, point) {
        if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", this$x, JR.i32(this$y - this$halfBorder), JR.i32(JR.send(this$rectangle, "jm_getMaxX_0") + this$border), JR.i32(JR.send(this$rectangle, "jm_getMaxY_0") + this$border), JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", point)), "jm_append_1", ScrollSelectionForm.jstatic_INSIDE_FORM())), this, ScrollSelectionForm.jstatic_IS_IN_FORM())
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_isInForm_1", ScrollSelectionForm.jvm_isInForm_1)

ScrollSelectionForm.jvm_paintItem_5 <- function(this, graphics, index, item, x, y) {
        JR.send(item, "jm_paintXY_3", graphics, x, y)
        width <- JR.send(item, "jm_getMinimumWidth_0")
        height <- JR.send(item, "jm_getMinimumHeight_0")
        JR.send(graphics, "jm_setColor_1", JR.send(JR.send(this, "jm_getButtonBasicColor_0"), "jm_intValue_0"))
        adjustedBorder <- 3
        JR.send(graphics, "jm_drawRect_4", JR.i32(JR.i32(x - this$halfBorder) - adjustedBorder), JR.i32(JR.i32(y - this$halfBorder) - adjustedBorder), JR.i32(JR.i32(width + this$border) + this$adjustedExtraBorder), JR.i32(JR.i32(height + this$border) + this$adjustedExtraBorder))
        return(JR.send(this$scrollSelectionFormFormTypeItemIndexPaintable, "jm_paint_5", graphics, index, item, x, y))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_paintItem_5", ScrollSelectionForm.jvm_paintItem_5)

ScrollSelectionForm.jvm_paintUnselectedItem_5 <- function(this, graphics, index, item, x, y) {
        JR.send(graphics, "jm_setColor_1", JR.send(JR.send(this, "jm_getButtonBasicColor_0"), "jm_intValue_0"))
        JR.send(item, "jm_paintUnselected_3", graphics, x, y)
        return(JR.send(this$scrollSelectionFormFormTypeItemIndexPaintable, "jm_paint_5", graphics, index, item, x, y))
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_paintUnselectedItem_5", ScrollSelectionForm.jvm_paintUnselectedItem_5)

ScrollSelectionForm.jvm_getDiffX_1 <- function(this, item) {
        return(0)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getDiffX_1", ScrollSelectionForm.jvm_getDiffX_1)

ScrollSelectionForm.jvm_getDx_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getDx_0", ScrollSelectionForm.jvm_getDx_0)

ScrollSelectionForm.jvm_getDy_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getDy_0", ScrollSelectionForm.jvm_getDy_0)

ScrollSelectionForm.jvm_setButtonBasicColor_1 <- function(this, buttonBasicColor) {
        this$buttonBasicColor <- buttonBasicColor
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_setButtonBasicColor_1", ScrollSelectionForm.jvm_setButtonBasicColor_1)

ScrollSelectionForm.jvm_getButtonBasicColor_0 <- function(this) {
        return(this$buttonBasicColor)
}
JR.defineMethod(ScrollSelectionForm.jclass, "jm_getButtonBasicColor_0", ScrollSelectionForm.jvm_getButtonBasicColor_0)



