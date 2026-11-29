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
# package org.allbinary.logic.communication.log.config.type

LogConfigTypeFactory.jclass <- JR.newClass("LogConfigTypeFactory", function() JObject.jclass, function() list(),
    list(NO_DESCRIPTION = NULL, INIT_SERVER = NULL, LOBBY_SERVER = NULL, GAME_SERVER = NULL, GAME_SIMULATOR = NULL, CUSTOM_TYPES = NULL), FALSE)
LogConfigTypeFactory.jcell_instance <- NULL
LogConfigTypeFactory.jclinitDone <- FALSE
LogConfigTypeFactory.jclinit <- function() {
    if (!LogConfigTypeFactory.jclinitDone) {
        LogConfigTypeFactory.jclinitDone <<- TRUE
        LogConfigTypeFactory.jcell_instance <<- LogConfigTypeFactory.jnew_0()
    }
    invisible(NULL)
}
LogConfigTypeFactory.jstatic_instance <- function() { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance }
LogConfigTypeFactory.jsetstatic_instance <- function(jvalue) { LogConfigTypeFactory.jclinit(); LogConfigTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LogConfigTypeFactory.jfields <- function(this) {
    this$NO_DESCRIPTION <- "No Description"
    this$INIT_SERVER <- LogConfigType.jnew_2("Init Server", this$NO_DESCRIPTION)
    this$LOBBY_SERVER <- LogConfigType.jnew_2("Lobby Server", this$NO_DESCRIPTION)
    this$GAME_SERVER <- LogConfigType.jnew_2("Game Server", this$NO_DESCRIPTION)
    this$GAME_SIMULATOR <- LogConfigType.jnew_2("Game Simulator", this$NO_DESCRIPTION)
    this$CUSTOM_TYPES <- LogConfigType.jnew_2("Custom Types", this$NO_DESCRIPTION)
    invisible(NULL)
}

LogConfigTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogConfigTypeFactory.jfields(this)
        JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_add_1", this$INIT_SERVER)
    invisible(this)
}
LogConfigTypeFactory.jnew_0 <- function() { this <- JR.newObject(LogConfigTypeFactory.jclass); LogConfigTypeFactory.jinit_0(this); this }

LogConfigTypeFactory.jm_getInstance_0 <- function() {
        return(LogConfigTypeFactory.jstatic_instance())
}



