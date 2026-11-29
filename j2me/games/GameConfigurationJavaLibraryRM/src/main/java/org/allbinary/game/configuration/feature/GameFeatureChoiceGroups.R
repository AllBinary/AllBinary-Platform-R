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
# package org.allbinary.game.configuration.feature

GameFeatureChoiceGroups.jclass <- JR.newClass("GameFeatureChoiceGroups", function() JObject.jclass, function() list(),
    list(hashtable = NULL), FALSE)
GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <- NULL
GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <- NULL
GameFeatureChoiceGroups.jclinitDone <- FALSE
GameFeatureChoiceGroups.jclinit <- function() {
    if (!GameFeatureChoiceGroups.jclinitDone) {
        GameFeatureChoiceGroups.jclinitDone <<- TRUE
        GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <<- GameFeatureChoiceGroups.jnew_0()
        GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <<- GameFeatureChoiceGroups.jnew_0()
    }
    invisible(NULL)
}
GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive <- function() { GameFeatureChoiceGroups.jclinit(); GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive }
GameFeatureChoiceGroups.jsetstatic_gameFeatureChoiceGroupsExclusive <- function(jvalue) { GameFeatureChoiceGroups.jclinit(); GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <<- jvalue; invisible(jvalue) }
GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple <- function() { GameFeatureChoiceGroups.jclinit(); GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple }
GameFeatureChoiceGroups.jsetstatic_gameFeatureChoiceGroupsMultiple <- function(jvalue) { GameFeatureChoiceGroups.jclinit(); GameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <<- jvalue; invisible(jvalue) }

GameFeatureChoiceGroups.jfields <- function(this) {
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}

GameFeatureChoiceGroups.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameFeatureChoiceGroups.jfields(this)
    invisible(this)
}
GameFeatureChoiceGroups.jnew_0 <- function() { this <- JR.newObject(GameFeatureChoiceGroups.jclass); GameFeatureChoiceGroups.jinit_0(this); this }

GameFeatureChoiceGroups.jm_getExclusiveInstance_0 <- function() {
        return(GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive())
}

GameFeatureChoiceGroups.jm_getMultipleInstance_0 <- function() {
        return(GameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple())
}

GameFeatureChoiceGroups.jvm_get_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(GameFeatureChoiceGroups.jclass, "jm_get_0", GameFeatureChoiceGroups.jvm_get_0)

GameFeatureChoiceGroups.jvm_add_2 <- function(this, name, list) {
        JR.send(this$hashtable, "jm_put_2", name, list)
}
JR.defineMethod(GameFeatureChoiceGroups.jclass, "jm_add_2", GameFeatureChoiceGroups.jvm_add_2)



