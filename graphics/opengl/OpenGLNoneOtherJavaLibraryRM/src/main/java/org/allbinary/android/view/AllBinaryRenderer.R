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
# package org.allbinary.android.view

AllBinaryRenderer.jclass <- JR.newClass("AllBinaryRenderer", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryRenderer.jcell_instance <- NULL
AllBinaryRenderer.jclinitDone <- FALSE
AllBinaryRenderer.jclinit <- function() {
    if (!AllBinaryRenderer.jclinitDone) {
        AllBinaryRenderer.jclinitDone <<- TRUE
        AllBinaryRenderer.jcell_instance <<- AllBinaryRenderer.jnew_0()
    }
    invisible(NULL)
}
AllBinaryRenderer.jstatic_instance <- function() { AllBinaryRenderer.jclinit(); AllBinaryRenderer.jcell_instance }
AllBinaryRenderer.jsetstatic_instance <- function(jvalue) { AllBinaryRenderer.jclinit(); AllBinaryRenderer.jcell_instance <<- jvalue; invisible(jvalue) }

AllBinaryRenderer.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryRenderer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryRenderer.jfields(this)
    invisible(this)
}
AllBinaryRenderer.jnew_0 <- function() { this <- JR.newObject(AllBinaryRenderer.jclass); AllBinaryRenderer.jinit_0(this); this }

AllBinaryRenderer.jm_getInstance_0 <- function() {
        return(AllBinaryRenderer.jstatic_instance())
}

AllBinaryRenderer.jvm_setRunnable_1 <- function(this, runnable) {
}
JR.defineMethod(AllBinaryRenderer.jclass, "jm_setRunnable_1", AllBinaryRenderer.jvm_setRunnable_1)

AllBinaryRenderer.jvm_clearRunnable_0 <- function(this) {
}
JR.defineMethod(AllBinaryRenderer.jclass, "jm_clearRunnable_0", AllBinaryRenderer.jvm_clearRunnable_0)



