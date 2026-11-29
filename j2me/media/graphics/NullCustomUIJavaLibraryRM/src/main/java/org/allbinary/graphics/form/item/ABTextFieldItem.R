# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABTextFieldItem.jclass <- JR.newClass("ABTextFieldItem", function() ABTextItem.jclass, function() list(),
    list(font = NULL), FALSE)
ABTextFieldItem.jclinitDone <- FALSE
ABTextFieldItem.jclinit <- function() {
    if (!ABTextFieldItem.jclinitDone) {
        ABTextFieldItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABTextFieldItem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ABTextFieldItem.jinit_10 <- function(this, canvas, visitor, label, value, maxSize, layout, altText, font, backgroundBasicColor, foregroundBasicColor) {
        ABTextItem.jinit_5(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor)
        ABTextFieldItem.jfields(this)
        this$font <- font
    invisible(this)
}
ABTextFieldItem.jnew_10 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10) { this <- JR.newObject(ABTextFieldItem.jclass); ABTextFieldItem.jinit_10(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10); this }

ABTextFieldItem.jvm_getLabel_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_getLabel_0", ABTextFieldItem.jvm_getLabel_0)

ABTextFieldItem.jvm_setLabel_1 <- function(this, label) {
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_setLabel_1", ABTextFieldItem.jvm_setLabel_1)

ABTextFieldItem.jvm_getString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_getString_0", ABTextFieldItem.jvm_getString_0)

ABTextFieldItem.jvm_setString_1 <- function(this, string) {
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_setString_1", ABTextFieldItem.jvm_setString_1)

ABTextFieldItem.jvm_setFocus_1 <- function(this, state) {
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_setFocus_1", ABTextFieldItem.jvm_setFocus_1)

ABTextFieldItem.jvm_getFontHeight_0 <- function(this) {
        return(JR.send(this$font, "jm_getHeight_0"))
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_getFontHeight_0", ABTextFieldItem.jvm_getFontHeight_0)

ABTextFieldItem.jvm_setBackgroundBasicColorP_1 <- function(this, basicColor) {
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_setBackgroundBasicColorP_1", ABTextFieldItem.jvm_setBackgroundBasicColorP_1)

ABTextFieldItem.jvm_setForegroundBasicColorP_1 <- function(this, basicColor) {
}
JR.defineMethod(ABTextFieldItem.jclass, "jm_setForegroundBasicColorP_1", ABTextFieldItem.jvm_setForegroundBasicColorP_1)



