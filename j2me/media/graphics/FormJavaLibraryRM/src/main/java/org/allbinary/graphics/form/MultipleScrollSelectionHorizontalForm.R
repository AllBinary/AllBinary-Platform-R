# Generated Code Do Not Modify
# package org.allbinary.graphics.form

MultipleScrollSelectionHorizontalForm.jclass <- JR.newClass("MultipleScrollSelectionHorizontalForm", function() ScrollSelectionForm.jclass, function() list(UpdateMyFontInterface.jclass),
    list(rectPaintable = NULL, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = NULL, backgroundColor = 0, myFontProcessor = NULL, logged = FALSE, fontHeight = 0), FALSE)
MultipleScrollSelectionHorizontalForm.jclinitDone <- FALSE
MultipleScrollSelectionHorizontalForm.jclinit <- function() {
    if (!MultipleScrollSelectionHorizontalForm.jclinitDone) {
        MultipleScrollSelectionHorizontalForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipleScrollSelectionHorizontalForm.jfields <- function(this) {
    this$rectPaintable <- NullPaintable.jm_getInstance_0()
    this$multipleScrollSelectionHorizontalFormTypeItemIndexPaintable <- ItemIndexPaintable.jm_getInstance_0()
    this$backgroundColor <- JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "TRANSPARENT_GREY"), "jm_intValue_0")
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$logged <- FALSE
    this$fontHeight <- 0
    invisible(NULL)
}

MultipleScrollSelectionHorizontalForm.jinit_6 <- function(this, title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) {
        ScrollSelectionForm.jinit_7(this, title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor)
        MultipleScrollSelectionHorizontalForm.jfields(this)
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            invisible(NULL)
        } else {
            this$rectPaintable <- MultipleScrollSelectionFormRectPaintable.jnew_1(this)
        }
    invisible(this)
}
MultipleScrollSelectionHorizontalForm.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(MultipleScrollSelectionHorizontalForm.jclass); MultipleScrollSelectionHorizontalForm.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

MultipleScrollSelectionHorizontalForm.jm_createForm_7 <- function(title, items, rectangle, formType, border, backgroundBasicColor, foregroundBasicColor) {
        scrollSelectionForm <- MultipleScrollSelectionHorizontalForm.jnew_6(title, items, ItemPaintableFactory.jm_getInstance_0(), border, backgroundBasicColor, foregroundBasicColor)
        JR.send(scrollSelectionForm, "jm_init_2", rectangle, formType)
        return(scrollSelectionForm)
}

MultipleScrollSelectionHorizontalForm.jvm_fillRect_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", this$backgroundColor)
        JR.send(graphics, "jm_fillRect_4", this$x, this$y, JR.send(this$rectangle, "jm_getWidth_0"), JR.send(this$rectangle, "jm_getHeight_0"))
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_fillRect_1", MultipleScrollSelectionHorizontalForm.jvm_fillRect_1)

MultipleScrollSelectionHorizontalForm.jvm_init_2 <- function(this, rectangle, formType) {
        JR.sendSuper(MultipleScrollSelectionHorizontalForm.jclass, this, "jm_init_2", rectangle, formType)
        formTypeFactory <- FormTypeFactory.jm_getInstance_0()
        if (JR.same(formType, JR.get(formTypeFactory, "HORIZONTAL_FORM"))) {
            this$multipleScrollSelectionHorizontalFormTypeItemIndexPaintable <- MultipleScrollSelectionFormHorizontalPaintable.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "VERTICAL_CENTER_FORM"))) {
            this$multipleScrollSelectionHorizontalFormTypeItemIndexPaintable <- MultipleScrollSelectionFormVerticalPaintable.jnew_1(this)
        } else if (JR.same(formType, JR.get(formTypeFactory, "NULL_FORM_TYPE"))) {
            invisible(NULL)
        } else {
            JR.throw(Exception.jnew_1(JR.get(formTypeFactory, "UNK")))
        }
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_init_2", MultipleScrollSelectionHorizontalForm.jvm_init_2)

MultipleScrollSelectionHorizontalForm.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_updateMeasurement_1", MultipleScrollSelectionHorizontalForm.jvm_updateMeasurement_1)

MultipleScrollSelectionHorizontalForm.jvm_paintHorizontal_5 <- function(this, graphics, index, item, dx, dy) {
        dx2 <- JR.i32(JR.send(this, "jm_paintItem_5", graphics, index, item, dx, dy) + this$border)
        JR.send(this$paintable, "jm_paint_4", graphics, index, dx, dy)
        dx <- dx2
        return(dx)
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_paintHorizontal_5", MultipleScrollSelectionHorizontalForm.jvm_paintHorizontal_5)

MultipleScrollSelectionHorizontalForm.jvm_paintVertical_5 <- function(this, graphics, index, item, dx, dy) {
        JR.send(this, "jm_paintItem_5", graphics, index, item, dx, dy)
        JR.send(this$paintable, "jm_paint_4", graphics, index, dx, dy)
        return(dx)
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_paintVertical_5", MultipleScrollSelectionHorizontalForm.jvm_paintVertical_5)

MultipleScrollSelectionHorizontalForm.jvm_getStartIndex_0 <- function(this) {
        return(JR.send(this, "jm_getSelectedIndex_0"))
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_getStartIndex_0", MultipleScrollSelectionHorizontalForm.jvm_getStartIndex_0)

MultipleScrollSelectionHorizontalForm.jvm_paint_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            JR.send(this$myFontProcessor, "jm_process_1", graphics)
            start <- JR.send(this, "jm_getStartIndex_0")
            size <- JR.send(this, "jm_size_0")
            dx <- this$x
            dy <- this$y
            JR.send(this$rectPaintable, "jm_paint_1", graphics)
            JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getTitle_0"), this$x, JR.i32(this$y - this$fontHeight), 0)
            item <- NULL
            {
                index <- start
                while (index < size) {
                item <- JR.send(this, "jm_get_1", index)
                if (dx >= JR.send(this$rectangle, "jm_getMaxX_0")) {
                    if (this$logged) {
                        invisible(NULL)
                    } else {
                        this$logged <- TRUE
                        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "painting beyond maxx: "), "jm_appendint_1", JR.send(this$rectangle, "jm_getMaxX_0"))), this, JR.get(this$canvasStrings, "PAINT"))
                    }
                }
                dx <- JR.send(this$multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, "jm_paint_5", graphics, index, item, dx, dy)
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_put_3(JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "PAINT"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipleScrollSelectionHorizontalForm.jclass, "jm_paint_1", MultipleScrollSelectionHorizontalForm.jvm_paint_1)



