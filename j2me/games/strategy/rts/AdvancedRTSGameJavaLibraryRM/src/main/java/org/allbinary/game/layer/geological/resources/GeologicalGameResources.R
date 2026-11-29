# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

GeologicalGameResources.jclass <- JR.newClass("GeologicalGameResources", function() BasicGameResources.jclass, function() list(),
    list(), FALSE)
GeologicalGameResources.jcell_instance <- NULL
GeologicalGameResources.jclinitDone <- FALSE
GeologicalGameResources.jclinit <- function() {
    if (!GeologicalGameResources.jclinitDone) {
        GeologicalGameResources.jclinitDone <<- TRUE
        GeologicalGameResources.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GeologicalGameResources.jstatic_instance <- function() { GeologicalGameResources.jclinit(); GeologicalGameResources.jcell_instance }
GeologicalGameResources.jsetstatic_instance <- function(jvalue) { GeologicalGameResources.jclinit(); GeologicalGameResources.jcell_instance <<- jvalue; invisible(jvalue) }

GeologicalGameResources.jfields <- function(this) {
    invisible(NULL)
}

GeologicalGameResources.jinit_0 <- function(this) {
    BasicGameResources.jinit_0(this)
    GeologicalGameResources.jfields(this)
        ROOT <- "/resource"
        SMALL <- "_20_by_20.png"
        MEDIUM <- SMALL
        SIZE_FOUR <- SMALL
        SIZE_FIVE <- SMALL
        SIZE_SIX <- SMALL
        SIZE <- JR.arrayOf(list(), SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX)
        JR.sendSuper(GeologicalGameResources.jclass, this, "jm_init_2", ROOT, SIZE)
    invisible(this)
}
GeologicalGameResources.jnew_0 <- function() { this <- JR.newObject(GeologicalGameResources.jclass); GeologicalGameResources.jinit_0(this); this }

GeologicalGameResources.jm_getInstance_0 <- function() {
        if (JR.same(GeologicalGameResources.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GeologicalGameResources.jsetstatic_instance(GeologicalGameResources.jnew_0())
        }
        return(GeologicalGameResources.jstatic_instance())
}

GeologicalGameResources.jvm_append_2 <- function(this, ROOT, sizeString) {
        JR.sendSuper(GeologicalGameResources.jclass, this, "jm_append_2", ROOT, sizeString)
}
JR.defineMethod(GeologicalGameResources.jclass, "jm_append_2", GeologicalGameResources.jvm_append_2)

GeologicalGameResources.jvm_getString_0 <- function(this) {
        if (AndroidUtil.jm_isAndroid_0()) {
            return(JR.send(GameGraphicsResourceUtil.jm_getInstance_0(), "jm_getStringForFeature_1", JR.get(GraphicsFeatureFactory.jm_getInstance_0(), "SPRITE_QUARTER_ROTATION_GRAPHICS")))
        } else {
            return(JR.sendSuper(GeologicalGameResources.jclass, this, "jm_getString_0"))
        }
}
JR.defineMethod(GeologicalGameResources.jclass, "jm_getString_0", GeologicalGameResources.jvm_getString_0)



