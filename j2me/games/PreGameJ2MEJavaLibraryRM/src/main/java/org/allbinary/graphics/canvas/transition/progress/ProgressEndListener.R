# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.graphics.canvas.transition.progress

ProgressEndListener.jclass <- JR.newClass("ProgressEndListener", function() JObject.jclass, function() list(),
    list(), FALSE)
ProgressEndListener.jcell_instance <- NULL
ProgressEndListener.jclinitDone <- FALSE
ProgressEndListener.jclinit <- function() {
    if (!ProgressEndListener.jclinitDone) {
        ProgressEndListener.jclinitDone <<- TRUE
        ProgressEndListener.jcell_instance <<- ProgressEndListener.jnew_0()
    }
    invisible(NULL)
}
ProgressEndListener.jstatic_instance <- function() { ProgressEndListener.jclinit(); ProgressEndListener.jcell_instance }
ProgressEndListener.jsetstatic_instance <- function(jvalue) { ProgressEndListener.jclinit(); ProgressEndListener.jcell_instance <<- jvalue; invisible(jvalue) }

ProgressEndListener.jfields <- function(this) {
    invisible(NULL)
}
ProgressEndListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProgressEndListener.jfields(this)
    invisible(this)
}
ProgressEndListener.jnew_0 <- function() { this <- JR.newObject(ProgressEndListener.jclass); ProgressEndListener.jinit_0(this); this }

ProgressEndListener.jvm_onEndEvent_0 <- function(this) {
}
JR.defineMethod(ProgressEndListener.jclass, "jm_onEndEvent_0", ProgressEndListener.jvm_onEndEvent_0)



