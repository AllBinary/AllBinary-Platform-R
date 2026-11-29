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

HistoryDbInitInfo.jclass <- JR.newClass("HistoryDbInitInfo", function() DbInitInfo.jclass, function() list(),
    list(), FALSE)
HistoryDbInitInfo.jcell_INITFILE <- NULL
HistoryDbInitInfo.jclinitDone <- FALSE
HistoryDbInitInfo.jclinit <- function() {
    if (!HistoryDbInitInfo.jclinitDone) {
        HistoryDbInitInfo.jclinitDone <<- TRUE
        HistoryDbInitInfo.jcell_INITFILE <<- "historydbinitdata.dat"
    }
    invisible(NULL)
}
HistoryDbInitInfo.jstatic_INITFILE <- function() { HistoryDbInitInfo.jclinit(); HistoryDbInitInfo.jcell_INITFILE }
HistoryDbInitInfo.jsetstatic_INITFILE <- function(jvalue) { HistoryDbInitInfo.jclinit(); HistoryDbInitInfo.jcell_INITFILE <<- jvalue; invisible(jvalue) }

HistoryDbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

HistoryDbInitInfo.jinit_0 <- function(this) {
        DbInitInfo.jinit_2(this, HistoryDbInitInfo.jstatic_INITFILE(), TRUE)
        HistoryDbInitInfo.jfields(this)
    invisible(this)
}
HistoryDbInitInfo.jnew_0 <- function() { this <- JR.newObject(HistoryDbInitInfo.jclass); HistoryDbInitInfo.jinit_0(this); this }

HistoryDbInitInfo.jinit_1 <- function(this, read) {
        DbInitInfo.jinit_2(this, HistoryDbInitInfo.jstatic_INITFILE(), read)
        HistoryDbInitInfo.jfields(this)
    invisible(this)
}
HistoryDbInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(HistoryDbInitInfo.jclass); HistoryDbInitInfo.jinit_1(this, jp1); this }



