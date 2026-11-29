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
# package org.allbinary.business.user.group

GroupData.jclass <- JR.newClass("GroupData", function() JObject.jclass, function() list(),
    list(), FALSE)
GroupData.jcell_NAME <- NULL
GroupData.jclinitDone <- FALSE
GroupData.jclinit <- function() {
    if (!GroupData.jclinitDone) {
        GroupData.jclinitDone <<- TRUE
        GroupData.jcell_NAME <<- "GROUP_NAME"
    }
    invisible(NULL)
}
GroupData.jstatic_NAME <- function() { GroupData.jclinit(); GroupData.jcell_NAME }
GroupData.jsetstatic_NAME <- function(jvalue) { GroupData.jclinit(); GroupData.jcell_NAME <<- jvalue; invisible(jvalue) }

GroupData.jfields <- function(this) {
    invisible(NULL)
}

GroupData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GroupData.jfields(this)
    invisible(this)
}
GroupData.jnew_0 <- function() { this <- JR.newObject(GroupData.jclass); GroupData.jinit_0(this); this }



