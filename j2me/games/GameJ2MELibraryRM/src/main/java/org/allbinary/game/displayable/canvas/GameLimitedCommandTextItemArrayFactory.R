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
# package org.allbinary.game.displayable.canvas

GameLimitedCommandTextItemArrayFactory.jclass <- JR.newClass("GameLimitedCommandTextItemArrayFactory", function() JObject.jclass, function() list(),
    list(commandTextItemArrayFactory = NULL), FALSE)
GameLimitedCommandTextItemArrayFactory.jcell_instance <- NULL
GameLimitedCommandTextItemArrayFactory.jclinitDone <- FALSE
GameLimitedCommandTextItemArrayFactory.jclinit <- function() {
    if (!GameLimitedCommandTextItemArrayFactory.jclinitDone) {
        GameLimitedCommandTextItemArrayFactory.jclinitDone <<- TRUE
        GameLimitedCommandTextItemArrayFactory.jcell_instance <<- GameLimitedCommandTextItemArrayFactory.jnew_0()
    }
    invisible(NULL)
}
GameLimitedCommandTextItemArrayFactory.jstatic_instance <- function() { GameLimitedCommandTextItemArrayFactory.jclinit(); GameLimitedCommandTextItemArrayFactory.jcell_instance }
GameLimitedCommandTextItemArrayFactory.jsetstatic_instance <- function(jvalue) { GameLimitedCommandTextItemArrayFactory.jclinit(); GameLimitedCommandTextItemArrayFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameLimitedCommandTextItemArrayFactory.jfields <- function(this) {
    this$commandTextItemArrayFactory <- CommandTextItemArrayFactory.jnew_1(LimitCommandsVisitor.jnew_0())
    invisible(NULL)
}
GameLimitedCommandTextItemArrayFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameLimitedCommandTextItemArrayFactory.jfields(this)
    invisible(this)
}
GameLimitedCommandTextItemArrayFactory.jnew_0 <- function() { this <- JR.newObject(GameLimitedCommandTextItemArrayFactory.jclass); GameLimitedCommandTextItemArrayFactory.jinit_0(this); this }

GameLimitedCommandTextItemArrayFactory.jm_getInstance_0 <- function() {
        return(GameLimitedCommandTextItemArrayFactory.jstatic_instance())
}

GameLimitedCommandTextItemArrayFactory.jvm_getCommandTextItemArrayFactory_0 <- function(this) {
        return(this$commandTextItemArrayFactory)
}
JR.defineMethod(GameLimitedCommandTextItemArrayFactory.jclass, "jm_getCommandTextItemArrayFactory_0", GameLimitedCommandTextItemArrayFactory.jvm_getCommandTextItemArrayFactory_0)



