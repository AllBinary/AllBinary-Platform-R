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

HighScoreCommandsBaseFactory.jclass <- JR.newClass("HighScoreCommandsBaseFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, HIGH_SCORE_COMMANDS = NULL), FALSE)
HighScoreCommandsBaseFactory.jclinitDone <- FALSE
HighScoreCommandsBaseFactory.jclinit <- function() {
    if (!HighScoreCommandsBaseFactory.jclinitDone) {
        HighScoreCommandsBaseFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoreCommandsBaseFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

HighScoreCommandsBaseFactory.jinit_1 <- function(this, HIGH_SCORE_COMMANDS) {
    JObject.jinit_0(this)
    HighScoreCommandsBaseFactory.jfields(this)
        this$HIGH_SCORE_COMMANDS <- HIGH_SCORE_COMMANDS
    invisible(this)
}
HighScoreCommandsBaseFactory.jnew_1 <- function(jp1) { this <- JR.newObject(HighScoreCommandsBaseFactory.jclass); HighScoreCommandsBaseFactory.jinit_1(this, jp1); this }

HighScoreCommandsBaseFactory.jvm_isHighScoreCommand_1 <- function(this, command) {
        {
            index <- JR.i32(JR.alength(this$HIGH_SCORE_COMMANDS) - 1)
            while (index >= 0) {
            if (JR.same(command, JR.aget(this$HIGH_SCORE_COMMANDS, index))) {
                return(TRUE)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(HighScoreCommandsBaseFactory.jclass, "jm_isHighScoreCommand_1", HighScoreCommandsBaseFactory.jvm_isHighScoreCommand_1)

HighScoreCommandsBaseFactory.jvm_getIndex_1 <- function(this, command) {
        {
            index <- JR.i32(JR.alength(this$HIGH_SCORE_COMMANDS) - 1)
            while (index >= 0) {
            if (JR.same(command, JR.aget(this$HIGH_SCORE_COMMANDS, index))) {
                return(index)
            }
                index <- JR.i32(index - 1)
            }
        }
        JR.throw(Exception.jnew_1("No Such Command"))
}
JR.defineMethod(HighScoreCommandsBaseFactory.jclass, "jm_getIndex_1", HighScoreCommandsBaseFactory.jvm_getIndex_1)



