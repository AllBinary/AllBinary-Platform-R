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
# package org.allbinary.animation.text

TextChangeListener.jclass <- JR.newClass("TextChangeListener", function() JObject.jclass, function() list(),
    list(), FALSE)
TextChangeListener.jcell_instance <- NULL
TextChangeListener.jclinitDone <- FALSE
TextChangeListener.jclinit <- function() {
    if (!TextChangeListener.jclinitDone) {
        TextChangeListener.jclinitDone <<- TRUE
        TextChangeListener.jcell_instance <<- TextChangeListener.jnew_0()
    }
    invisible(NULL)
}
TextChangeListener.jstatic_instance <- function() { TextChangeListener.jclinit(); TextChangeListener.jcell_instance }
TextChangeListener.jsetstatic_instance <- function(jvalue) { TextChangeListener.jclinit(); TextChangeListener.jcell_instance <<- jvalue; invisible(jvalue) }

TextChangeListener.jfields <- function(this) {
    invisible(NULL)
}
TextChangeListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TextChangeListener.jfields(this)
    invisible(this)
}
TextChangeListener.jnew_0 <- function() { this <- JR.newObject(TextChangeListener.jclass); TextChangeListener.jinit_0(this); this }

TextChangeListener.jm_getInstance_0 <- function() {
        return(TextChangeListener.jstatic_instance())
}

TextChangeListener.jvm_onMeasure_0 <- function(this) {
}
JR.defineMethod(TextChangeListener.jclass, "jm_onMeasure_0", TextChangeListener.jvm_onMeasure_0)



