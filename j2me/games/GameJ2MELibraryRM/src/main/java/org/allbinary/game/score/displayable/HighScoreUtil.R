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
# package org.allbinary.game.score.displayable

HighScoreUtil.jclass <- JR.newClass("HighScoreUtil", function() JObject.jclass, function() list(HighScoresResultsListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, highScoresFactoryInterface = NULL, highScoresArray = NULL, highScore = NULL, abeClientInformation = NULL, gameInfo = NULL, highScoresHelper = NULL, firstTime = FALSE), FALSE)
HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND <- NULL
HighScoreUtil.jclinitDone <- FALSE
HighScoreUtil.jclinit <- function() {
    if (!HighScoreUtil.jclinitDone) {
        HighScoreUtil.jclinitDone <<- TRUE
        HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND <<- Command.jnew_4("Submit", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    }
    invisible(NULL)
}
HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND <- function() { HighScoreUtil.jclinit(); HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND }
HighScoreUtil.jsetstatic_SUBMIT_TEXTBOX_COMMAND <- function(jvalue) { HighScoreUtil.jclinit(); HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND <<- jvalue; invisible(jvalue) }

HighScoreUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$firstTime <- TRUE
    invisible(NULL)
}

HighScoreUtil.jinit_7 <- function(this, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore) {
    JObject.jinit_0(this)
    HighScoreUtil.jfields(this)
        this$highScoresFactoryInterface <- highScoresFactoryInterface
        this$highScoresHelper <- highScoresHelper
        this$highScoresArray <- JR.send(this$highScoresHelper, "jm_getHighScoresArray_0")
        this$highScore <- highScore
        this$abeClientInformation <- abeClientInformation
        this$gameInfo <- gameInfo
    invisible(this)
}
HighScoreUtil.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(HighScoreUtil.jclass); HighScoreUtil.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

HighScoreUtil.jvm_setHighScoresArray_1 <- function(this, highScoresArray) {
        this$highScoresArray <- highScoresArray
        this$firstTime <- FALSE
        JR.send(this, "jm_saveHighScore_0")
}
JR.defineMethod(HighScoreUtil.jclass, "jm_setHighScoresArray_1", HighScoreUtil.jvm_setHighScoresArray_1)

HighScoreUtil.jvm_update_1 <- function(this, name) {
        JR.send(HighScoreNamePersistanceSingleton.jm_getInstance_0(), "jm_save_3", this$abeClientInformation, this$gameInfo, name)
        JR.send(this$highScore, "jm_setName_1", name)
}
JR.defineMethod(HighScoreUtil.jclass, "jm_update_1", HighScoreUtil.jvm_update_1)

HighScoreUtil.jvm_saveHighScore_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$highScore))), this, "saveHighScore")
        size <- JR.alength(this$highScoresArray)
        if (this$firstTime && size == 0) {
            JR.send(this$logUtil, "jm_putF_3", "Games canvas did not give us any HighScores", this, "saveHighScore")
            JR.send(this$highScoresFactoryInterface, "jm_fetchHighScores_2", this$gameInfo, this)
            return(invisible(NULL))
        }
        highScores <- NULL
        highScoresAsString <- NULL
        {
            index <- 0
            while (index < size) {
            highScores <- JR.aget(this$highScoresArray, index)
            JR.send(highScores, "jm_addHighScore_1", this$highScore)
            highScoresAsString <- JR.toString(highScores)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Added/Adding Score: "), "jm_append_1", highScoresAsString)), this, "saveHighScore")
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$highScoresHelper, "jm_setHighScoresArray_1", this$highScoresArray)
}
JR.defineMethod(HighScoreUtil.jclass, "jm_saveHighScore_0", HighScoreUtil.jvm_saveHighScore_0)

HighScoreUtil.jvm_submit_1 <- function(this, myCanvas) {
        commandListener <- JR.send(myCanvas, "jm_getCustomCommandListener_0")
        JR.send(commandListener, "jm_commandAction_2", HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND(), myCanvas)
}
JR.defineMethod(HighScoreUtil.jclass, "jm_submit_1", HighScoreUtil.jvm_submit_1)



