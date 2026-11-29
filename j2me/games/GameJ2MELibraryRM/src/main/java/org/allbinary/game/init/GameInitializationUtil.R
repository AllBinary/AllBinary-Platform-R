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

GameInitializationUtil.jclass <- JR.newClass("GameInitializationUtil", function() JObject.jclass, function() list(),
    list(EVENT = NULL), FALSE)
GameInitializationUtil.jcell_instance <- NULL
GameInitializationUtil.jclinitDone <- FALSE
GameInitializationUtil.jclinit <- function() {
    if (!GameInitializationUtil.jclinitDone) {
        GameInitializationUtil.jclinitDone <<- TRUE
        GameInitializationUtil.jcell_instance <<- GameInitializationUtil.jnew_0()
    }
    invisible(NULL)
}
GameInitializationUtil.jstatic_instance <- function() { GameInitializationUtil.jclinit(); GameInitializationUtil.jcell_instance }
GameInitializationUtil.jsetstatic_instance <- function(jvalue) { GameInitializationUtil.jclinit(); GameInitializationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameInitializationUtil.jfields <- function(this) {
    this$EVENT <- GameInitializedEvent.jnew_1(this)
    invisible(NULL)
}
GameInitializationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInitializationUtil.jfields(this)
    invisible(this)
}
GameInitializationUtil.jnew_0 <- function() { this <- JR.newObject(GameInitializationUtil.jclass); GameInitializationUtil.jinit_0(this); this }

GameInitializationUtil.jvm_initDemo_3 <- function(this, abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) {
        mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(mainFeatureFactory, "STATIC"))) {
            gameInitializationInterface <- JR.send(gameInitializationInterfaceFactoryInterface, "jm_getInstance_0")
            features <- Features.jm_getInstance_0()
            if (JR.send(features, "jm_isFeature_1", JR.get(mainFeatureFactory, "LOAD_ALL"))) {
                JR.send(this, "jm_initGame_3", abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface)
            } else if (JR.send(features, "jm_isFeature_1", JR.get(mainFeatureFactory, "LOAD_ONDEMAND"))) {
                resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
                JR.send(gameInitializationInterface, "jm_init_3", abeClientInformation, JR.send(canvas, "jm_getCustomCommandListener_0"), JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_EARLY"), "jm_getLevel_0"))
                JR.send(this$EVENT, "jm_setResourceLoadingLevel_1", JR.get(resourceLoadingLevelFactory, "LOAD_EARLY"))
            } else {
                JR.throw(Exception.jnew_1("No Loading Feature Available"))
            }
            JR.send(GameInitializedEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$EVENT)
        }
}
JR.defineMethod(GameInitializationUtil.jclass, "jm_initDemo_3", GameInitializationUtil.jvm_initDemo_3)

GameInitializationUtil.jvm_initGame_3 <- function(this, abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface) {
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "STATIC"))) {
            gameInitializationInterface <- JR.send(gameInitializationInterfaceFactoryInterface, "jm_getInstance_0")
            resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
            JR.send(gameInitializationInterface, "jm_init_3", abeClientInformation, JR.send(canvas, "jm_getCustomCommandListener_0"), JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0"))
            JR.send(this$EVENT, "jm_setResourceLoadingLevel_1", JR.get(resourceLoadingLevelFactory, "LOAD_ALL"))
            JR.send(GameInitializedEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$EVENT)
            JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_remove_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "STATIC"))
        }
}
JR.defineMethod(GameInitializationUtil.jclass, "jm_initGame_3", GameInitializationUtil.jvm_initGame_3)

GameInitializationUtil.jm_getInstance_0 <- function() {
        return(GameInitializationUtil.jstatic_instance())
}



