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

RemoteHighScoresProcessor.jclass <- JR.newClass("RemoteHighScoresProcessor", function() JObject.jclass, function() list(RemoteHighScoresProcessorInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, noCrypt = NULL), FALSE)
RemoteHighScoresProcessor.jclinitDone <- FALSE
RemoteHighScoresProcessor.jclinit <- function() {
    if (!RemoteHighScoresProcessor.jclinitDone) {
        RemoteHighScoresProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RemoteHighScoresProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$noCrypt <- NoCrypt.jnew_0()
    invisible(NULL)
}

RemoteHighScoresProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RemoteHighScoresProcessor.jfields(this)
    invisible(this)
}
RemoteHighScoresProcessor.jnew_0 <- function() { this <- JR.newObject(RemoteHighScoresProcessor.jclass); RemoteHighScoresProcessor.jinit_0(this); this }

RemoteHighScoresProcessor.jvm_process_3 <- function(this, remoteHighScores, abeClientInformation, gameInfo) {
        JR.send(this$logUtil, "jm_putF_3", "Begin Remote HighScores Retrieval", this, JR.get(this$commonStrings, "PROCESS"))
        gameInfoData <- GameInfoData.jm_getInstance_0()
        hashtable <- JR.send(abeClientInformation, "jm_toHashtable_0")
        JR.send(HashtableUtil.jm_getInstance_0(), "jm_putAll_2", JR.send(gameInfo, "jm_toHashtable_0"), hashtable)
        JR.send(hashtable, "jm_put_2", JR.get(gameInfoData, "SOFTWARE_INFORMATION"), JR.toString(JR.send(remoteHighScores, "jm_getSoftwareInformation_0")))
        JR.send(hashtable, "jm_put_2", JR.get(remoteHighScores, "ASCENDING"), JR.toString(JR.send(remoteHighScores, "jm_getAscending_0")))
        displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
        JR.send(hashtable, "jm_put_2", JR.get(displayInfoSingleton, "ORIENTATION"), JR.send(BooleanFactory.jm_getInstance_0(), "jm_toStringb_1", JR.send(displayInfoSingleton, "jm_isPortrait_0")))
        JR.send(hashtable, "jm_put_2", JR.get(RemoteHighScoresData.jm_getInstance_0(), "GAME_CONFIGURATION"), JR.toString(GameConfigurationCentral.jm_getInstance_0()))
        if (XmlRpcAbeClient.jstatic_isOnline()) {
            resultHashtable <- JR.send(XmlRpcRemoteHighScoresClient.jnew_3(abeClientInformation, "highscoresservicessl.php", "HighScoresService.process"), "jm_get_2", hashtable, this$noCrypt)
            JR.send(remoteHighScores, "jm_update_1", resultHashtable)
        }
}
JR.defineMethod(RemoteHighScoresProcessor.jclass, "jm_process_3", RemoteHighScoresProcessor.jvm_process_3)



