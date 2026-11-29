# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABTextItem.jclass <- JR.newClass("ABTextItem", function() AllBinaryCustomCustomItem.jclass, function() list(ABCustomItemInterface.jclass),
    list(), FALSE)
ABTextItem.jclinitDone <- FALSE
ABTextItem.jclinit <- function() {
    if (!ABTextItem.jclinitDone) {
        ABTextItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABTextItem.jfields <- function(this) {
    invisible(NULL)
}

ABTextItem.jinit_5 <- function(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        AllBinaryCustomCustomItem.jinit_3(this, label, backgroundBasicColor, foregroundBasicColor)
        ABTextItem.jfields(this)
    invisible(this)
}
ABTextItem.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(ABTextItem.jclass); ABTextItem.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

ABTextItem.jvm_keyPressed_1 <- function(this, keyCode) {
}
JR.defineMethod(ABTextItem.jclass, "jm_keyPressed_1", ABTextItem.jvm_keyPressed_1)

ABTextItem.jvm_paintUnselected_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(ABTextItem.jclass, "jm_paintUnselected_3", ABTextItem.jvm_paintUnselected_3)

ABTextItem.jvm_getLabelStringComponent_0 <- function(this) {
        return(ABStringComponent.jstatic_NULL_STRING_COMPONENT())
}
JR.defineMethod(ABTextItem.jclass, "jm_getLabelStringComponent_0", ABTextItem.jvm_getLabelStringComponent_0)

ABTextItem.jvm_getMinimumWidth_0 <- function(this) {
        return(JR.sendSuper(ABTextItem.jclass, this, "jm_getMinimumWidth_0"))
}
JR.defineMethod(ABTextItem.jclass, "jm_getMinimumWidth_0", ABTextItem.jvm_getMinimumWidth_0)

ABTextItem.jvm_getMinimumHeight_0 <- function(this) {
        return(JR.sendSuper(ABTextItem.jclass, this, "jm_getMinimumHeight_0"))
}
JR.defineMethod(ABTextItem.jclass, "jm_getMinimumHeight_0", ABTextItem.jvm_getMinimumHeight_0)

ABTextItem.jvm_getLabel_0 <- function(this) {
        return(JR.sendSuper(ABTextItem.jclass, this, "jm_getLabel_0"))
}
JR.defineMethod(ABTextItem.jclass, "jm_getLabel_0", ABTextItem.jvm_getLabel_0)

ABTextItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(ABTextItem.jclass, this, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(ABTextItem.jclass, "jm_paintXY_3", ABTextItem.jvm_paintXY_3)



