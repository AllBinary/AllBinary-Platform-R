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
# package org.allbinary.game

GameType.jclass <- JR.newClass("GameType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
GameType.jclinitDone <- FALSE
GameType.jclinit <- function() {
    if (!GameType.jclinitDone) {
        GameType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    GameType.jfields(this)
        this$name <- name
    invisible(this)
}
GameType.jnew_1 <- function(jp1) { this <- JR.newObject(GameType.jclass); GameType.jinit_1(this, jp1); this }

GameType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameType.jclass, "jm_toString_0", GameType.jvm_toString_0)



