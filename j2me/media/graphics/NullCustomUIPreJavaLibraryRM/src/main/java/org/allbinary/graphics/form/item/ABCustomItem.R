# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABCustomItem.jclass <- JR.newClass("ABCustomItem", function() JObject.jclass, function() list(),
    list(), FALSE)
ABCustomItem.jcell_NULL_CUSTOM_ITEM <- NULL
ABCustomItem.jclinitDone <- FALSE
ABCustomItem.jclinit <- function() {
    if (!ABCustomItem.jclinitDone) {
        ABCustomItem.jclinitDone <<- TRUE
        ABCustomItem.jcell_NULL_CUSTOM_ITEM <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
ABCustomItem.jstatic_NULL_CUSTOM_ITEM <- function() { ABCustomItem.jclinit(); ABCustomItem.jcell_NULL_CUSTOM_ITEM }
ABCustomItem.jsetstatic_NULL_CUSTOM_ITEM <- function(jvalue) { ABCustomItem.jclinit(); ABCustomItem.jcell_NULL_CUSTOM_ITEM <<- jvalue; invisible(jvalue) }

ABCustomItem.jfields <- function(this) {
    invisible(NULL)
}

ABCustomItem.jinit_3 <- function(this, label, backgroundBasicColor, foregroundBasicColor) {
    JObject.jinit_0(this)
    ABCustomItem.jfields(this)
    invisible(this)
}
ABCustomItem.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ABCustomItem.jclass); ABCustomItem.jinit_3(this, jp1, jp2, jp3); this }

ABCustomItem.jm_getNullInstance_0 <- function() {
        if (JR.same(ABCustomItem.jstatic_NULL_CUSTOM_ITEM(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ABCustomItem.jsetstatic_NULL_CUSTOM_ITEM(ABCustomItem.jnew_3(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(ABCustomItem.jstatic_NULL_CUSTOM_ITEM())
}

ABCustomItem.jvm_setOwner_1 <- function(this, owner) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_setOwner_1", ABCustomItem.jvm_setOwner_1)

ABCustomItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_paintXY_3", ABCustomItem.jvm_paintXY_3)

ABCustomItem.jvm_paintUnselected_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_paintUnselected_3", ABCustomItem.jvm_paintUnselected_3)

ABCustomItem.jvm_isFocusable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ABCustomItem.jclass, "jm_isFocusable_0", ABCustomItem.jvm_isFocusable_0)

ABCustomItem.jvm_getLabel_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ABCustomItem.jclass, "jm_getLabel_0", ABCustomItem.jvm_getLabel_0)

ABCustomItem.jvm_setLabel_1 <- function(this, label) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_setLabel_1", ABCustomItem.jvm_setLabel_1)

ABCustomItem.jvm_getHeight_0 <- function(this) {
        return(0)
}
JR.defineMethod(ABCustomItem.jclass, "jm_getHeight_0", ABCustomItem.jvm_getHeight_0)

ABCustomItem.jvm_setHeight_1 <- function(this, height) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_setHeight_1", ABCustomItem.jvm_setHeight_1)

ABCustomItem.jvm_getValue_0 <- function(this) {
        return(0.0)
}
JR.defineMethod(ABCustomItem.jclass, "jm_getValue_0", ABCustomItem.jvm_getValue_0)

ABCustomItem.jvm_setValue_1 <- function(this, value) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_setValue_1", ABCustomItem.jvm_setValue_1)

ABCustomItem.jvm_getMinimumWidth_0 <- function(this) {
        return(0)
}
JR.defineMethod(ABCustomItem.jclass, "jm_getMinimumWidth_0", ABCustomItem.jvm_getMinimumWidth_0)

ABCustomItem.jvm_getMinimumHeight_0 <- function(this) {
        return(0)
}
JR.defineMethod(ABCustomItem.jclass, "jm_getMinimumHeight_0", ABCustomItem.jvm_getMinimumHeight_0)

ABCustomItem.jvm_preMeasurement_1 <- function(this, graphics) {
}
JR.defineMethod(ABCustomItem.jclass, "jm_preMeasurement_1", ABCustomItem.jvm_preMeasurement_1)



