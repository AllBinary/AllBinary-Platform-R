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
# package org.allbinary.logic.java.number

LongData.jclass <- JR.newClass("LongData", function() JObject.jclass, function() list(),
    list(), FALSE)
LongData.jcell_MAX_LONG_LENGTH <- 0
LongData.jclinitDone <- FALSE
LongData.jclinit <- function() {
    if (!LongData.jclinitDone) {
        LongData.jclinitDone <<- TRUE
        LongData.jcell_MAX_LONG_LENGTH <<- JR.length(JR.toString(Long.jstatic_MAX_VALUE()))
    }
    invisible(NULL)
}
LongData.jstatic_MAX_LONG_LENGTH <- function() { LongData.jclinit(); LongData.jcell_MAX_LONG_LENGTH }
LongData.jsetstatic_MAX_LONG_LENGTH <- function(jvalue) { LongData.jclinit(); LongData.jcell_MAX_LONG_LENGTH <<- jvalue; invisible(jvalue) }

LongData.jfields <- function(this) {
    invisible(NULL)
}

LongData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LongData.jfields(this)
    invisible(this)
}
LongData.jnew_0 <- function() { this <- JR.newObject(LongData.jclass); LongData.jinit_0(this); this }



