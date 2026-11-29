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

RemoteHighScores.jclass <- JR.newClass("RemoteHighScores", function() HighScores.jclass, function() list(),
    list(logUtil = NULL, enumerationUtil = NULL, abeClientInformation = NULL, softwareInformation = NULL, ascending = NULL, ASCENDING = NULL), FALSE)
RemoteHighScores.jcell_hashTable <- NULL
RemoteHighScores.jclinitDone <- FALSE
RemoteHighScores.jclinit <- function() {
    if (!RemoteHighScores.jclinitDone) {
        RemoteHighScores.jclinitDone <<- TRUE
        RemoteHighScores.jcell_hashTable <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    }
    invisible(NULL)
}
RemoteHighScores.jstatic_hashTable <- function() { RemoteHighScores.jclinit(); RemoteHighScores.jcell_hashTable }
RemoteHighScores.jsetstatic_hashTable <- function(jvalue) { RemoteHighScores.jclinit(); RemoteHighScores.jcell_hashTable <<- jvalue; invisible(jvalue) }

RemoteHighScores.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$ASCENDING <- "ASCENDING"
    invisible(NULL)
}

RemoteHighScores.jinit_7 <- function(this, abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, ascending, preload) {
        HighScores.jinit_3(this, JR.toString(gameInfo), heading, columnTwoHeading)
        RemoteHighScores.jfields(this)
        this$abeClientInformation <- abeClientInformation
        this$softwareInformation <- softwareInformation
        JR.send(this, "jm_setAscending_1", ascending)
        if (preload) {
            JR.send(RemoteHighScoresProcessorFactory.jm_getInstance_0(), "jm_process_3", this, this$abeClientInformation, gameInfo)
        }
    invisible(this)
}
RemoteHighScores.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(RemoteHighScores.jclass); RemoteHighScores.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

RemoteHighScores.jm_getInstance_6 <- function(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending) {
        return(RemoteHighScores.jm_getInstancePreload_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, TRUE))
}

RemoteHighScores.jm_getInstancePreload_7 <- function(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            highScores <- JR.send(RemoteHighScores.jstatic_hashTable(), "jm_get_1", gameInfo)
            if (is.null(highScores)) {
                highScores <- RemoteHighScores.jnew_7(abeClientInformation, softwareInformation, gameInfo, heading, columnTwoHeading, isAscending, preload)
                JR.send(RemoteHighScores.jstatic_hashTable(), "jm_put_2", gameInfo, highScores)
            }
            return(highScores)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), RemoteErrorHighScoresSingletonFactory.jm_getInstance_0(), JR.get(commonStrings, "GET_INSTANCE"), e)
            return(RemoteErrorHighScoresSingletonFactory.jm_getInstance_0())
            } else JR.throw(jcaught1)
        }
}

RemoteHighScores.jvm_addHighScore_1 <- function(this, newHighScore) {
        JR.send(RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0(), "jm_process_3", this, this$abeClientInformation, newHighScore)
}
JR.defineMethod(RemoteHighScores.jclass, "jm_addHighScore_1", RemoteHighScores.jvm_addHighScore_1)

RemoteHighScores.jvm_update_1 <- function(this, hashtable) {
        JR.send(JR.send(this, "jm_getList_0"), "jm_clear_0")
        vector <- JR.send(hashtable, "jm_get_1", JR.get(RemoteHighScoresData.jm_getInstance_0(), "HIGH_SCORES"))
        if (!is.null(vector)) {
            size <- JR.send(vector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                highScoreVector <- JR.send(vector, "jm_get_1", index)
                displayName <- JR.send(highScoreVector, "jm_get_1", 0)
                score <- JR.send(highScoreVector, "jm_get_1", 1)
                longScore <- Long.jm_parseLong_1(score)
                highScore <- HighScore.jnew_4(JR.i32(-1), displayName, NULL, longScore)
                JR.send(JR.send(this, "jm_getList_0"), "jm_add_1", highScore)
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            NEXT_ELEMENT <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), "jm_append_1", "Element: "))
            commonStrings <- CommonStrings.jm_getInstance_0()
            enumeration <- JR.send(hashtable, "jm_elements_0")
            nextElement <- NULL
            while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
                nextElement <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(NEXT_ELEMENT), JR.str(nextElement)), this, JR.get(commonStrings, "PROCESS"))
            }
        }
}
JR.defineMethod(RemoteHighScores.jclass, "jm_update_1", RemoteHighScores.jvm_update_1)

RemoteHighScores.jvm_setAscending_1 <- function(this, ascending) {
        this$ascending <- ascending
}
JR.defineMethod(RemoteHighScores.jclass, "jm_setAscending_1", RemoteHighScores.jvm_setAscending_1)

RemoteHighScores.jvm_getAscending_0 <- function(this) {
        return(this$ascending)
}
JR.defineMethod(RemoteHighScores.jclass, "jm_getAscending_0", RemoteHighScores.jvm_getAscending_0)

RemoteHighScores.jvm_getSoftwareInformation_0 <- function(this) {
        return(this$softwareInformation)
}
JR.defineMethod(RemoteHighScores.jclass, "jm_getSoftwareInformation_0", RemoteHighScores.jvm_getSoftwareInformation_0)



