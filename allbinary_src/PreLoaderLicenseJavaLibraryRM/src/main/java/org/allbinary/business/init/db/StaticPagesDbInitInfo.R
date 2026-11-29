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

StaticPagesDbInitInfo.jclass <- JR.newClass("StaticPagesDbInitInfo", function() DbInitInfo.jclass, function() list(),
    list(), FALSE)
StaticPagesDbInitInfo.jcell_INITFILE <- NULL
StaticPagesDbInitInfo.jclinitDone <- FALSE
StaticPagesDbInitInfo.jclinit <- function() {
    if (!StaticPagesDbInitInfo.jclinitDone) {
        StaticPagesDbInitInfo.jclinitDone <<- TRUE
        StaticPagesDbInitInfo.jcell_INITFILE <<- "staticpagesbinitdata.dat"
    }
    invisible(NULL)
}
StaticPagesDbInitInfo.jstatic_INITFILE <- function() { StaticPagesDbInitInfo.jclinit(); StaticPagesDbInitInfo.jcell_INITFILE }
StaticPagesDbInitInfo.jsetstatic_INITFILE <- function(jvalue) { StaticPagesDbInitInfo.jclinit(); StaticPagesDbInitInfo.jcell_INITFILE <<- jvalue; invisible(jvalue) }

StaticPagesDbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

StaticPagesDbInitInfo.jinit_0 <- function(this) {
        DbInitInfo.jinit_2(this, StaticPagesDbInitInfo.jstatic_INITFILE(), TRUE)
        StaticPagesDbInitInfo.jfields(this)
    invisible(this)
}
StaticPagesDbInitInfo.jnew_0 <- function() { this <- JR.newObject(StaticPagesDbInitInfo.jclass); StaticPagesDbInitInfo.jinit_0(this); this }

StaticPagesDbInitInfo.jinit_1 <- function(this, read) {
        DbInitInfo.jinit_2(this, StaticPagesDbInitInfo.jstatic_INITFILE(), read)
        StaticPagesDbInitInfo.jfields(this)
    invisible(this)
}
StaticPagesDbInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(StaticPagesDbInitInfo.jclass); StaticPagesDbInitInfo.jinit_1(this, jp1); this }



