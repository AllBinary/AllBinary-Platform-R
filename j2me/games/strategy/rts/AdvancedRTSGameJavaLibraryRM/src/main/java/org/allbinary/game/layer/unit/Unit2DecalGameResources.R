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

Unit2DecalGameResources.jclass <- JR.newClass("Unit2DecalGameResources", function() BasicGameResources.jclass, function() list(),
    list(), FALSE)
Unit2DecalGameResources.jcell_instance <- NULL
Unit2DecalGameResources.jclinitDone <- FALSE
Unit2DecalGameResources.jclinit <- function() {
    if (!Unit2DecalGameResources.jclinitDone) {
        Unit2DecalGameResources.jclinitDone <<- TRUE
        Unit2DecalGameResources.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
Unit2DecalGameResources.jstatic_instance <- function() { Unit2DecalGameResources.jclinit(); Unit2DecalGameResources.jcell_instance }
Unit2DecalGameResources.jsetstatic_instance <- function(jvalue) { Unit2DecalGameResources.jclinit(); Unit2DecalGameResources.jcell_instance <<- jvalue; invisible(jvalue) }

Unit2DecalGameResources.jfields <- function(this) {
    invisible(NULL)
}

Unit2DecalGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    Unit2DecalGameResources.jfields(this)
        ROOT <- "/unit_decal"
        SMALL <- "_30_by_30.png"
        MEDIUM <- SMALL
        SIZE_FOUR <- SMALL
        SIZE_FIVE <- SMALL
        SIZE_SIX <- SMALL
        SIZE <- JR.arrayOf(list(), SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        JR.sendSuper(Unit2DecalGameResources.jclass, this, "jm_init_2", ROOT, SIZE)
    invisible(this)
}
Unit2DecalGameResources.jnew_0 <- function() { this <- JR.newObject(Unit2DecalGameResources.jclass); Unit2DecalGameResources.jinit_0(this); this }

Unit2DecalGameResources.jm_getInstance_0 <- function() {
        if (JR.same(Unit2DecalGameResources.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            Unit2DecalGameResources.jsetstatic_instance(Unit2DecalGameResources.jnew_0())
        }
        return(Unit2DecalGameResources.jstatic_instance())
}

Unit2DecalGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(Unit2DecalGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
}
JR.defineMethod(Unit2DecalGameResources.jclass, "jm_append_2", Unit2DecalGameResources.jvm_append_2)

Unit2DecalGameResources.jvm_getString_0 <- function(this) {
        if (AndroidUtil.jm_isAndroid_0()) {
            return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getStringForFeature_1", JR.get(GraphicsFeatureFactory.jm_getInstance_0(), "SPRITE_QUARTER_ROTATION_GRAPHICS")))
        } else {
            return(JR.sendSuper(Unit2DecalGameResources.jclass, this, "jm_getString_0"))
        }
}
JR.defineMethod(Unit2DecalGameResources.jclass, "jm_getString_0", Unit2DecalGameResources.jvm_getString_0)



