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

Unit1DecalGameResources.jclass <- JR.newClass("Unit1DecalGameResources", function() BasicGameResources.jclass, function() list(),
    list(), FALSE)
Unit1DecalGameResources.jcell_instance <- NULL
Unit1DecalGameResources.jclinitDone <- FALSE
Unit1DecalGameResources.jclinit <- function() {
    if (!Unit1DecalGameResources.jclinitDone) {
        Unit1DecalGameResources.jclinitDone <<- TRUE
        Unit1DecalGameResources.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
Unit1DecalGameResources.jstatic_instance <- function() { Unit1DecalGameResources.jclinit(); Unit1DecalGameResources.jcell_instance }
Unit1DecalGameResources.jsetstatic_instance <- function(jvalue) { Unit1DecalGameResources.jclinit(); Unit1DecalGameResources.jcell_instance <<- jvalue; invisible(jvalue) }

Unit1DecalGameResources.jfields <- function(this) {
    invisible(NULL)
}

Unit1DecalGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    Unit1DecalGameResources.jfields(this)
        ROOT <- "/unit_decal"
        SMALL <- "_20_by_20.png"
        MEDIUM <- SMALL
        SIZE_FOUR <- SMALL
        SIZE_FIVE <- SMALL
        SIZE_SIX <- SMALL
        SIZE <- JR.arrayOf(list(), SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        JR.sendSuper(Unit1DecalGameResources.jclass, this, "jm_init_2", ROOT, SIZE)
    invisible(this)
}
Unit1DecalGameResources.jnew_0 <- function() { this <- JR.newObject(Unit1DecalGameResources.jclass); Unit1DecalGameResources.jinit_0(this); this }

Unit1DecalGameResources.jm_getInstance_0 <- function() {
        if (JR.same(Unit1DecalGameResources.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            Unit1DecalGameResources.jsetstatic_instance(Unit1DecalGameResources.jnew_0())
        }
        return(Unit1DecalGameResources.jstatic_instance())
}

Unit1DecalGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(Unit1DecalGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
}
JR.defineMethod(Unit1DecalGameResources.jclass, "jm_append_2", Unit1DecalGameResources.jvm_append_2)

Unit1DecalGameResources.jvm_getString_0 <- function(this) {
        if (AndroidUtil.jm_isAndroid_0()) {
            return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getStringForFeature_1", JR.get(GraphicsFeatureFactory.jm_getInstance_0(), "SPRITE_QUARTER_ROTATION_GRAPHICS")))
        } else {
            return(JR.sendSuper(Unit1DecalGameResources.jclass, this, "jm_getString_0"))
        }
}
JR.defineMethod(Unit1DecalGameResources.jclass, "jm_getString_0", Unit1DecalGameResources.jvm_getString_0)



