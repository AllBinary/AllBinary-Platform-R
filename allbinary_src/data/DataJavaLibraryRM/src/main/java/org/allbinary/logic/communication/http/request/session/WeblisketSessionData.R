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
# package org.allbinary.logic.communication.http.request.session

WeblisketSessionData.jclass <- JR.newClass("WeblisketSessionData", function() JObject.jclass, function() list(),
    list(), FALSE)
WeblisketSessionData.jcell_INVALIDATESESSION <- NULL
WeblisketSessionData.jcell_ATTEMPTS <- NULL
WeblisketSessionData.jcell_TIMEOUT <- NULL
WeblisketSessionData.jcell_REMOVABLEUSERNAME <- NULL
WeblisketSessionData.jcell_REMOVABLEPASSWORD <- NULL
WeblisketSessionData.jcell_REMOVABLENEWPASSWORD <- NULL
WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD <- NULL
WeblisketSessionData.jcell_AUTHENTICATED <- NULL
WeblisketSessionData.jclinitDone <- FALSE
WeblisketSessionData.jclinit <- function() {
    if (!WeblisketSessionData.jclinitDone) {
        WeblisketSessionData.jclinitDone <<- TRUE
        WeblisketSessionData.jcell_INVALIDATESESSION <<- "SESSION_INVALIDATE_SESSION"
        WeblisketSessionData.jcell_ATTEMPTS <<- "SESSION_ATTEMPTS"
        WeblisketSessionData.jcell_TIMEOUT <<- "SESSION_TIMEOUT"
        WeblisketSessionData.jcell_REMOVABLEUSERNAME <<- "SESSION_REMOVABLE_USER_NAME"
        WeblisketSessionData.jcell_REMOVABLEPASSWORD <<- "SESSION_REMOVABLE_PASSWORD"
        WeblisketSessionData.jcell_REMOVABLENEWPASSWORD <<- "SESSION_REMOVABLE_NEW_PASSWORD"
        WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD <<- "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
        WeblisketSessionData.jcell_AUTHENTICATED <<- "SESSION_AUTHENTICATED"
    }
    invisible(NULL)
}
WeblisketSessionData.jstatic_INVALIDATESESSION <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_INVALIDATESESSION }
WeblisketSessionData.jsetstatic_INVALIDATESESSION <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_INVALIDATESESSION <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_ATTEMPTS <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_ATTEMPTS }
WeblisketSessionData.jsetstatic_ATTEMPTS <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_ATTEMPTS <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_TIMEOUT <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_TIMEOUT }
WeblisketSessionData.jsetstatic_TIMEOUT <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_TIMEOUT <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_REMOVABLEUSERNAME <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEUSERNAME }
WeblisketSessionData.jsetstatic_REMOVABLEUSERNAME <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEUSERNAME <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_REMOVABLEPASSWORD <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEPASSWORD }
WeblisketSessionData.jsetstatic_REMOVABLEPASSWORD <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEPASSWORD <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLENEWPASSWORD }
WeblisketSessionData.jsetstatic_REMOVABLENEWPASSWORD <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLENEWPASSWORD <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD }
WeblisketSessionData.jsetstatic_REMOVABLEREENTERNEWPASSWORD <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_REMOVABLEREENTERNEWPASSWORD <<- jvalue; invisible(jvalue) }
WeblisketSessionData.jstatic_AUTHENTICATED <- function() { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_AUTHENTICATED }
WeblisketSessionData.jsetstatic_AUTHENTICATED <- function(jvalue) { WeblisketSessionData.jclinit(); WeblisketSessionData.jcell_AUTHENTICATED <<- jvalue; invisible(jvalue) }

WeblisketSessionData.jfields <- function(this) {
    invisible(NULL)
}

WeblisketSessionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WeblisketSessionData.jfields(this)
    invisible(this)
}
WeblisketSessionData.jnew_0 <- function() { this <- JR.newObject(WeblisketSessionData.jclass); WeblisketSessionData.jinit_0(this); this }



