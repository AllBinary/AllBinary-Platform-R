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
# package org.allbinary.business.user

UsersData.jclass <- JR.newClass("UsersData", function() JObject.jclass, function() list(),
    list(), FALSE)
UsersData.jcell_NAME <- NULL
UsersData.jclinitDone <- FALSE
UsersData.jclinit <- function() {
    if (!UsersData.jclinitDone) {
        UsersData.jclinitDone <<- TRUE
        UsersData.jcell_NAME <<- "USERS_NAME"
    }
    invisible(NULL)
}
UsersData.jstatic_NAME <- function() { UsersData.jclinit(); UsersData.jcell_NAME }
UsersData.jsetstatic_NAME <- function(jvalue) { UsersData.jclinit(); UsersData.jcell_NAME <<- jvalue; invisible(jvalue) }

UsersData.jfields <- function(this) {
    invisible(NULL)
}

UsersData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UsersData.jfields(this)
    invisible(this)
}
UsersData.jnew_0 <- function() { this <- JR.newObject(UsersData.jclass); UsersData.jinit_0(this); this }



