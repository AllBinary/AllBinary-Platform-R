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

RecordStoreHighScores.jclass <- JR.newClass("RecordStoreHighScores", function() HighScores.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, platformRecordIdUtil = NULL, tsUtil = NULL, RECORD_ID = NULL, MAXHIGHSCORES = 0, gameInfo = NULL, abeClientInformation = NULL, recordComparatorInterface = NULL), FALSE)
RecordStoreHighScores.jcell_hashTable <- NULL
RecordStoreHighScores.jclinitDone <- FALSE
RecordStoreHighScores.jclinit <- function() {
    if (!RecordStoreHighScores.jclinitDone) {
        RecordStoreHighScores.jclinitDone <<- TRUE
        RecordStoreHighScores.jcell_hashTable <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    }
    invisible(NULL)
}
RecordStoreHighScores.jstatic_hashTable <- function() { RecordStoreHighScores.jclinit(); RecordStoreHighScores.jcell_hashTable }
RecordStoreHighScores.jsetstatic_hashTable <- function(jvalue) { RecordStoreHighScores.jclinit(); RecordStoreHighScores.jcell_hashTable <<- jvalue; invisible(jvalue) }

RecordStoreHighScores.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$platformRecordIdUtil <- PlatformRecordIdUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$RECORD_ID <- "_HS"
    this$MAXHIGHSCORES <- 100
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RecordStoreHighScores.jinit_6 <- function(this, abeClientInformation, gameInfo, name, heading, columnTwoHeading, recordComparatorInterface) {
        HighScores.jinit_3(this, name, heading, columnTwoHeading)
        RecordStoreHighScores.jfields(this)
        this$abeClientInformation <- abeClientInformation
        this$gameInfo <- gameInfo
        this$recordComparatorInterface <- recordComparatorInterface
        JR.send(this, "jm_load_0")
    invisible(this)
}
RecordStoreHighScores.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(RecordStoreHighScores.jclass); RecordStoreHighScores.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

RecordStoreHighScores.jm_getInstance_6 <- function(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface) {
        highScoresCanBeNull <- JR.send(RecordStoreHighScores.jstatic_hashTable(), "jm_get_1", highScoreName)
        if (is.null(highScoresCanBeNull)) {
            highScores <- RecordStoreHighScores.jnew_6(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface)
            JR.send(RecordStoreHighScores.jstatic_hashTable(), "jm_put_2", JR.send(highScores, "jm_getName_0"), highScores)
            return(highScores)
        }
        return(highScoresCanBeNull)
}

