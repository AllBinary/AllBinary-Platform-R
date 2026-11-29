# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.audio

PlayerStateUtil.jclass <- JR.newClass("PlayerStateUtil", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, UNREALIZED = NULL, REALIZED = NULL, PREFETCHED = NULL, STARTED = NULL, CLOSED = NULL), FALSE)
PlayerStateUtil.jcell_instance <- NULL
PlayerStateUtil.jclinitDone <- FALSE
PlayerStateUtil.jclinit <- function() {
    if (!PlayerStateUtil.jclinitDone) {
        PlayerStateUtil.jclinitDone <<- TRUE
        PlayerStateUtil.jcell_instance <<- PlayerStateUtil.jnew_0()
    }
    invisible(NULL)
}
PlayerStateUtil.jstatic_instance <- function() { PlayerStateUtil.jclinit(); PlayerStateUtil.jcell_instance }
PlayerStateUtil.jsetstatic_instance <- function(jvalue) { PlayerStateUtil.jclinit(); PlayerStateUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PlayerStateUtil.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$UNREALIZED <- "UNREALIZED"
    this$REALIZED <- "REALIZED"
    this$PREFETCHED <- "PREFETCHED"
    this$STARTED <- "STARTED"
    this$CLOSED <- "CLOSED"
    invisible(NULL)
}
PlayerStateUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlayerStateUtil.jfields(this)
    invisible(this)
}
PlayerStateUtil.jnew_0 <- function() { this <- JR.newObject(PlayerStateUtil.jclass); PlayerStateUtil.jinit_0(this); this }

PlayerStateUtil.jm_getInstance_0 <- function() {
        return(PlayerStateUtil.jstatic_instance())
}

PlayerStateUtil.jvm_convert_1 <- function(this, state) {
        if (JR.same(state, Player.jstatic_UNREALIZED())) {
            return(this$UNREALIZED)
        } else if (JR.same(state, Player.jstatic_REALIZED())) {
            return(this$REALIZED)
        } else if (JR.same(state, Player.jstatic_PREFETCHED())) {
            return(this$PREFETCHED)
        } else if (JR.same(state, Player.jstatic_STARTED())) {
            return(this$STARTED)
        } else if (JR.same(state, Player.jstatic_CLOSED())) {
            return(this$CLOSED)
        }
        return(JR.get(this$commonStrings, "UNKNOWN"))
}
JR.defineMethod(PlayerStateUtil.jclass, "jm_convert_1", PlayerStateUtil.jvm_convert_1)



