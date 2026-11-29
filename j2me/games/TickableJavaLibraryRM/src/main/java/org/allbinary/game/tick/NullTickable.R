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
# package org.allbinary.game.tick

NullTickable.jclass <- JR.newClass("NullTickable", function() JObject.jclass, function() list(TickableInterface.jclass),
    list(NAME = NULL), FALSE)
NullTickable.jcell_SINGLETON <- NULL
NullTickable.jclinitDone <- FALSE
NullTickable.jclinit <- function() {
    if (!NullTickable.jclinitDone) {
        NullTickable.jclinitDone <<- TRUE
        NullTickable.jcell_SINGLETON <<- NullTickable.jnew_0()
    }
    invisible(NULL)
}
NullTickable.jstatic_SINGLETON <- function() { NullTickable.jclinit(); NullTickable.jcell_SINGLETON }
NullTickable.jsetstatic_SINGLETON <- function(jvalue) { NullTickable.jclinit(); NullTickable.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullTickable.jfields <- function(this) {
    this$NAME <- "NulLTickable"
    invisible(NULL)
}
NullTickable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullTickable.jfields(this)
    invisible(this)
}
NullTickable.jnew_0 <- function() { this <- JR.newObject(NullTickable.jclass); NullTickable.jinit_0(this); this }

NullTickable.jm_getInstance_0 <- function() {
        return(NullTickable.jstatic_SINGLETON())
}

NullTickable.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(NullTickable.jclass, "jm_processTick_1", NullTickable.jvm_processTick_1)

NullTickable.jvm_getName_0 <- function(this) {
        return(this$NAME)
}
JR.defineMethod(NullTickable.jclass, "jm_getName_0", NullTickable.jvm_getName_0)



