# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.displayable.canvas

NullDemoPaintable.jclass <- JR.newClass("NullDemoPaintable", function() JObject.jclass, function() list(DemoPaintableInterface.jclass),
    list(), FALSE)
NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE <- NULL
NullDemoPaintable.jclinitDone <- FALSE
NullDemoPaintable.jclinit <- function() {
    if (!NullDemoPaintable.jclinitDone) {
        NullDemoPaintable.jclinitDone <<- TRUE
        NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE <<- NullDemoPaintable.jnew_0()
    }
    invisible(NULL)
}
NullDemoPaintable.jstatic_NULL_DEMO_PAINTABLE <- function() { NullDemoPaintable.jclinit(); NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE }
NullDemoPaintable.jsetstatic_NULL_DEMO_PAINTABLE <- function(jvalue) { NullDemoPaintable.jclinit(); NullDemoPaintable.jcell_NULL_DEMO_PAINTABLE <<- jvalue; invisible(jvalue) }

NullDemoPaintable.jfields <- function(this) {
    invisible(NULL)
}
NullDemoPaintable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullDemoPaintable.jfields(this)
    invisible(this)
}
NullDemoPaintable.jnew_0 <- function() { this <- JR.newObject(NullDemoPaintable.jclass); NullDemoPaintable.jinit_0(this); this }

NullDemoPaintable.jvm_showGamePaintable_0 <- function(this) {
}
JR.defineMethod(NullDemoPaintable.jclass, "jm_showGamePaintable_0", NullDemoPaintable.jvm_showGamePaintable_0)



