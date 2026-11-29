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
# package org.allbinary.game.configuration

GameConfigurationSingleton.jclass <- JR.newClass("GameConfigurationSingleton", function() JObject.jclass, function() list(),
    list(list = NULL, hashtable = NULL), FALSE)
GameConfigurationSingleton.jcell_SINGLETON <- NULL
GameConfigurationSingleton.jclinitDone <- FALSE
GameConfigurationSingleton.jclinit <- function() {
    if (!GameConfigurationSingleton.jclinitDone) {
        GameConfigurationSingleton.jclinitDone <<- TRUE
        GameConfigurationSingleton.jcell_SINGLETON <<- GameConfigurationSingleton.jnew_0()
    }
    invisible(NULL)
}
GameConfigurationSingleton.jstatic_SINGLETON <- function() { GameConfigurationSingleton.jclinit(); GameConfigurationSingleton.jcell_SINGLETON }
GameConfigurationSingleton.jsetstatic_SINGLETON <- function(jvalue) { GameConfigurationSingleton.jclinit(); GameConfigurationSingleton.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GameConfigurationSingleton.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameConfigurationSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameConfigurationSingleton.jfields(this)
        this$list <- BasicArrayListD.jnew_0()
        this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(this)
}
GameConfigurationSingleton.jnew_0 <- function() { this <- JR.newObject(GameConfigurationSingleton.jclass); GameConfigurationSingleton.jinit_0(this); this }

GameConfigurationSingleton.jm_getInstance_0 <- function() {
        return(GameConfigurationSingleton.jstatic_SINGLETON())
}

GameConfigurationSingleton.jvm_getInstanceByName_1 <- function(this, name) {
        return(JR.send(this$hashtable, "jm_get_1", name))
}
JR.defineMethod(GameConfigurationSingleton.jclass, "jm_getInstanceByName_1", GameConfigurationSingleton.jvm_getInstanceByName_1)

GameConfigurationSingleton.jvm_getOptionsBasicArrayList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(GameConfigurationSingleton.jclass, "jm_getOptionsBasicArrayList_0", GameConfigurationSingleton.jvm_getOptionsBasicArrayList_0)

GameConfigurationSingleton.jvm_add_1 <- function(this, gameConfiguration) {
        JR.send(this$list, "jm_add_1", gameConfiguration)
}
JR.defineMethod(GameConfigurationSingleton.jclass, "jm_add_1", GameConfigurationSingleton.jvm_add_1)

GameConfigurationSingleton.jvm_getHashtable_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(GameConfigurationSingleton.jclass, "jm_getHashtable_0", GameConfigurationSingleton.jvm_getHashtable_0)



