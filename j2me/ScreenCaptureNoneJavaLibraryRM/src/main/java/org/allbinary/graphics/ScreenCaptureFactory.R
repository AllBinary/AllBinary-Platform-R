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

ScreenCaptureFactory.jclass <- JR.newClass("ScreenCaptureFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenCaptureFactory.jcell_instance <- NULL
ScreenCaptureFactory.jclinitDone <- FALSE
ScreenCaptureFactory.jclinit <- function() {
    if (!ScreenCaptureFactory.jclinitDone) {
        ScreenCaptureFactory.jclinitDone <<- TRUE
        ScreenCaptureFactory.jcell_instance <<- ScreenCaptureNoneFactory.jm_getInstance_0()
    }
    invisible(NULL)
}
ScreenCaptureFactory.jstatic_instance <- function() { ScreenCaptureFactory.jclinit(); ScreenCaptureFactory.jcell_instance }
ScreenCaptureFactory.jsetstatic_instance <- function(jvalue) { ScreenCaptureFactory.jclinit(); ScreenCaptureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenCaptureFactory.jfields <- function(this) {
    invisible(NULL)
}
ScreenCaptureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenCaptureFactory.jfields(this)
    invisible(this)
}
ScreenCaptureFactory.jnew_0 <- function() { this <- JR.newObject(ScreenCaptureFactory.jclass); ScreenCaptureFactory.jinit_0(this); this }

ScreenCaptureFactory.jm_getInstance_0 <- function() {
        return(ScreenCaptureFactory.jstatic_instance())
}



