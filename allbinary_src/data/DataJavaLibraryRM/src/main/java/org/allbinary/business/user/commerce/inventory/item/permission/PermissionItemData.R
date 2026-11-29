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
# package org.allbinary.business.user.commerce.inventory.item.permission

PermissionItemData.jclass <- JR.newClass("PermissionItemData", function() JObject.jclass, function() list(),
    list(), FALSE)
PermissionItemData.jcell_WHO <- NULL
PermissionItemData.jcell_WHAT <- NULL
PermissionItemData.jcell_TYPE <- NULL
PermissionItemData.jcell_START_TIME <- NULL
PermissionItemData.jcell_END_TIME <- NULL
PermissionItemData.jcell_REMOTE_ADDR <- NULL
PermissionItemData.jclinitDone <- FALSE
PermissionItemData.jclinit <- function() {
    if (!PermissionItemData.jclinitDone) {
        PermissionItemData.jclinitDone <<- TRUE
        PermissionItemData.jcell_WHO <<- "PERMISSIONSITEM_WHO"
        PermissionItemData.jcell_WHAT <<- "PERMISSIONSITEM_WHAT"
        PermissionItemData.jcell_TYPE <<- "PERMISSIONSITEM_TYPE"
        PermissionItemData.jcell_START_TIME <<- "PERMISSIONSITEM_START_TIME"
        PermissionItemData.jcell_END_TIME <<- "PERMISSIONSITEM_END_TIME"
        PermissionItemData.jcell_REMOTE_ADDR <<- "PERMISSIONSITEM_REMOTE_ADDR"
    }
    invisible(NULL)
}
PermissionItemData.jstatic_WHO <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_WHO }
PermissionItemData.jsetstatic_WHO <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_WHO <<- jvalue; invisible(jvalue) }
PermissionItemData.jstatic_WHAT <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_WHAT }
PermissionItemData.jsetstatic_WHAT <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_WHAT <<- jvalue; invisible(jvalue) }
PermissionItemData.jstatic_TYPE <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_TYPE }
PermissionItemData.jsetstatic_TYPE <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_TYPE <<- jvalue; invisible(jvalue) }
PermissionItemData.jstatic_START_TIME <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_START_TIME }
PermissionItemData.jsetstatic_START_TIME <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_START_TIME <<- jvalue; invisible(jvalue) }
PermissionItemData.jstatic_END_TIME <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_END_TIME }
PermissionItemData.jsetstatic_END_TIME <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_END_TIME <<- jvalue; invisible(jvalue) }
PermissionItemData.jstatic_REMOTE_ADDR <- function() { PermissionItemData.jclinit(); PermissionItemData.jcell_REMOTE_ADDR }
PermissionItemData.jsetstatic_REMOTE_ADDR <- function(jvalue) { PermissionItemData.jclinit(); PermissionItemData.jcell_REMOTE_ADDR <<- jvalue; invisible(jvalue) }

PermissionItemData.jfields <- function(this) {
    invisible(NULL)
}
PermissionItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PermissionItemData.jfields(this)
    invisible(this)
}
PermissionItemData.jnew_0 <- function() { this <- JR.newObject(PermissionItemData.jclass); PermissionItemData.jinit_0(this); this }



