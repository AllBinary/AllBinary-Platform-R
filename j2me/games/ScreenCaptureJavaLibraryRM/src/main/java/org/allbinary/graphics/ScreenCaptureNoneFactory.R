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

ScreenCaptureNoneFactory.jclass <- JR.newClass("ScreenCaptureNoneFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenCaptureNoneFactory.jcell_instance <- NULL
ScreenCaptureNoneFactory.jclinitDone <- FALSE
ScreenCaptureNoneFactory.jclinit <- function() {
    if (!ScreenCaptureNoneFactory.jclinitDone) {
        ScreenCaptureNoneFactory.jclinitDone <<- TRUE
        ScreenCaptureNoneFactory.jcell_instance <<- ScreenCapture.jnew_0()
    }
    invisible(NULL)
}
ScreenCaptureNoneFactory.jstatic_instance <- function() { ScreenCaptureNoneFactory.jclinit(); ScreenCaptureNoneFactory.jcell_instance }
ScreenCaptureNoneFactory.jsetstatic_instance <- function(jvalue) { ScreenCaptureNoneFactory.jclinit(); ScreenCaptureNoneFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenCaptureNoneFactory.jfields <- function(this) {
    invisible(NULL)
}
ScreenCaptureNoneFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenCaptureNoneFactory.jfields(this)
    invisible(this)
}
ScreenCaptureNoneFactory.jnew_0 <- function() { this <- JR.newObject(ScreenCaptureNoneFactory.jclass); ScreenCaptureNoneFactory.jinit_0(this); this }

ScreenCaptureNoneFactory.jm_getInstance_0 <- function() {
        return(ScreenCaptureNoneFactory.jstatic_instance())
}



