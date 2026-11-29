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
# package org.allbinary.graphics

ItemColorFactory.jclass <- JR.newClass("ItemColorFactory", function() JObject.jclass, function() list(),
    list(INVERT_PAINT = 0, PAINT = 0, TEXT_FIELD_NO_FOCUS = 0), FALSE)
ItemColorFactory.jcell_instance <- NULL
ItemColorFactory.jclinitDone <- FALSE
ItemColorFactory.jclinit <- function() {
    if (!ItemColorFactory.jclinitDone) {
        ItemColorFactory.jclinitDone <<- TRUE
        ItemColorFactory.jcell_instance <<- ItemColorFactory.jnew_0()
    }
    invisible(NULL)
}
ItemColorFactory.jstatic_instance <- function() { ItemColorFactory.jclinit(); ItemColorFactory.jcell_instance }
ItemColorFactory.jsetstatic_instance <- function(jvalue) { ItemColorFactory.jclinit(); ItemColorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ItemColorFactory.jfields <- function(this) {
    this$INVERT_PAINT <- JR.i32(0xFF000000)
    this$PAINT <- JR.i32(0xFFe07718)
    this$TEXT_FIELD_NO_FOCUS <- 0x7F7F7F
    invisible(NULL)
}
ItemColorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ItemColorFactory.jfields(this)
    invisible(this)
}
ItemColorFactory.jnew_0 <- function() { this <- JR.newObject(ItemColorFactory.jclass); ItemColorFactory.jinit_0(this); this }

ItemColorFactory.jm_getInstance_0 <- function() {
        return(ItemColorFactory.jstatic_instance())
}



