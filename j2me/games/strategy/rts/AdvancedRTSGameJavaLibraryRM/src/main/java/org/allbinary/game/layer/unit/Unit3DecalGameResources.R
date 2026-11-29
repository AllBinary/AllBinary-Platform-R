# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

Unit3DecalGameResources.jclass <- JR.newClass("Unit3DecalGameResources", function() BasicGameResources.jclass, function() list(),
    list(), FALSE)
Unit3DecalGameResources.jcell_instance <- NULL
Unit3DecalGameResources.jclinitDone <- FALSE
Unit3DecalGameResources.jclinit <- function() {
    if (!Unit3DecalGameResources.jclinitDone) {
        Unit3DecalGameResources.jclinitDone <<- TRUE
        Unit3DecalGameResources.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
Unit3DecalGameResources.jstatic_instance <- function() { Unit3DecalGameResources.jclinit(); Unit3DecalGameResources.jcell_instance }
Unit3DecalGameResources.jsetstatic_instance <- function(jvalue) { Unit3DecalGameResources.jclinit(); Unit3DecalGameResources.jcell_instance <<- jvalue; invisible(jvalue) }

Unit3DecalGameResources.jfields <- function(this) {
    invisible(NULL)
}

Unit3DecalGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    Unit3DecalGameResources.jfields(this)
        ROOT <- "/unit_decal"
        SMALL <- "_40_by_40.png"
        MEDIUM <- SMALL
        SIZE_FOUR <- SMALL
        SIZE_FIVE <- SMALL
        SIZE_SIX <- SMALL
        SIZE <- JR.arrayOf(list(), SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        JR.sendSuper(Unit3DecalGameResources.jclass, this, "jm_init_2", ROOT, SIZE)
    invisible(this)
}
Unit3DecalGameResources.jnew_0 <- function() { this <- JR.newObject(Unit3DecalGameResources.jclass); Unit3DecalGameResources.jinit_0(this); this }

Unit3DecalGameResources.jm_getInstance_0 <- function() {
        if (JR.same(Unit3DecalGameResources.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            Unit3DecalGameResources.jsetstatic_instance(Unit3DecalGameResources.jnew_0())
        }
        return(Unit3DecalGameResources.jstatic_instance())
}

Unit3DecalGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(Unit3DecalGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
}
JR.defineMethod(Unit3DecalGameResources.jclass, "jm_append_2", Unit3DecalGameResources.jvm_append_2)

Unit3DecalGameResources.jvm_getString_0 <- function(this) {
        if (AndroidUtil.jm_isAndroid_0()) {
            return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getStringForFeature_1", JR.get(GraphicsFeatureFactory.jm_getInstance_0(), "SPRITE_QUARTER_ROTATION_GRAPHICS")))
        } else {
            return(JR.sendSuper(Unit3DecalGameResources.jclass, this, "jm_getString_0"))
        }
}
JR.defineMethod(Unit3DecalGameResources.jclass, "jm_getString_0", Unit3DecalGameResources.jvm_getString_0)



