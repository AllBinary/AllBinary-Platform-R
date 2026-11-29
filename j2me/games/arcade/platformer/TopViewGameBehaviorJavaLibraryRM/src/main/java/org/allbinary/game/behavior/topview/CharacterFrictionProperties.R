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
# package org.allbinary.game.behavior.topview

CharacterFrictionProperties.jclass <- JR.newClass("CharacterFrictionProperties", function() FrictionProperties.jclass, function() list(),
    list(WATER_FRICTION_NOMINATOR = 0, AIR_FRICTION_NOMINATOR = 0, COLLISION_FRICTION_NOMINATOR = 0), FALSE)
CharacterFrictionProperties.jclinitDone <- FALSE
CharacterFrictionProperties.jclinit <- function() {
    if (!CharacterFrictionProperties.jclinitDone) {
        CharacterFrictionProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CharacterFrictionProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CharacterFrictionProperties.jinit_3 <- function(this, airFriction, waterFriction, collisionFriction) {
    FrictionProperties.jinit_0(this)
    CharacterFrictionProperties.jfields(this)
        this$AIR_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - airFriction)
        this$COLLISION_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - collisionFriction)
        this$WATER_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - waterFriction)
    invisible(this)
}
CharacterFrictionProperties.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CharacterFrictionProperties.jclass); CharacterFrictionProperties.jinit_3(this, jp1, jp2, jp3); this }

CharacterFrictionProperties.jvm_getWATER_FRICTION_NOMINATOR_0 <- function(this) {
        return(this$WATER_FRICTION_NOMINATOR)
}
JR.defineMethod(CharacterFrictionProperties.jclass, "jm_getWATER_FRICTION_NOMINATOR_0", CharacterFrictionProperties.jvm_getWATER_FRICTION_NOMINATOR_0)

CharacterFrictionProperties.jvm_getAIR_FRICTION_NOMINATOR_0 <- function(this) {
        return(this$AIR_FRICTION_NOMINATOR)
}
JR.defineMethod(CharacterFrictionProperties.jclass, "jm_getAIR_FRICTION_NOMINATOR_0", CharacterFrictionProperties.jvm_getAIR_FRICTION_NOMINATOR_0)

CharacterFrictionProperties.jvm_getCOLLISION_FRICTION_NOMINATOR_0 <- function(this) {
        return(this$COLLISION_FRICTION_NOMINATOR)
}
JR.defineMethod(CharacterFrictionProperties.jclass, "jm_getCOLLISION_FRICTION_NOMINATOR_0", CharacterFrictionProperties.jvm_getCOLLISION_FRICTION_NOMINATOR_0)



