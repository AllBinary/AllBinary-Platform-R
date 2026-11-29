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

ChangedGameFeatureListener.jclass <- JR.newClass("ChangedGameFeatureListener", function() BaseChangedGameFeatureListener.jclass, function() list(),
    list(), FALSE)
ChangedGameFeatureListener.jcell_gameFeatureListener <- NULL
ChangedGameFeatureListener.jclinitDone <- FALSE
ChangedGameFeatureListener.jclinit <- function() {
    if (!ChangedGameFeatureListener.jclinitDone) {
        ChangedGameFeatureListener.jclinitDone <<- TRUE
        ChangedGameFeatureListener.jcell_gameFeatureListener <<- ChangedGameFeatureListener.jnew_0()
    }
    invisible(NULL)
}
ChangedGameFeatureListener.jstatic_gameFeatureListener <- function() { ChangedGameFeatureListener.jclinit(); ChangedGameFeatureListener.jcell_gameFeatureListener }
ChangedGameFeatureListener.jsetstatic_gameFeatureListener <- function(jvalue) { ChangedGameFeatureListener.jclinit(); ChangedGameFeatureListener.jcell_gameFeatureListener <<- jvalue; invisible(jvalue) }

ChangedGameFeatureListener.jfields <- function(this) {
    invisible(NULL)
}
ChangedGameFeatureListener.jinit_0 <- function(this) {
    BaseChangedGameFeatureListener.jinit_0(this)
    ChangedGameFeatureListener.jfields(this)
    invisible(this)
}
ChangedGameFeatureListener.jnew_0 <- function() { this <- JR.newObject(ChangedGameFeatureListener.jclass); ChangedGameFeatureListener.jinit_0(this); this }

ChangedGameFeatureListener.jm_getInstance_0 <- function() {
        return(ChangedGameFeatureListener.jstatic_gameFeatureListener())
}

ChangedGameFeatureListener.jvm_isChangedGameConfiguration_1 <- function(this, gameConfiguration) {
        return(JR.send(this$list, "jm_contains_1", gameConfiguration))
}
JR.defineMethod(ChangedGameFeatureListener.jclass, "jm_isChangedGameConfiguration_1", ChangedGameFeatureListener.jvm_isChangedGameConfiguration_1)



