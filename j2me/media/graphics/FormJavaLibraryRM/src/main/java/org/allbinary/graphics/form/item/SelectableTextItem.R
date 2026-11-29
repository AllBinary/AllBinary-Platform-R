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

SelectableTextItem.jclass <- JR.newClass("SelectableTextItem", function() ABTextItem.jclass, function() list(),
    list(), FALSE)
SelectableTextItem.jclinitDone <- FALSE
SelectableTextItem.jclinit <- function() {
    if (!SelectableTextItem.jclinitDone) {
        SelectableTextItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectableTextItem.jfields <- function(this) {
    invisible(NULL)
}

SelectableTextItem.jinit_5 <- function(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ABTextItem.jinit_5(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor)
        SelectableTextItem.jfields(this)
    invisible(this)
}
SelectableTextItem.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(SelectableTextItem.jclass); SelectableTextItem.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

SelectableTextItem.jvm_isFocusable_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SelectableTextItem.jclass, "jm_isFocusable_0", SelectableTextItem.jvm_isFocusable_0)

SelectableTextItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        stringComponent <- JR.send(this, "jm_getLabelStringComponent_0")
        if (!is.null(stringComponent)) {
            JR.send(graphics, "jm_setColor_1", JR.send(JR.send(stringComponent, "jm_getForegroundBasicColor_0"), "jm_intValue_0"))
        }
        JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getLabel_0"), JR.i32(x + 2), y, 0)
}
JR.defineMethod(SelectableTextItem.jclass, "jm_paintXY_3", SelectableTextItem.jvm_paintXY_3)



