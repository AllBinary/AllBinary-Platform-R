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

HighScore.jclass <- JR.newClass("HighScore", function() JObject.jclass, function() list(),
    list(id = 0, name = NULL, gameInfo = NULL, score = 0, scoreString = NULL), FALSE)
HighScore.jclinitDone <- FALSE
HighScore.jclinit <- function() {
    if (!HighScore.jclinitDone) {
        HighScore.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScore.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HighScore.jinit_4 <- function(this, id, name, gameInfo, score) {
    JObject.jinit_0(this)
    HighScore.jfields(this)
        this$id <- id
        this$name <- name
        this$gameInfo <- gameInfo
        this$score <- score
        this$scoreString <- JR.str(this$score)
    invisible(this)
}
HighScore.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HighScore.jclass); HighScore.jinit_4(this, jp1, jp2, jp3, jp4); this }

HighScore.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(HighScore.jclass, "jm_getId_0", HighScore.jvm_getId_0)

HighScore.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(HighScore.jclass, "jm_getName_0", HighScore.jvm_getName_0)

HighScore.jvm_getScore_0 <- function(this) {
        return(this$score)
}
JR.defineMethod(HighScore.jclass, "jm_getScore_0", HighScore.jvm_getScore_0)

HighScore.jvm_getAsBytes_0 <- function(this) {
        byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
        outputStream <- DataOutputStream.jnew_1(byteArrayOutputStream)
        JR.send(outputStream, "jm_writeUTF_1", JR.send(this, "jm_getName_0"))
        JR.send(outputStream, "jm_writeLong_1", JR.send(this, "jm_getScore_0"))
        return(JR.send(byteArrayOutputStream, "jm_toByteArray_0"))
}
JR.defineMethod(HighScore.jclass, "jm_getAsBytes_0", HighScore.jvm_getAsBytes_0)

HighScore.jvm_getGameInfo_0 <- function(this) {
        return(this$gameInfo)
}
JR.defineMethod(HighScore.jclass, "jm_getGameInfo_0", HighScore.jvm_getGameInfo_0)

HighScore.jvm_getScoreString_0 <- function(this) {
        return(this$scoreString)
}
JR.defineMethod(HighScore.jclass, "jm_getScoreString_0", HighScore.jvm_getScoreString_0)

HighScore.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(HighScore.jclass, "jm_setName_1", HighScore.jvm_setName_1)

HighScore.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$name), "jm_append_1", JR.get(commonSeps, "COLON")), "jm_appendlong_1", this$score), "jm_append_1", JR.get(commonSeps, "FORWARD_SLASH")), "jm_append_1", this$scoreString)))
}
JR.defineMethod(HighScore.jclass, "jm_toString_0", HighScore.jvm_toString_0)



