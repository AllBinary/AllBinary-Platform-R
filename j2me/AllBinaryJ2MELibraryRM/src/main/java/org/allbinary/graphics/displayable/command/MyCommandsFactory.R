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
# package org.allbinary.graphics.displayable.command

MyCommandsFactory.jclass <- JR.newClass("MyCommandsFactory", function() JObject.jclass, function() list(),
    list(NO_COMMAND = NULL, GAUGE_CHANGE = NULL, SET_DISPLAYABLE = NULL, PAUSE_COMMAND = NULL, RESUME_COMMAND = NULL), FALSE)
MyCommandsFactory.jcell_instance <- NULL
MyCommandsFactory.jclinitDone <- FALSE
MyCommandsFactory.jclinit <- function() {
    if (!MyCommandsFactory.jclinitDone) {
        MyCommandsFactory.jclinitDone <<- TRUE
        MyCommandsFactory.jcell_instance <<- MyCommandsFactory.jnew_0()
    }
    invisible(NULL)
}
MyCommandsFactory.jstatic_instance <- function() { MyCommandsFactory.jclinit(); MyCommandsFactory.jcell_instance }
MyCommandsFactory.jsetstatic_instance <- function(jvalue) { MyCommandsFactory.jclinit(); MyCommandsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MyCommandsFactory.jfields <- function(this) {
    this$NO_COMMAND <- Command.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.i32(-1), JR.i32(-1))
    this$GAUGE_CHANGE <- Command.jnew_4("GAUGE_CHANGE", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_ITEM(), 1)
    this$SET_DISPLAYABLE <- Command.jnew_4("Display", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
    this$PAUSE_COMMAND <- Command.jnew_4("Pause", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 0)
    this$RESUME_COMMAND <- Command.jnew_4("Resume", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 0)
    invisible(NULL)
}

MyCommandsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyCommandsFactory.jfields(this)
    invisible(this)
}
MyCommandsFactory.jnew_0 <- function() { this <- JR.newObject(MyCommandsFactory.jclass); MyCommandsFactory.jinit_0(this); this }

MyCommandsFactory.jm_getInstance_0 <- function() {
        return(MyCommandsFactory.jstatic_instance())
}



