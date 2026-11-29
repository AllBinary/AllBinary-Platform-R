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

GraphicItemFactory.jclass <- JR.newClass("GraphicItemFactory", function() JObject.jclass, function() list(),
    list(graphicItems = NULL, DEFAULT = NULL), FALSE)
GraphicItemFactory.jcell_instance <- NULL
GraphicItemFactory.jclinitDone <- FALSE
GraphicItemFactory.jclinit <- function() {
    if (!GraphicItemFactory.jclinitDone) {
        GraphicItemFactory.jclinitDone <<- TRUE
        GraphicItemFactory.jcell_instance <<- GraphicItemFactory.jnew_0()
    }
    invisible(NULL)
}
GraphicItemFactory.jstatic_instance <- function() { GraphicItemFactory.jclinit(); GraphicItemFactory.jcell_instance }
GraphicItemFactory.jsetstatic_instance <- function(jvalue) { GraphicItemFactory.jclinit(); GraphicItemFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GraphicItemFactory.jfields <- function(this) {
    invisible(NULL)
    this$DEFAULT <- SelectionToolFactory.jnew_0()
    invisible(NULL)
}

GraphicItemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GraphicItemFactory.jfields(this)
        this$graphicItems <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(this$graphicItems, "jm_put_2", LinesGraphicItem.jm_getStaticName_0(), LinesGraphicItemFactory.jnew_0())
    invisible(this)
}
GraphicItemFactory.jnew_0 <- function() { this <- JR.newObject(GraphicItemFactory.jclass); GraphicItemFactory.jinit_0(this); this }

GraphicItemFactory.jm_getInstance_0 <- function() {
        return(GraphicItemFactory.jstatic_instance())
}

GraphicItemFactory.jvm_getInstance_1 <- function(this, jp1) {
}
JR.defineMethod(GraphicItemFactory.jclass, "jm_getInstance_1", GraphicItemFactory.jvm_getInstance_1)



