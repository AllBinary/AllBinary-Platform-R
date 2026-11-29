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
# package org.allbinary.graphics.form.item

CustomTextBox.jclass <- JR.newClass("CustomTextBox", function() GameCommandCanvas.jclass, function() list(RawKeyEventListener.jclass),
    list(textFieldItem = NULL, inputFactory = NULL), FALSE)
CustomTextBox.jclinitDone <- FALSE
CustomTextBox.jclinit <- function() {
    if (!CustomTextBox.jclinitDone) {
        CustomTextBox.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextBox.jfields <- function(this) {
    invisible(NULL)
    this$inputFactory <- InputFactory.jm_getInstance_0()
    invisible(NULL)
}

CustomTextBox.jinit_8 <- function(this, cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) {
        GameCommandCanvas.jinit_4(this, cmdListener, label, backgroundBasicColor, foregroundBasicColor)
        CustomTextBox.jfields(this)
        stringUtil <- StringUtil.jm_getInstance_0()
        textFieldItem <- ABTextFieldItem.jnew_10(this, TextItemVisitor.jnew_0(), JR.get(stringUtil, "EMPTY_STRING"), JR.get(stringUtil, "EMPTY_STRING"), maxSize, 0, JR.get(stringUtil, "EMPTY_STRING"), font, backgroundBasicColor, foregroundBasicColor)
        JR.send(textFieldItem, "jm_setString_1", text)
        this$textFieldItem <- textFieldItem
        JR.send(this, "jm_setTitle_1", label)
    invisible(this)
}
CustomTextBox.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(CustomTextBox.jclass); CustomTextBox.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

CustomTextBox.jvm_submit_0 <- function(this) {
}
JR.defineMethod(CustomTextBox.jclass, "jm_submit_0", CustomTextBox.jvm_submit_0)

CustomTextBox.jvm_onEventRaw_3 <- function(this, keyCode, deviceId, repeated) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_appendint_1", keyCode)), this, "onEvent")
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, deviceId)
}
JR.defineMethod(CustomTextBox.jclass, "jm_onEventRaw_3", CustomTextBox.jvm_onEventRaw_3)

CustomTextBox.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(CustomTextBox.jclass, "jm_keyPressed_1", CustomTextBox.jvm_keyPressed_1)

CustomTextBox.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(CustomTextBox.jclass, "jm_keyReleased_1", CustomTextBox.jvm_keyReleased_1)

CustomTextBox.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(CustomTextBox.jclass, "jm_keyRepeated_1", CustomTextBox.jvm_keyRepeated_1)

CustomTextBox.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "KEY_PRESSED"))
            platformKeyFactory <- PlatformKeyFactory.jm_getInstance_0()
            input <- JR.send(this$inputFactory, "jm_getInstanceById_1", keyCode)
            if (JR.send(platformKeyFactory, "jm_isSubmission_1", input)) {
                JR.send(this, "jm_submit_0")
            } else {
                JR.send(this$textFieldItem, "jm_keyPressed_1", keyCode)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "KEY_PRESSED"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomTextBox.jclass, "jm_keyPressedByDevice_2", CustomTextBox.jvm_keyPressedByDevice_2)

CustomTextBox.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
}
JR.defineMethod(CustomTextBox.jclass, "jm_keyReleasedByDevice_2", CustomTextBox.jvm_keyReleasedByDevice_2)

CustomTextBox.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", this$backgroundColor)
        JR.send(graphics, "jm_fillRect_4", 0, 0, JR.send(this$displayInfo, "jm_getLastWidth_0"), JR.send(this$displayInfo, "jm_getLastHeight_0"))
        JR.send(graphics, "jm_setColor_1", this$foregroundColor)
        if (!J2MEUtil.jm_isJ2ME_0()) {
            JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getTitle_0"), 8, 1, 0)
        }
        JR.send(this, "jm_paintXY_3", graphics, 8, JR.i32(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_getHeight_0") + 2))
        JR.sendSuper(CustomTextBox.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(CustomTextBox.jclass, "jm_paint_1", CustomTextBox.jvm_paint_1)

CustomTextBox.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$textFieldItem, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(CustomTextBox.jclass, "jm_paintXY_3", CustomTextBox.jvm_paintXY_3)

CustomTextBox.jvm_getTextFieldItem_0 <- function(this) {
        return(this$textFieldItem)
}
JR.defineMethod(CustomTextBox.jclass, "jm_getTextFieldItem_0", CustomTextBox.jvm_getTextFieldItem_0)



