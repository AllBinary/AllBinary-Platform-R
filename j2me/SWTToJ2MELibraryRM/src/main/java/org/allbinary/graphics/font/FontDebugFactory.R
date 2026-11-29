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
# package org.allbinary.graphics.font

FontDebugFactory.jclass <- JR.newClass("FontDebugFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
FontDebugFactory.jcell_instance <- NULL
FontDebugFactory.jclinitDone <- FALSE
FontDebugFactory.jclinit <- function() {
    if (!FontDebugFactory.jclinitDone) {
        FontDebugFactory.jclinitDone <<- TRUE
        FontDebugFactory.jcell_instance <<- FontDebugFactory.jnew_0()
    }
    invisible(NULL)
}
FontDebugFactory.jstatic_instance <- function() { FontDebugFactory.jclinit(); FontDebugFactory.jcell_instance }
FontDebugFactory.jsetstatic_instance <- function(jvalue) { FontDebugFactory.jclinit(); FontDebugFactory.jcell_instance <<- jvalue; invisible(jvalue) }

FontDebugFactory.jfields <- function(this) {
    invisible(NULL)
}
FontDebugFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FontDebugFactory.jfields(this)
    invisible(this)
}
FontDebugFactory.jnew_0 <- function() { this <- JR.newObject(FontDebugFactory.jclass); FontDebugFactory.jinit_0(this); this }

FontDebugFactory.jm_getInstance_0 <- function() {
        return(FontDebugFactory.jstatic_instance())
}

FontDebugFactory.jvm_setFont_2 <- function(this, font, graphics) {
        JR.send(graphics, "jm_setFont_1", font)
}
JR.defineMethod(FontDebugFactory.jclass, "jm_setFont_2", FontDebugFactory.jvm_setFont_2)



