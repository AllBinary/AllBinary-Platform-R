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
# package org.allbinary.graphics.j2me.workarea.tools

SelectionToolFactory.jclass <- JR.newClass("SelectionToolFactory", function() JObject.jclass, function() list(GraphicsItemInterfaceFactoryInterface.jclass),
    list(), FALSE)
SelectionToolFactory.jclinitDone <- FALSE
SelectionToolFactory.jclinit <- function() {
    if (!SelectionToolFactory.jclinitDone) {
        SelectionToolFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectionToolFactory.jfields <- function(this) {
    invisible(NULL)
}
SelectionToolFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SelectionToolFactory.jfields(this)
    invisible(this)
}
SelectionToolFactory.jnew_0 <- function() { this <- JR.newObject(SelectionToolFactory.jclass); SelectionToolFactory.jinit_0(this); this }

SelectionToolFactory.jvm_getInstance_1 <- function(this, canvasJPanel) {
        return(SelectionTool.jnew_1(canvasJPanel))
}
JR.defineMethod(SelectionToolFactory.jclass, "jm_getInstance_1", SelectionToolFactory.jvm_getInstance_1)