RecordStoreHighScores.jvm_getRecordId_1 <- function(this, abeClientInformation) {
        return(JR.send(this$platformRecordIdUtil, "jm_getRecordId_2", abeClientInformation, JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", JR.send(this, "jm_getName_0")), "jm_append_1", this$RECORD_ID))))
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_getRecordId_1", RecordStoreHighScores.jvm_getRecordId_1)

RecordStoreHighScores.jvm_addHighScore_1 <- function(this, newHighScore) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Adding HighScore: "), "jm_appendlong_1", JR.send(newHighScore, "jm_getScore_0"))), this, JR.get(this$commonStrings, "ADD"))
            if (JR.send(this, "jm_isTooManyHighScores_0")) {
                JR.send(this$logUtil, "jm_putF_3", "Removing Lowest Score", this, JR.get(this$commonStrings, "ADD"))
                JR.send(this, "jm_removeLowestHighScore_0")
            }
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", this$abeClientInformation), TRUE)
            highScoreBytes <- JR.send(newHighScore, "jm_getAsBytes_0")
            recordId <- JR.send(recordStore, "jm_addRecord_3", highScoreBytes, 0, JR.alength(highScoreBytes))
            JR.send(this, "jm_load_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, RecordStoreException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            } else if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            jcaught2 <- tryCatch({
                if (!is.null(recordStore)) {
                    PreLogUtil.jm_put_3("Closing RecordStore", this, JR.get(this$commonStrings, "ADD"))
                    JR.send(recordStore, "jm_closeRecordStore_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, RecordStoreException.jclass)) {
                    e <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
                } else JR.throw(jcaught2)
            }
        })
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_addHighScore_1", RecordStoreHighScores.jvm_addHighScore_1)

RecordStoreHighScores.jvm_removeLowestHighScore_0 <- function(this) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", this$abeClientInformation), TRUE)
            recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
            scoreComparator <- (this$recordComparatorInterface)
            bestHighScore <- HighScore.jnew_4(JR.i32(-1), "none", GameInfo.jstatic_NONE(), JR.send(scoreComparator, "jm_getBestScore_0"))
            recordAsBytes <- NULL
            byteArrayInputStream <- NULL
            inputStream <- NULL
            while (JR.send(recordEnum, "jm_hasNextElement_0")) {
                id <- JR.send(recordEnum, "jm_nextRecordId_0")
                recordAsBytes <- JR.send(this$tsUtil, "jm_getRecord_2", recordStore, id)
                if (!is.null(recordAsBytes)) {
                    byteArrayInputStream <- ByteArrayInputStream.jnew_1(recordAsBytes)
                    inputStream <- DataInputStream.jnew_1(byteArrayInputStream)
                    name <- JR.send(inputStream, "jm_readUTF_0")
                    nextScore <- JR.send(inputStream, "jm_readLong_0")
                    nextCurrentHighScore <- HighScore.jnew_4(id, name, GameInfo.jstatic_NONE(), nextScore)
                    if (JR.send(this$recordComparatorInterface, "jm_compare_2", JR.send(nextCurrentHighScore, "jm_getAsBytes_0"), JR.send(bestHighScore, "jm_getAsBytes_0")) == RecordComparator.jstatic_FOLLOWS()) {
                        bestHighScore <- nextCurrentHighScore
                    }
                }
            }
            if (JR.send(bestHighScore, "jm_getId_0") != JR.i32(-1)) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Removing Lowest HighScore: "), "jm_appendlong_1", JR.send(bestHighScore, "jm_getScore_0"))), this, JR.get(this$commonStrings, "LOAD"))
                JR.send(recordStore, "jm_deleteRecord_1", JR.send(bestHighScore, "jm_getId_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, RecordStoreException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removeLowestHighScore", e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removeLowestHighScore", e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            jcaught2 <- tryCatch({
                if (!is.null(recordStore)) {
                    PreLogUtil.jm_put_3("Closing RecordStore", this, "removeLowestHighScore")
                    JR.send(recordStore, "jm_closeRecordStore_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, RecordStoreException.jclass)) {
                    e <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removeLowestHighScore", e)
                } else JR.throw(jcaught2)
            }
        })
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_removeLowestHighScore_0", RecordStoreHighScores.jvm_removeLowestHighScore_0)

RecordStoreHighScores.jvm_load_0 <- function(this) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", this$abeClientInformation), TRUE)
            JR.send(this, "jm_setList_1", BasicArrayListD.jnew_0())
            recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
            recordAsBytes <- NULL
            byteArrayInputStream <- NULL
            inputStream <- NULL
            while (JR.send(recordEnum, "jm_hasNextElement_0")) {
                id <- JR.send(recordEnum, "jm_nextRecordId_0")
                recordAsBytes <- JR.send(this$tsUtil, "jm_getRecord_2", recordStore, id)
                if (!is.null(recordAsBytes)) {
                    byteArrayInputStream <- ByteArrayInputStream.jnew_1(recordAsBytes)
                    inputStream <- DataInputStream.jnew_1(byteArrayInputStream)
                    jcaught2 <- tryCatch({
                        name <- JR.send(inputStream, "jm_readUTF_0")
                        score <- JR.send(inputStream, "jm_readLong_0")
                        newHighScore <- HighScore.jnew_4(id, name, GameInfo.jstatic_NONE(), score)
                        list <- JR.send(this, "jm_getList_0")
                        size <- JR.send(list, "jm_size_0")
                        lastIndex <- size
                        {
                            index <- 0
                            while (index < size) {
                            highScore <- JR.aget(JR.get(list, "objectArray"), index)
                            if (JR.send(this$recordComparatorInterface, "jm_compare_2", JR.send(newHighScore, "jm_getAsBytes_0"), JR.send(highScore, "jm_getAsBytes_0")) == RecordComparator.jstatic_PRECEDES()) {
                                lastIndex <- index
                                break
                            }
                                index <- JR.i32(index + 1)
                            }
                        }
                        JR.send(list, "jm_addAt_2", lastIndex, newHighScore)
                        NULL
                    }, error = function(jerror) JR.caught(jerror))
                    if (!is.null(jcaught2)) {
                        if (JR.instanceOf(jcaught2, EOFException.jclass)) {
                            e <- jcaught2
                        JR.send(this$logUtil, "jm_put_4", "EOF", this, JR.get(this$commonStrings, "LOAD"), e)
                        JR.throw(e)
                        } else JR.throw(jcaught2)
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, RecordStoreNotFoundException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "No High Scores", this, JR.get(this$commonStrings, "LOAD"), e)
            } else if (JR.instanceOf(jcaught1, RecordStoreException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "UNKNOWN"), this, JR.get(this$commonStrings, "LOAD"), e)
            } else if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "UNKNOWN"), this, JR.get(this$commonStrings, "LOAD"), e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "UNKNOWN"), this, JR.get(this$commonStrings, "LOAD"), e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            jcaught2 <- tryCatch({
                if (!is.null(recordStore)) {
                    PreLogUtil.jm_put_3("Closing RecordStore", this, JR.get(this$commonStrings, "LOAD"))
                    JR.send(recordStore, "jm_closeRecordStore_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, RecordStoreException.jclass)) {
                    e <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "LOAD"), e)
                } else JR.throw(jcaught2)
            }
        })
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_load_0", RecordStoreHighScores.jvm_load_0)

