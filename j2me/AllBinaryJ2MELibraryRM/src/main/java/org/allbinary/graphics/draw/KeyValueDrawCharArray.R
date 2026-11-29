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

KeyValueDrawCharArray.jclass <- JR.newClass("KeyValueDrawCharArray", function() JObject.jclass, function() list(UpdateMyFontInterface.jclass),
    list(myFontProcessor = NULL, LABEL = NULL, labelX = 0, valueX = 0, value = NULL, len = 0), FALSE)
KeyValueDrawCharArray.jclinitDone <- FALSE
KeyValueDrawCharArray.jclinit <- function() {
    if (!KeyValueDrawCharArray.jclinitDone) {
        KeyValueDrawCharArray.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyValueDrawCharArray.jfields <- function(this) {
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$value <- JR.send(CharArrayFactory.jm_getInstance_0(), "jm_getZeroCharArray_0")
    invisible(NULL)
    invisible(NULL)
}

KeyValueDrawCharArray.jinit_2 <- function(this, label, x) {
    JObject.jinit_0(this)
    KeyValueDrawCharArray.jfields(this)
        this$LABEL <- label
        this$labelX <- x
    invisible(this)
}
KeyValueDrawCharArray.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(KeyValueDrawCharArray.jclass); KeyValueDrawCharArray.jinit_2(this, jp1, jp2); this }

KeyValueDrawCharArray.jvm_updateMeasurement_1 <- function(this, graphics) {
        labelWidth <- JR.i32(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$LABEL) - JR.length(this$LABEL))
        this$valueX <- JR.i32(labelWidth + this$labelX)
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(KeyValueDrawCharArray.jclass, "jm_updateMeasurement_1", KeyValueDrawCharArray.jvm_updateMeasurement_1)

KeyValueDrawCharArray.jvm_paint_2 <- function(this, graphics, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_drawString_4", this$LABEL, this$labelX, y, 0)
        JR.send(graphics, "jm_drawChars_6", this$value, 0, this$len, this$valueX, y, 0)
}
JR.defineMethod(KeyValueDrawCharArray.jclass, "jm_paint_2", KeyValueDrawCharArray.jvm_paint_2)

KeyValueDrawCharArray.jvm_update_2 <- function(this, value, len) {
        this$value <- value
        this$len <- len
}
JR.defineMethod(KeyValueDrawCharArray.jclass, "jm_update_2", KeyValueDrawCharArray.jvm_update_2)



