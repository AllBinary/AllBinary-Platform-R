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
# package org.allbinary.game.init

CommonGameInitialization.jclass <- JR.newClass("CommonGameInitialization", function() BaseGameInitialization.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
CommonGameInitialization.jclinitDone <- FALSE
CommonGameInitialization.jclinit <- function() {
    if (!CommonGameInitialization.jclinitDone) {
        CommonGameInitialization.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommonGameInitialization.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

CommonGameInitialization.jinit_2 <- function(this, resourceInitializationArray, portion) {
        BaseGameInitialization.jinit_2(this, resourceInitializationArray, portion)
        CommonGameInitialization.jfields(this)
    invisible(this)
}
CommonGameInitialization.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CommonGameInitialization.jclass); CommonGameInitialization.jinit_2(this, jp1, jp2); this }

CommonGameInitialization.jvm_init_3 <- function(this, abeClientInformation, commandListener, level) {
        JR.sendSuper(CommonGameInitialization.jclass, this, "jm_init_3", abeClientInformation, commandListener, level)
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (!JR.send(this, "jm_isGameInitialized_0") && level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0")) {
            JR.send(this, "jm_setGameInitialized_1", TRUE)
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_init_0")
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Integers")
            JR.send(PointFactory.jm_getInstance_0(), "jm_init_0")
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Points")
            AngleFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Angles")
            JR.send(this, "jm_initGame_0")
            JR.send(JR.aget(this$resourceInitializationArray, this$GAME_RESOURCES), "jm_init_0")
        }
        JR.sendSuper(CommonGameInitialization.jclass, this, "jm_resourceInitialization_1", level)
}
JR.defineMethod(CommonGameInitialization.jclass, "jm_init_3", CommonGameInitialization.jvm_init_3)

CommonGameInitialization.jvm_initGame_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(CommonGameInitialization.jclass, "jm_initGame_0", CommonGameInitialization.jvm_initGame_0)