RecordStoreHighScores.jvm_isTooManyHighScores_0 <- function(this) {
        if (!is.null(JR.send(this, "jm_getList_0")) && JR.send(JR.send(this, "jm_getList_0"), "jm_size_0") < this$MAXHIGHSCORES) {
            return(FALSE)
        } else {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "HighScores RecordStore Max Reached: "), "jm_appendint_1", this$MAXHIGHSCORES)), this, "isTooManyHighScores")
            return(TRUE)
        }
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_isTooManyHighScores_0", RecordStoreHighScores.jvm_isTooManyHighScores_0)

RecordStoreHighScores.jvm_isBestScore_1 <- function(this, newHighScore) {
        jcaught1 <- tryCatch({
            if (!JR.send(this, "jm_isTooManyHighScores_0")) {
                JR.send(this$logUtil, "jm_putF_3", "Slot Available for a High Score", this, "isBestScore")
                return(TRUE)
            } else {
                list <- JR.send(this, "jm_getList_0")
                size <- JR.send(list, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    highScore <- JR.aget(JR.get(list, "objectArray"), index)
                    if (JR.send(this$recordComparatorInterface, "jm_compare_2", JR.send(newHighScore, "jm_getAsBytes_0"), JR.send(highScore, "jm_getAsBytes_0")) == RecordComparator.jstatic_FOLLOWS()) {
                        JR.send(this$logUtil, "jm_putF_3", "Obtained a High Score", this, "isBestScore")
                        return(TRUE)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            JR.send(this$logUtil, "jm_putF_3", "Not a High Score", this, "isBestScore")
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_isBestScore_1", RecordStoreHighScores.jvm_isBestScore_1)

RecordStoreHighScores.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(RecordStoreHighScores.jclass, this, "jm_toString_0"))
        list <- JR.send(this, "jm_getList_0")
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            highScore <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(stringBuffer, "jm_append_1", JR.send(highScore, "jm_getScoreString_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(RecordStoreHighScores.jclass, "jm_toString_0", RecordStoreHighScores.jvm_toString_0)



