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
# package org.allbinary.graphics.draw

KeyValueDrawString.jclass <- JR.newClass("KeyValueDrawString", function() JObject.jclass, function() list(UpdateMyFontInterface.jclass),
    list(myFontProcessor = NULL, LABEL = NULL, labelX = 0, valueX = 0, value = NULL), FALSE)
KeyValueDrawString.jclinitDone <- FALSE
KeyValueDrawString.jclinit <- function() {
    if (!KeyValueDrawString.jclinitDone) {
        KeyValueDrawString.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyValueDrawString.jfields <- function(this) {
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$value <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

KeyValueDrawString.jinit_2 <- function(this, label, x) {
    JObject.jinit_0(this)
    KeyValueDrawString.jfields(this)
        this$LABEL <- label
        this$labelX <- x
    invisible(this)
}
KeyValueDrawString.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(KeyValueDrawString.jclass); KeyValueDrawString.jinit_2(this, jp1, jp2); this }

KeyValueDrawString.jvm_updateMeasurement_1 <- function(this, graphics) {
        labelWidth <- JR.i32(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$LABEL) - JR.length(this$LABEL))
        this$valueX <- JR.i32(labelWidth + this$labelX)
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(KeyValueDrawString.jclass, "jm_updateMeasurement_1", KeyValueDrawString.jvm_updateMeasurement_1)

KeyValueDrawString.jvm_paint_2 <- function(this, graphics, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_drawString_4", this$LABEL, this$labelX, y, 0)
        JR.send(graphics, "jm_drawString_4", this$value, this$valueX, y, 0)
}
JR.defineMethod(KeyValueDrawString.jclass, "jm_paint_2", KeyValueDrawString.jvm_paint_2)

KeyValueDrawString.jvm_update_1 <- function(this, value) {
        this$value <- value
}
JR.defineMethod(KeyValueDrawString.jclass, "jm_update_1", KeyValueDrawString.jvm_update_1)



