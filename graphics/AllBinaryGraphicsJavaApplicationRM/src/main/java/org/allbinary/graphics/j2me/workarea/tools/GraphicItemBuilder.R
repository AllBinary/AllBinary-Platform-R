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

GraphicItemBuilder.jclass <- JR.newClass("GraphicItemBuilder", function() JObject.jclass, function() list(),
    list(), FALSE)
GraphicItemBuilder.jclinitDone <- FALSE
GraphicItemBuilder.jclinit <- function() {
    if (!GraphicItemBuilder.jclinitDone) {
        GraphicItemBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GraphicItemBuilder.jfields <- function(this) {
    invisible(NULL)
}

GraphicItemBuilder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GraphicItemBuilder.jfields(this)
    invisible(this)
}
GraphicItemBuilder.jnew_0 <- function() { this <- JR.newObject(GraphicItemBuilder.jclass); GraphicItemBuilder.jinit_0(this); this }

GraphicItemBuilder.jm_getInstance_1 <- function(node) {
        graphicItemName <- JR.send(node, "jm_getNodeName_0")
        if (JR.compareTo(graphicItemName, JR.get(PointsDomUtil.jm_getInstance_0(), "LINES")) == 0) {
            return(LinesGraphicItem.jnew_1(node))
        } else {
            JR.throw(Exception.jnew_1(JR.concat("Graphic Item Does Not Exist: ", JR.str(graphicItemName))))
        }
}



