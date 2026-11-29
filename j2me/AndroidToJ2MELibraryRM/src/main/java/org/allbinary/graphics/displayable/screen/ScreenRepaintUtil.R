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
# package org.allbinary.graphics.displayable.screen

ScreenRepaintUtil.jclass <- JR.newClass("ScreenRepaintUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenRepaintUtil.jclinitDone <- FALSE
ScreenRepaintUtil.jclinit <- function() {
    if (!ScreenRepaintUtil.jclinitDone) {
        ScreenRepaintUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScreenRepaintUtil.jfields <- function(this) {
    invisible(NULL)
}
ScreenRepaintUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenRepaintUtil.jfields(this)
    invisible(this)
}
ScreenRepaintUtil.jnew_0 <- function() { this <- JR.newObject(ScreenRepaintUtil.jclass); ScreenRepaintUtil.jinit_0(this); this }

ScreenRepaintUtil.jm_repaint_1 <- function(displayable) {
        canvas <- displayable
        JR.send(canvas, "jm_repaint_0")
}



