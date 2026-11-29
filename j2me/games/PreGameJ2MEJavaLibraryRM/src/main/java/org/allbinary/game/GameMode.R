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

GameMode.jclass <- JR.newClass("GameMode", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
GameMode.jcell_NONE <- NULL
GameMode.jcell_SERVER <- NULL
GameMode.jcell_CLIENT <- NULL
GameMode.jclinitDone <- FALSE
GameMode.jclinit <- function() {
    if (!GameMode.jclinitDone) {
        GameMode.jclinitDone <<- TRUE
        GameMode.jcell_NONE <<- GameMode.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
        GameMode.jcell_SERVER <<- GameMode.jnew_1("Server")
        GameMode.jcell_CLIENT <<- GameMode.jnew_1("Client")
    }
    invisible(NULL)
}
GameMode.jstatic_NONE <- function() { GameMode.jclinit(); GameMode.jcell_NONE }
GameMode.jsetstatic_NONE <- function(jvalue) { GameMode.jclinit(); GameMode.jcell_NONE <<- jvalue; invisible(jvalue) }
GameMode.jstatic_SERVER <- function() { GameMode.jclinit(); GameMode.jcell_SERVER }
GameMode.jsetstatic_SERVER <- function(jvalue) { GameMode.jclinit(); GameMode.jcell_SERVER <<- jvalue; invisible(jvalue) }
GameMode.jstatic_CLIENT <- function() { GameMode.jclinit(); GameMode.jcell_CLIENT }
GameMode.jsetstatic_CLIENT <- function(jvalue) { GameMode.jclinit(); GameMode.jcell_CLIENT <<- jvalue; invisible(jvalue) }

GameMode.jfields <- function(this) {
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

GameMode.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    GameMode.jfields(this)
        JR.send(this, "jm_setName_1", name)
    invisible(this)
}
GameMode.jnew_1 <- function(jp1) { this <- JR.newObject(GameMode.jclass); GameMode.jinit_1(this, jp1); this }

GameMode.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GameMode.jclass, "jm_setName_1", GameMode.jvm_setName_1)

GameMode.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameMode.jclass, "jm_getName_0", GameMode.jvm_getName_0)

GameMode.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(GameMode.jclass, "jm_toString_0", GameMode.jvm_toString_0)



