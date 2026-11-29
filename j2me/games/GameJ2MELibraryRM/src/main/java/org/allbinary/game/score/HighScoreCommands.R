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
# package org.allbinary.game.score

HighScoreCommands.jclass <- JR.newClass("HighScoreCommands", function() JObject.jclass, function() list(),
    list(DISPLAY = NULL, PERSONAL = NULL, WORLD = NULL), FALSE)
HighScoreCommands.jcell_instance <- NULL
HighScoreCommands.jclinitDone <- FALSE
HighScoreCommands.jclinit <- function() {
    if (!HighScoreCommands.jclinitDone) {
        HighScoreCommands.jclinitDone <<- TRUE
        HighScoreCommands.jcell_instance <<- HighScoreCommands.jnew_0()
    }
    invisible(NULL)
}
HighScoreCommands.jstatic_instance <- function() { HighScoreCommands.jclinit(); HighScoreCommands.jcell_instance }
HighScoreCommands.jsetstatic_instance <- function(jvalue) { HighScoreCommands.jclinit(); HighScoreCommands.jcell_instance <<- jvalue; invisible(jvalue) }

HighScoreCommands.jfields <- function(this) {
    this$DISPLAY <- Command.jnew_4("Scores", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$PERSONAL <- Command.jnew_4("Personal", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$WORLD <- Command.jnew_4("World", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    invisible(NULL)
}
HighScoreCommands.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoreCommands.jfields(this)
    invisible(this)
}
HighScoreCommands.jnew_0 <- function() { this <- JR.newObject(HighScoreCommands.jclass); HighScoreCommands.jinit_0(this); this }

HighScoreCommands.jm_getInstance_0 <- function() {
        return(HighScoreCommands.jstatic_instance())
}



