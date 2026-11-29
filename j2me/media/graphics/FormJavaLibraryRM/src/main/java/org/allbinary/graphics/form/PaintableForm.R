# Generated Code Do Not Modify
# package org.allbinary.graphics.form

PaintableForm.jclass <- JR.newClass("PaintableForm", function() ABCustomForm.jclass, function() list(),
    list(canvasStrings = NULL, rectangle = NULL, x = 0, y = 0, formType = NULL), FALSE)
PaintableForm.jcell_NULL_PAINTABLE_FORM <- NULL
PaintableForm.jclinitDone <- FALSE
PaintableForm.jclinit <- function() {
    if (!PaintableForm.jclinitDone) {
        PaintableForm.jclinitDone <<- TRUE
        PaintableForm.jcell_NULL_PAINTABLE_FORM <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
PaintableForm.jstatic_NULL_PAINTABLE_FORM <- function() { PaintableForm.jclinit(); PaintableForm.jcell_NULL_PAINTABLE_FORM }
PaintableForm.jsetstatic_NULL_PAINTABLE_FORM <- function(jvalue) { PaintableForm.jclinit(); PaintableForm.jcell_NULL_PAINTABLE_FORM <<- jvalue; invisible(jvalue) }

PaintableForm.jfields <- function(this) {
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$rectangle <- RectangleFactory.jstatic_SINGLETON()
    invisible(NULL)
    invisible(NULL)
    this$formType <- JR.get(FormTypeFactory.jm_getInstance_0(), "NULL_FORM_TYPE")
    invisible(NULL)
}

PaintableForm.jinit_4 <- function(this, title, items, backgroundBasicColor, foregroundBasicColor) {
        ABCustomForm.jinit_4(this, title, items, backgroundBasicColor, foregroundBasicColor)
        PaintableForm.jfields(this)
        JR.send(this, "jm_setSelectedIndex_1", 0)
    invisible(this)
}
PaintableForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PaintableForm.jclass); PaintableForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

PaintableForm.jm_getNullPaintableForm_0 <- function() {
        if (JR.same(PaintableForm.jstatic_NULL_PAINTABLE_FORM(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            PaintableForm.jsetstatic_NULL_PAINTABLE_FORM(PaintableForm.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.newArray(NULL, 0), JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(PaintableForm.jstatic_NULL_PAINTABLE_FORM())
}

PaintableForm.jvm_init_2 <- function(this, rectangle, formType) {
        this$rectangle <- rectangle
        point <- JR.send(this$rectangle, "jm_getPoint_0")
        this$x <- JR.send(point, "jm_getX_0")
        this$y <- JR.send(point, "jm_getY_0")
        this$formType <- formType
}
JR.defineMethod(PaintableForm.jclass, "jm_init_2", PaintableForm.jvm_init_2)

PaintableForm.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$rectangle, "jm_getWidth_0"))
}
JR.defineMethod(PaintableForm.jclass, "jm_getWidth_0", PaintableForm.jvm_getWidth_0)



