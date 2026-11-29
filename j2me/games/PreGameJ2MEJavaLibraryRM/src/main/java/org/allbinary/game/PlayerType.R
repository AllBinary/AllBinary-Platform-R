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
# package org.allbinary.game

PlayerType.jclass <- JR.newClass("PlayerType", function() JObject.jclass, function() list(),
    list(id = 0, name = NULL), FALSE)
PlayerType.jclinitDone <- FALSE
PlayerType.jclinit <- function() {
    if (!PlayerType.jclinitDone) {
        PlayerType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerType.jfields <- function(this) {
    invisible(NULL)
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

PlayerType.jinit_2 <- function(this, name, value) {
    JObject.jinit_0(this)
    PlayerType.jfields(this)
        this$name <- name
        this$id <- value
    invisible(this)
}
PlayerType.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PlayerType.jclass); PlayerType.jinit_2(this, jp1, jp2); this }

PlayerType.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(PlayerType.jclass, "jm_getId_0", PlayerType.jvm_getId_0)

PlayerType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(PlayerType.jclass, "jm_getName_0", PlayerType.jvm_getName_0)

PlayerType.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(PlayerType.jclass, "jm_toString_0", PlayerType.jvm_toString_0)



