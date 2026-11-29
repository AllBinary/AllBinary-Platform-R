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
# package org.allbinary.game.score.remote

RemoteHighScoresSubmissionProcessor.jclass <- JR.newClass("RemoteHighScoresSubmissionProcessor", function() JObject.jclass, function() list(RemoteHighScoresSubmissionProcessorInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, noCrypt = NULL), FALSE)
RemoteHighScoresSubmissionProcessor.jclinitDone <- FALSE
RemoteHighScoresSubmissionProcessor.jclinit <- function() {
    if (!RemoteHighScoresSubmissionProcessor.jclinitDone) {
        RemoteHighScoresSubmissionProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RemoteHighScoresSubmissionProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$noCrypt <- NoCrypt.jnew_0()
    invisible(NULL)
}

RemoteHighScoresSubmissionProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteHighScoresSubmissionProcessor.jfields(this)
    invisible(this)
}
RemoteHighScoresSubmissionProcessor.jnew_0 <- function() { this <- JR.newObject(RemoteHighScoresSubmissionProcessor.jclass); RemoteHighScoresSubmissionProcessor.jinit_0(this); this }

RemoteHighScoresSubmissionProcessor.jvm_process_3 <- function(this, remoteHighScores, abeClientInformation, highScore) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Begin Remote HighScores Submission", this, JR.get(this$commonStrings, "PROCESS"))
            gameInfoData <- GameInfoData.jm_getInstance_0()
            hashtable <- JR.send(abeClientInformation, "jm_toHashtable_0")
            JR.send(HashtableUtil.jm_getInstance_0(), "jm_putAll_2", JR.send(JR.send(highScore, "jm_getGameInfo_0"), "jm_toHashtable_0"), hashtable)
            JR.send(hashtable, "jm_put_2", JR.get(RemoteHighScoresData.jm_getInstance_0(), "CUSTOMER_USER_NAME"), "None")
            JR.send(hashtable, "jm_put_2", JR.get(RemoteHighScoresData.jm_getInstance_0(), "DISPLAY_NAME"), JR.send(highScore, "jm_getName_0"))
            JR.send(hashtable, "jm_put_2", JR.get(gameInfoData, "SOFTWARE_INFORMATION"), JR.toString(JR.send(remoteHighScores, "jm_getSoftwareInformation_0")))
            JR.send(hashtable, "jm_put_2", JR.get(remoteHighScores, "ASCENDING"), JR.toString(JR.send(remoteHighScores, "jm_getAscending_0")))
            displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
            JR.send(hashtable, "jm_put_2", JR.get(displayInfoSingleton, "ORIENTATION"), JR.send(BooleanFactory.jm_getInstance_0(), "jm_toStringb_1", JR.send(displayInfoSingleton, "jm_isPortrait_0")))
            JR.send(hashtable, "jm_put_2", JR.get(RemoteHighScoresData.jm_getInstance_0(), "GAME_CONFIGURATION"), JR.toString(GameConfigurationCentral.jm_getInstance_0()))
            JR.send(hashtable, "jm_put_2", JR.get(RemoteHighScoresData.jm_getInstance_0(), "SCORE"), JR.str(JR.send(highScore, "jm_getScore_0")))
            if (XmlRpcAbeClient.jstatic_isOnline()) {
                resultHashtable <- JR.send(XmlRpcRemoteHighScoresClient.jnew_3(abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process"), "jm_get_2", hashtable, this$noCrypt)
                JR.send(remoteHighScores, "jm_update_1", resultHashtable)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RemoteHighScoresSubmissionProcessor.jclass, "jm_process_3", RemoteHighScoresSubmissionProcessor.jvm_process_3)



