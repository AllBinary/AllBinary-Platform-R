# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

RemoteInfo.jclass <- JR.newClass("RemoteInfo", function() JObject.jclass, function() list(),
    list(), FALSE)
RemoteInfo.jcell_NEW_PLAYER_ID <- 0
RemoteInfo.jcell_REMOTE_INFO <- NULL
RemoteInfo.jclinitDone <- FALSE
RemoteInfo.jclinit <- function() {
    if (!RemoteInfo.jclinitDone) {
        RemoteInfo.jclinitDone <<- TRUE
        RemoteInfo.jcell_NEW_PLAYER_ID <<- 0
        RemoteInfo.jcell_REMOTE_INFO <<- RemoteInfo.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.i32(-1), JR.i32(-1), RemoteInfo.jstatic_NEW_PLAYER_ID())
    }
    invisible(NULL)
}
RemoteInfo.jstatic_NEW_PLAYER_ID <- function() { RemoteInfo.jclinit(); RemoteInfo.jcell_NEW_PLAYER_ID }
RemoteInfo.jsetstatic_NEW_PLAYER_ID <- function(jvalue) { RemoteInfo.jclinit(); RemoteInfo.jcell_NEW_PLAYER_ID <<- jvalue; invisible(jvalue) }
RemoteInfo.jstatic_REMOTE_INFO <- function() { RemoteInfo.jclinit(); RemoteInfo.jcell_REMOTE_INFO }
RemoteInfo.jsetstatic_REMOTE_INFO <- function(jvalue) { RemoteInfo.jclinit(); RemoteInfo.jcell_REMOTE_INFO <<- jvalue; invisible(jvalue) }

RemoteInfo.jfields <- function(this) {
    invisible(NULL)
}

RemoteInfo.jinit_4 <- function(this, username, actorSessionId, playerInputId, id) {
    JObject.jinit_0(this)
    RemoteInfo.jfields(this)
    invisible(this)
}
RemoteInfo.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(RemoteInfo.jclass); RemoteInfo.jinit_4(this, jp1, jp2, jp3, jp4); this }



