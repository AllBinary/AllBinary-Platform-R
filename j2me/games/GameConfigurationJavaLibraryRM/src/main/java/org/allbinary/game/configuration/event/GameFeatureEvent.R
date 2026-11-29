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

GameFeatureEvent.jclass <- JR.newClass("GameFeatureEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(whatChanged = NULL), FALSE)
GameFeatureEvent.jclinitDone <- FALSE
GameFeatureEvent.jclinit <- function() {
    if (!GameFeatureEvent.jclinitDone) {
        GameFeatureEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFeatureEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameFeatureEvent.jinit_2 <- function(this, anyType, whatChanged) {
        AllBinaryEventObject.jinit_1(this, anyType)
        GameFeatureEvent.jfields(this)
        this$whatChanged <- whatChanged
    invisible(this)
}
GameFeatureEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameFeatureEvent.jclass); GameFeatureEvent.jinit_2(this, jp1, jp2); this }

GameFeatureEvent.jvm_getWhatChanged_0 <- function(this) {
        return(this$whatChanged)
}
JR.defineMethod(GameFeatureEvent.jclass, "jm_getWhatChanged_0", GameFeatureEvent.jvm_getWhatChanged_0)

GameFeatureEvent.jvm_getGameOption_0 <- function(this) {
        return(JR.send(this, "jm_getSource_0"))
}
JR.defineMethod(GameFeatureEvent.jclass, "jm_getGameOption_0", GameFeatureEvent.jvm_getGameOption_0)



