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

HighScoreCommandsFactory.jclass <- JR.newClass("HighScoreCommandsFactory", function() HighScoreCommandsBaseFactory.jclass, function() list(),
    list(), FALSE)
HighScoreCommandsFactory.jcell_instance <- NULL
HighScoreCommandsFactory.jclinitDone <- FALSE
HighScoreCommandsFactory.jclinit <- function() {
    if (!HighScoreCommandsFactory.jclinitDone) {
        HighScoreCommandsFactory.jclinitDone <<- TRUE
        HighScoreCommandsFactory.jcell_instance <<- HighScoreCommandsFactory.jnew_0()
    }
    invisible(NULL)
}
HighScoreCommandsFactory.jstatic_instance <- function() { HighScoreCommandsFactory.jclinit(); HighScoreCommandsFactory.jcell_instance }
HighScoreCommandsFactory.jsetstatic_instance <- function(jvalue) { HighScoreCommandsFactory.jclinit(); HighScoreCommandsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

HighScoreCommandsFactory.jfields <- function(this) {
    invisible(NULL)
}

HighScoreCommandsFactory.jinit_0 <- function(this) {
        HighScoreCommandsBaseFactory.jinit_1(this, JR.arrayOf(list(), JR.get(HighScoreCommands.jm_getInstance_0(), "PERSONAL"), JR.get(HighScoreCommands.jm_getInstance_0(), "WORLD")))
        HighScoreCommandsFactory.jfields(this)
    invisible(this)
}
HighScoreCommandsFactory.jnew_0 <- function() { this <- JR.newObject(HighScoreCommandsFactory.jclass); HighScoreCommandsFactory.jinit_0(this); this }

HighScoreCommandsFactory.jm_getInstance_0 <- function() {
        return(HighScoreCommandsFactory.jstatic_instance())
}



