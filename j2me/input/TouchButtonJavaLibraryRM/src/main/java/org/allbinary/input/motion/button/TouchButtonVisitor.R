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
# package org.allbinary.input.motion.button

TouchButtonVisitor.jclass <- JR.newClass("TouchButtonVisitor", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchButtonVisitor.jclinitDone <- FALSE
TouchButtonVisitor.jclinit <- function() {
    if (!TouchButtonVisitor.jclinitDone) {
        TouchButtonVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonVisitor.jfields <- function(this) {
    invisible(NULL)
}
TouchButtonVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonVisitor.jfields(this)
    invisible(this)
}
TouchButtonVisitor.jnew_0 <- function() { this <- JR.newObject(TouchButtonVisitor.jclass); TouchButtonVisitor.jinit_0(this); this }

TouchButtonVisitor.jvm_process_2 <- function(this, touchButtonInput, string) {
}
JR.defineMethod(TouchButtonVisitor.jclass, "jm_process_2", TouchButtonVisitor.jvm_process_2)



