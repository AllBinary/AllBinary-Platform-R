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
# package org.allbinary.game.configuration.event

GameInitializedEvent.jclass <- JR.newClass("GameInitializedEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(resourceLoadingLevel = NULL, level = 0), FALSE)
GameInitializedEvent.jclinitDone <- FALSE
GameInitializedEvent.jclinit <- function() {
    if (!GameInitializedEvent.jclinitDone) {
        GameInitializedEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInitializedEvent.jfields <- function(this) {
    this$resourceLoadingLevel <- JR.get(ResourceLoadingLevelFactory.jm_getInstance_0(), "LEVEL")
    invisible(NULL)
    invisible(NULL)
}

GameInitializedEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        GameInitializedEvent.jfields(this)
    invisible(this)
}
GameInitializedEvent.jnew_1 <- function(jp1) { this <- JR.newObject(GameInitializedEvent.jclass); GameInitializedEvent.jinit_1(this, jp1); this }

GameInitializedEvent.jvm_setLevel_1 <- function(this, level) {
        this$level <- level
        this$resourceLoadingLevel <- JR.get(ResourceLoadingLevelFactory.jm_getInstance_0(), "LEVEL")
}
JR.defineMethod(GameInitializedEvent.jclass, "jm_setLevel_1", GameInitializedEvent.jvm_setLevel_1)

GameInitializedEvent.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(GameInitializedEvent.jclass, "jm_getLevel_0", GameInitializedEvent.jvm_getLevel_0)

GameInitializedEvent.jvm_setResourceLoadingLevel_1 <- function(this, resourceLoadingLevel) {
        this$resourceLoadingLevel <- resourceLoadingLevel
        this$level <- JR.send(this$resourceLoadingLevel, "jm_getLevel_0")
}
JR.defineMethod(GameInitializedEvent.jclass, "jm_setResourceLoadingLevel_1", GameInitializedEvent.jvm_setResourceLoadingLevel_1)

GameInitializedEvent.jvm_getResourceLoadingLevel_0 <- function(this) {
        return(this$resourceLoadingLevel)
}
JR.defineMethod(GameInitializedEvent.jclass, "jm_getResourceLoadingLevel_0", GameInitializedEvent.jvm_getResourceLoadingLevel_0)



