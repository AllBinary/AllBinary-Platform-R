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

ScreenCapture.jclass <- JR.newClass("ScreenCapture", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenCapture.jclinitDone <- FALSE
ScreenCapture.jclinit <- function() {
    if (!ScreenCapture.jclinitDone) {
        ScreenCapture.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScreenCapture.jfields <- function(this) {
    invisible(NULL)
}
ScreenCapture.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenCapture.jfields(this)
    invisible(this)
}
ScreenCapture.jnew_0 <- function() { this <- JR.newObject(ScreenCapture.jclass); ScreenCapture.jinit_0(this); this }

ScreenCapture.jvm_saveFrame_0 <- function(this) {
}
JR.defineMethod(ScreenCapture.jclass, "jm_saveFrame_0", ScreenCapture.jvm_saveFrame_0)

ScreenCapture.jvm_startRecording_0 <- function(this) {
}
JR.defineMethod(ScreenCapture.jclass, "jm_startRecording_0", ScreenCapture.jvm_startRecording_0)

ScreenCapture.jvm_endRecording_0 <- function(this) {
}
JR.defineMethod(ScreenCapture.jclass, "jm_endRecording_0", ScreenCapture.jvm_endRecording_0)



