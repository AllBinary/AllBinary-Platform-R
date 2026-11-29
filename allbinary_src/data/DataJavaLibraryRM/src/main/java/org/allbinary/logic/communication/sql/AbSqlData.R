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
# package org.allbinary.logic.communication.sql

AbSqlData.jclass <- JR.newClass("AbSqlData", function() JObject.jclass, function() list(),
    list(), FALSE)
AbSqlData.jcell_ANYSINGLECHARACTERMATCH <- NULL
AbSqlData.jcell_ANYMULTICHARACTERMATCH <- NULL
AbSqlData.jcell_MAXNUM <- 0
AbSqlData.jcell_MINSTRING <- 0
AbSqlData.jcell_MAXSTRING <- 0
AbSqlData.jcell_MAXBLOB <- 0
AbSqlData.jclinitDone <- FALSE
AbSqlData.jclinit <- function() {
    if (!AbSqlData.jclinitDone) {
        AbSqlData.jclinitDone <<- TRUE
        AbSqlData.jcell_ANYSINGLECHARACTERMATCH <<- "_"
        AbSqlData.jcell_ANYMULTICHARACTERMATCH <<- "%"
        AbSqlData.jcell_MAXNUM <<- 19
        AbSqlData.jcell_MINSTRING <<- 1
        AbSqlData.jcell_MAXSTRING <<- 255
        AbSqlData.jcell_MAXBLOB <<- 32000
    }
    invisible(NULL)
}
AbSqlData.jstatic_ANYSINGLECHARACTERMATCH <- function() { AbSqlData.jclinit(); AbSqlData.jcell_ANYSINGLECHARACTERMATCH }
AbSqlData.jsetstatic_ANYSINGLECHARACTERMATCH <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_ANYSINGLECHARACTERMATCH <<- jvalue; invisible(jvalue) }
AbSqlData.jstatic_ANYMULTICHARACTERMATCH <- function() { AbSqlData.jclinit(); AbSqlData.jcell_ANYMULTICHARACTERMATCH }
AbSqlData.jsetstatic_ANYMULTICHARACTERMATCH <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_ANYMULTICHARACTERMATCH <<- jvalue; invisible(jvalue) }
AbSqlData.jstatic_MAXNUM <- function() { AbSqlData.jclinit(); AbSqlData.jcell_MAXNUM }
AbSqlData.jsetstatic_MAXNUM <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_MAXNUM <<- jvalue; invisible(jvalue) }
AbSqlData.jstatic_MINSTRING <- function() { AbSqlData.jclinit(); AbSqlData.jcell_MINSTRING }
AbSqlData.jsetstatic_MINSTRING <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_MINSTRING <<- jvalue; invisible(jvalue) }
AbSqlData.jstatic_MAXSTRING <- function() { AbSqlData.jclinit(); AbSqlData.jcell_MAXSTRING }
AbSqlData.jsetstatic_MAXSTRING <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_MAXSTRING <<- jvalue; invisible(jvalue) }
AbSqlData.jstatic_MAXBLOB <- function() { AbSqlData.jclinit(); AbSqlData.jcell_MAXBLOB }
AbSqlData.jsetstatic_MAXBLOB <- function(jvalue) { AbSqlData.jclinit(); AbSqlData.jcell_MAXBLOB <<- jvalue; invisible(jvalue) }

AbSqlData.jfields <- function(this) {
    invisible(NULL)
}

AbSqlData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbSqlData.jfields(this)
    invisible(this)
}
AbSqlData.jnew_0 <- function() { this <- JR.newObject(AbSqlData.jclass); AbSqlData.jinit_0(this); this }



