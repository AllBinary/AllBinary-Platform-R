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

HighScores.jclass <- JR.newClass("HighScores", function() JObject.jclass, function() list(HighScoresInterface.jclass),
    list(orderedHighScoresList = NULL, name = NULL, heading = NULL, columnOneHeading = NULL, columnTwoHeading = NULL), FALSE)
HighScores.jclinitDone <- FALSE
HighScores.jclinit <- function() {
    if (!HighScores.jclinitDone) {
        HighScores.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScores.jfields <- function(this) {
    this$orderedHighScoresList <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    this$columnOneHeading <- "Name"
    invisible(NULL)
    invisible(NULL)
}

HighScores.jinit_3 <- function(this, name, heading, columnTwoHeading) {
    JObject.jinit_0(this)
    HighScores.jfields(this)
        this$name <- name
        this$heading <- heading
        this$columnTwoHeading <- columnTwoHeading
    invisible(this)
}
HighScores.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(HighScores.jclass); HighScores.jinit_3(this, jp1, jp2, jp3); this }

HighScores.jvm_setList_1 <- function(this, orderedHighScoresList) {
        this$orderedHighScoresList <- orderedHighScoresList
}
JR.defineMethod(HighScores.jclass, "jm_setList_1", HighScores.jvm_setList_1)

HighScores.jvm_getList_0 <- function(this) {
        return(this$orderedHighScoresList)
}
JR.defineMethod(HighScores.jclass, "jm_getList_0", HighScores.jvm_getList_0)

HighScores.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(HighScores.jclass, "jm_getName_0", HighScores.jvm_getName_0)

HighScores.jvm_getTotal_0 <- function(this) {
        return(JR.send(JR.send(this, "jm_getList_0"), "jm_size_0"))
}
JR.defineMethod(HighScores.jclass, "jm_getTotal_0", HighScores.jvm_getTotal_0)

HighScores.jvm_addHighScore_1 <- function(this, newHighScore) {
        JR.send(this$orderedHighScoresList, "jm_add_1", newHighScore)
}
JR.defineMethod(HighScores.jclass, "jm_addHighScore_1", HighScores.jvm_addHighScore_1)

HighScores.jvm_getHeading_0 <- function(this) {
        return(this$heading)
}
JR.defineMethod(HighScores.jclass, "jm_getHeading_0", HighScores.jvm_getHeading_0)

HighScores.jvm_getColumnOneHeading_0 <- function(this) {
        return(this$columnOneHeading)
}
JR.defineMethod(HighScores.jclass, "jm_getColumnOneHeading_0", HighScores.jvm_getColumnOneHeading_0)

HighScores.jvm_getColumnTwoHeading_0 <- function(this) {
        return(this$columnTwoHeading)
}
JR.defineMethod(HighScores.jclass, "jm_getColumnTwoHeading_0", HighScores.jvm_getColumnTwoHeading_0)

HighScores.jvm_isBestScore_1 <- function(this, newHighScore) {
        return(FALSE)
}
JR.defineMethod(HighScores.jclass, "jm_isBestScore_1", HighScores.jvm_isBestScore_1)

HighScores.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "HighScores: ")
        JR.send(stringBuffer, "jm_append_1", this$heading)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$orderedHighScoresList, "jm_size_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(HighScores.jclass, "jm_toString_0", HighScores.jvm_toString_0)



