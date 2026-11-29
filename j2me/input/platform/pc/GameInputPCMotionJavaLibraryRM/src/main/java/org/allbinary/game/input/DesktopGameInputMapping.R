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
# package org.allbinary.game.input

DesktopGameInputMapping.jclass <- JR.newClass("DesktopGameInputMapping", function() PCGameInputMapping.jclass, function() list(),
    list(), FALSE)
DesktopGameInputMapping.jclinitDone <- FALSE
DesktopGameInputMapping.jclinit <- function() {
    if (!DesktopGameInputMapping.jclinitDone) {
        DesktopGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DesktopGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}
DesktopGameInputMapping.jinit_0 <- function(this) {
    PCGameInputMapping.jinit_0(this)
    DesktopGameInputMapping.jfields(this)
    invisible(this)
}
DesktopGameInputMapping.jnew_0 <- function() { this <- JR.newObject(DesktopGameInputMapping.jclass); DesktopGameInputMapping.jinit_0(this); this }

DesktopGameInputMapping.jvm_getDefault_0 <- function(this) {
        return(JR.send(DesktopDefaultGameInputMapping.jnew_0(), "jm_getInputMapping_0"))
}
JR.defineMethod(DesktopGameInputMapping.jclass, "jm_getDefault_0", DesktopGameInputMapping.jvm_getDefault_0)



