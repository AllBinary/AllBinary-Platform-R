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

HighScoresHelper.jclass <- JR.newClass("HighScoresHelper", function() HighScoresHelperBase.jclass, function() list(),
    list(circularIndexUtil = NULL, lastIndex = 0), FALSE)
HighScoresHelper.jclinitDone <- FALSE
HighScoresHelper.jclinit <- function() {
    if (!HighScoresHelper.jclinitDone) {
        HighScoresHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresHelper.jfields <- function(this) {
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstanceAt_2(0, 0)
    this$lastIndex <- JR.i32(-1)
    invisible(NULL)
}
HighScoresHelper.jinit_0 <- function(this) {
    HighScoresHelperBase.jinit_0(this)
    HighScoresHelper.jfields(this)
    invisible(this)
}
HighScoresHelper.jnew_0 <- function() { this <- JR.newObject(HighScoresHelper.jclass); HighScoresHelper.jinit_0(this); this }

HighScoresHelper.jvm_setHighScoresArray_1 <- function(this, highScoresArrayP) {
        JR.sendSuper(HighScoresHelper.jclass, this, "jm_setHighScoresArray_1", highScoresArrayP)
        JR.send(this$circularIndexUtil, "jm_setSize_1", JR.alength(this$highScoresArrayP))
}
JR.defineMethod(HighScoresHelper.jclass, "jm_setHighScoresArray_1", HighScoresHelper.jvm_setHighScoresArray_1)

HighScoresHelper.jvm_getNextHighScores_0 <- function(this) {
        highScores <- JR.aget(this$highScoresArrayP, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        index <- 0
        while ((JR.send(highScores, "jm_getTotal_0") < 1 || this$lastIndex == JR.send(this$circularIndexUtil, "jm_getIndex_0")) && index < JR.alength(this$highScoresArrayP)) {
            JR.send(this$circularIndexUtil, "jm_next_0")
            highScores <- JR.aget(this$highScoresArrayP, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
            index <- JR.i32(index + 1)
        }
        this$lastIndex <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        return(highScores)
}
JR.defineMethod(HighScoresHelper.jclass, "jm_getNextHighScores_0", HighScoresHelper.jvm_getNextHighScores_0)

HighScoresHelper.jvm_isAnyHighScores_0 <- function(this) {
        if (JR.alength(this$highScoresArrayP) < 1) {
            return(FALSE)
        }
        anyScores <- FALSE
        highScores <- NULL
        {
            index <- JR.i32(JR.alength(this$highScoresArrayP) - 1)
            while (index >= 0) {
            highScores <- JR.aget(this$highScoresArrayP, index)
            if (JR.send(highScores, "jm_getTotal_0") > 0) {
                anyScores <- TRUE
            }
                index <- JR.i32(index - 1)
            }
        }
        return(anyScores)
}
JR.defineMethod(HighScoresHelper.jclass, "jm_isAnyHighScores_0", HighScoresHelper.jvm_isAnyHighScores_0)



