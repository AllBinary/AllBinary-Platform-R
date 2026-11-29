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
# package org.allbinary.game.multiplayer.layer

MultiplayerBehavior.jclass <- JR.newClass("MultiplayerBehavior", function() JObject.jclass, function() list(),
    list(), FALSE)
MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR <- NULL
MultiplayerBehavior.jclinitDone <- FALSE
MultiplayerBehavior.jclinit <- function() {
    if (!MultiplayerBehavior.jclinitDone) {
        MultiplayerBehavior.jclinitDone <<- TRUE
        MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR <<- MultiplayerBehavior.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    }
    invisible(NULL)
}
MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR <- function() { MultiplayerBehavior.jclinit(); MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR }
MultiplayerBehavior.jsetstatic_NULL_MULTIPLAYER_BEHAVIOR <- function(jvalue) { MultiplayerBehavior.jclinit(); MultiplayerBehavior.jcell_NULL_MULTIPLAYER_BEHAVIOR <<- jvalue; invisible(jvalue) }

MultiplayerBehavior.jfields <- function(this) {
    invisible(NULL)
}

MultiplayerBehavior.jinit_1 <- function(this, username) {
    JObject.jinit_0(this)
    MultiplayerBehavior.jfields(this)
    invisible(this)
}
MultiplayerBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(MultiplayerBehavior.jclass); MultiplayerBehavior.jinit_1(this, jp1); this }

MultiplayerBehavior.jvm_startTick_0 <- function(this) {
}
JR.defineMethod(MultiplayerBehavior.jclass, "jm_startTick_0", MultiplayerBehavior.jvm_startTick_0)

MultiplayerBehavior.jvm_endTick_0 <- function(this) {
}
JR.defineMethod(MultiplayerBehavior.jclass, "jm_endTick_0", MultiplayerBehavior.jvm_endTick_0)

MultiplayerBehavior.jvm_getApproximateElapsed_0 <- function(this) {
        return(0)
}
JR.defineMethod(MultiplayerBehavior.jclass, "jm_getApproximateElapsed_0", MultiplayerBehavior.jvm_getApproximateElapsed_0)



