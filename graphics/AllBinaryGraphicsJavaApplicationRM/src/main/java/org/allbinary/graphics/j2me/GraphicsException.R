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
# package org.allbinary.graphics.j2me

GraphicsException.jclass <- JR.newClass("GraphicsException", function() Exception.jclass, function() list(),
    list(logUtil = NULL, guiLog = NULL), FALSE)
GraphicsException.jclinitDone <- FALSE
GraphicsException.jclinit <- function() {
    if (!GraphicsException.jclinitDone) {
        GraphicsException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GraphicsException.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$guiLog <- GuiLog.jm_getInstance_0()
    invisible(NULL)
}

GraphicsException.jinit_3 <- function(this, jp1, jp2, jp3) {
    invisible(this)
}
GraphicsException.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GraphicsException.jclass); GraphicsException.jinit_3(this, jp1, jp2, jp3); this }



