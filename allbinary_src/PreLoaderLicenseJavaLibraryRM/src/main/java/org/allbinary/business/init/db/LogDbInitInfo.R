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
# package org.allbinary.business.init.db

LogDbInitInfo.jclass <- JR.newClass("LogDbInitInfo", function() DbInitInfo.jclass, function() list(),
    list(), FALSE)
LogDbInitInfo.jcell_INITFILE <- NULL
LogDbInitInfo.jclinitDone <- FALSE
LogDbInitInfo.jclinit <- function() {
    if (!LogDbInitInfo.jclinitDone) {
        LogDbInitInfo.jclinitDone <<- TRUE
        LogDbInitInfo.jcell_INITFILE <<- "logdbinitdata.dat"
    }
    invisible(NULL)
}
LogDbInitInfo.jstatic_INITFILE <- function() { LogDbInitInfo.jclinit(); LogDbInitInfo.jcell_INITFILE }
LogDbInitInfo.jsetstatic_INITFILE <- function(jvalue) { LogDbInitInfo.jclinit(); LogDbInitInfo.jcell_INITFILE <<- jvalue; invisible(jvalue) }

LogDbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

LogDbInitInfo.jinit_0 <- function(this) {
        DbInitInfo.jinit_2(this, LogDbInitInfo.jstatic_INITFILE(), TRUE)
        LogDbInitInfo.jfields(this)
    invisible(this)
}
LogDbInitInfo.jnew_0 <- function() { this <- JR.newObject(LogDbInitInfo.jclass); LogDbInitInfo.jinit_0(this); this }

LogDbInitInfo.jinit_1 <- function(this, read) {
        DbInitInfo.jinit_2(this, LogDbInitInfo.jstatic_INITFILE(), read)
        LogDbInitInfo.jfields(this)
    invisible(this)
}
LogDbInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(LogDbInitInfo.jclass); LogDbInitInfo.jinit_1(this, jp1); this }



