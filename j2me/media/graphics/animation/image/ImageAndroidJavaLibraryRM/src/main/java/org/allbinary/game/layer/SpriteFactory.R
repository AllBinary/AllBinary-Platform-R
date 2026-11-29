# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

SpriteFactory.jclass <- JR.newClass("SpriteFactory", function() JObject.jclass, function() list(SpriteFactoryInterface.jclass),
    list(logUtil = NULL), FALSE)
SpriteFactory.jcell_instance <- NULL
SpriteFactory.jclinitDone <- FALSE
SpriteFactory.jclinit <- function() {
    if (!SpriteFactory.jclinitDone) {
        SpriteFactory.jclinitDone <<- TRUE
        SpriteFactory.jcell_instance <<- SpriteFactory.jnew_0()
    }
    invisible(NULL)
}
SpriteFactory.jstatic_instance <- function() { SpriteFactory.jclinit(); SpriteFactory.jcell_instance }
SpriteFactory.jsetstatic_instance <- function(jvalue) { SpriteFactory.jclinit(); SpriteFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SpriteFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
SpriteFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpriteFactory.jfields(this)
    invisible(this)
}
SpriteFactory.jnew_0 <- function() { this <- JR.newObject(SpriteFactory.jclass); SpriteFactory.jinit_0(this); this }

SpriteFactory.jm_getInstance_0 <- function() {
        return(SpriteFactory.jstatic_instance())
}

SpriteFactory.jvm_createSprite_3 <- function(this, image, frameWidth, frameHeight) {
        return(Sprite.jnew_5(image, frameWidth, frameHeight, JR.idiv(JR.send(image, "jm_getWidth_0"), frameWidth), JR.idiv(JR.send(image, "jm_getHeight_0"), frameHeight)))
}
JR.defineMethod(SpriteFactory.jclass, "jm_createSprite_3", SpriteFactory.jvm_createSprite_3)



