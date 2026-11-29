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

ScoreComparator.jclass <- JR.newClass("ScoreComparator", function() JObject.jclass, function() list(RecordComparator.jclass),
    list(logUtil = NULL, isHighestBest = FALSE), FALSE)
ScoreComparator.jclinitDone <- FALSE
ScoreComparator.jclinit <- function() {
    if (!ScoreComparator.jclinitDone) {
        ScoreComparator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScoreComparator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ScoreComparator.jinit_1 <- function(this, isHighestBest) {
    JObject.jinit_0(this)
    ScoreComparator.jfields(this)
        this$isHighestBest <- isHighestBest
    invisible(this)
}
ScoreComparator.jnew_1 <- function(jp1) { this <- JR.newObject(ScoreComparator.jclass); ScoreComparator.jinit_1(this, jp1); this }

ScoreComparator.jvm_getBestScore_0 <- function(this) {
        return((if (this$isHighestBest) Long.jstatic_MAX_VALUE() else 0))
}
JR.defineMethod(ScoreComparator.jclass, "jm_getBestScore_0", ScoreComparator.jvm_getBestScore_0)

ScoreComparator.jvm_compare_2 <- function(this, recordOne, recordTwo) {
        byteArrayInputStreamOne <- ByteArrayInputStream.jnew_1(recordOne)
        inputStreamOne <- DataInputStream.jnew_1(byteArrayInputStreamOne)
        byteArrayInputStreamTwo <- ByteArrayInputStream.jnew_1(recordTwo)
        inputStreamTwo <- DataInputStream.jnew_1(byteArrayInputStreamTwo)
        scoreOne <- 0
        scoreTwo <- 0
        jcaught1 <- tryCatch({
            JR.send(inputStreamOne, "jm_readUTF_0")
            JR.send(inputStreamTwo, "jm_readUTF_0")
            scoreOne <- JR.send(inputStreamOne, "jm_readLong_0")
            scoreTwo <- JR.send(inputStreamTwo, "jm_readLong_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, EOFException.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "compare", e)
            } else if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "compare", e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "compare", e)
            } else JR.throw(jcaught1)
        }
        if (this$isHighestBest) {
            return(JR.send(this, "jm_getHighTooLow_2", scoreOne, scoreTwo))
        } else {
            return(JR.send(this, "jm_getLowTooHigh_2", scoreOne, scoreTwo))
        }
}
JR.defineMethod(ScoreComparator.jclass, "jm_compare_2", ScoreComparator.jvm_compare_2)

ScoreComparator.jvm_getHighTooLow_2 <- function(this, scoreOne, scoreTwo) {
        if (scoreOne > scoreTwo) {
            return(RecordComparator.jstatic_PRECEDES())
        } else if (scoreOne < scoreTwo) {
            return(RecordComparator.jstatic_FOLLOWS())
        } else {
            return(RecordComparator.jstatic_EQUIVALENT())
        }
}
JR.defineMethod(ScoreComparator.jclass, "jm_getHighTooLow_2", ScoreComparator.jvm_getHighTooLow_2)

ScoreComparator.jvm_getLowTooHigh_2 <- function(this, scoreOne, scoreTwo) {
        if (scoreOne < scoreTwo) {
            return(RecordComparator.jstatic_PRECEDES())
        } else if (scoreOne > scoreTwo) {
            return(RecordComparator.jstatic_FOLLOWS())
        } else {
            return(RecordComparator.jstatic_EQUIVALENT())
        }
}
JR.defineMethod(ScoreComparator.jclass, "jm_getLowTooHigh_2", ScoreComparator.jvm_getLowTooHigh_2)



