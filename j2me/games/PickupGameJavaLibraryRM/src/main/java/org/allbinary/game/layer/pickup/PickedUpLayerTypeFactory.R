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
# package org.allbinary.game.layer.pickup

PickedUpLayerTypeFactory.jclass <- JR.newClass("PickedUpLayerTypeFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, BEAM = NULL, MINE = NULL, PROJECTILE = NULL, ENHANCEMENT = NULL, MORPH = NULL, PART = NULL, HEAL = NULL, LIFE = NULL, POINTS = NULL), FALSE)
PickedUpLayerTypeFactory.jcell_instance <- NULL
PickedUpLayerTypeFactory.jclinitDone <- FALSE
PickedUpLayerTypeFactory.jclinit <- function() {
    if (!PickedUpLayerTypeFactory.jclinitDone) {
        PickedUpLayerTypeFactory.jclinitDone <<- TRUE
        PickedUpLayerTypeFactory.jcell_instance <<- PickedUpLayerTypeFactory.jnew_0()
    }
    invisible(NULL)
}
PickedUpLayerTypeFactory.jstatic_instance <- function() { PickedUpLayerTypeFactory.jclinit(); PickedUpLayerTypeFactory.jcell_instance }
PickedUpLayerTypeFactory.jsetstatic_instance <- function(jvalue) { PickedUpLayerTypeFactory.jclinit(); PickedUpLayerTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PickedUpLayerTypeFactory.jfields <- function(this) {
    this$NONE <- PickedUpLayerType.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
    this$BEAM <- PickedUpLayerType.jnew_1("BEAM")
    this$MINE <- PickedUpLayerType.jnew_1("MINE")
    this$PROJECTILE <- PickedUpLayerType.jnew_1("PROJECTILE")
    this$ENHANCEMENT <- PickedUpLayerType.jnew_1("Enhancement")
    this$MORPH <- PickedUpLayerType.jnew_1("Morph")
    this$PART <- PickedUpLayerType.jnew_1("Part")
    this$HEAL <- PickedUpLayerType.jnew_1("Heal")
    this$LIFE <- PickedUpLayerType.jnew_1("Life")
    this$POINTS <- PickedUpLayerType.jnew_1("Points")
    invisible(NULL)
}
PickedUpLayerTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PickedUpLayerTypeFactory.jfields(this)
    invisible(this)
}
PickedUpLayerTypeFactory.jnew_0 <- function() { this <- JR.newObject(PickedUpLayerTypeFactory.jclass); PickedUpLayerTypeFactory.jinit_0(this); this }

PickedUpLayerTypeFactory.jm_getInstance_0 <- function() {
        return(PickedUpLayerTypeFactory.jstatic_instance())
}



