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
# package org.allbinary.game.layer

LayerPlacementTypeFactory.jclass <- JR.newClass("LayerPlacementTypeFactory", function() JObject.jclass, function() list(),
    list(MAP = NULL, LEFT = NULL, DOWN = NULL, UP = NULL, RIGHT = NULL), FALSE)
LayerPlacementTypeFactory.jcell_instance <- NULL
LayerPlacementTypeFactory.jclinitDone <- FALSE
LayerPlacementTypeFactory.jclinit <- function() {
    if (!LayerPlacementTypeFactory.jclinitDone) {
        LayerPlacementTypeFactory.jclinitDone <<- TRUE
        LayerPlacementTypeFactory.jcell_instance <<- LayerPlacementTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LayerPlacementTypeFactory.jstatic_instance <- function() { LayerPlacementTypeFactory.jclinit(); LayerPlacementTypeFactory.jcell_instance }
LayerPlacementTypeFactory.jsetstatic_instance <- function(jvalue) { LayerPlacementTypeFactory.jclinit(); LayerPlacementTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LayerPlacementTypeFactory.jfields <- function(this) {
    this$MAP <- LayerPlacementType.jnew_1(Integer.jstatic_MAX_VALUE())
    this$LEFT <- LayerPlacementType.jnew_1(JR.send(JR.get(DirectionFactory.jm_getInstance_0(), "LEFT"), "jm_getValue_0"))
    this$DOWN <- LayerPlacementType.jnew_1(JR.send(JR.get(DirectionFactory.jm_getInstance_0(), "DOWN"), "jm_getValue_0"))
    this$UP <- LayerPlacementType.jnew_1(JR.send(JR.get(DirectionFactory.jm_getInstance_0(), "UP"), "jm_getValue_0"))
    this$RIGHT <- LayerPlacementType.jnew_1(JR.send(JR.get(DirectionFactory.jm_getInstance_0(), "RIGHT"), "jm_getValue_0"))
    invisible(NULL)
}
LayerPlacementTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerPlacementTypeFactory.jfields(this)
    invisible(this)
}
LayerPlacementTypeFactory.jnew_0 <- function() { this <- JR.newObject(LayerPlacementTypeFactory.jclass); LayerPlacementTypeFactory.jinit_0(this); this }

LayerPlacementTypeFactory.jm_getInstance_0 <- function() {
        return(LayerPlacementTypeFactory.jstatic_instance())
}



