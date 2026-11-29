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
# package org.allbinary.data.generator

QuoteRequestIdGenerator.jclass <- JR.newClass("QuoteRequestIdGenerator", function() UniqueIdGenerator.jclass, function() list(),
    list(IDFILE = NULL), FALSE)
QuoteRequestIdGenerator.jclinitDone <- FALSE
QuoteRequestIdGenerator.jclinit <- function() {
    if (!QuoteRequestIdGenerator.jclinitDone) {
        QuoteRequestIdGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteRequestIdGenerator.jfields <- function(this) {
    this$IDFILE <- "quoterequestId"
    invisible(NULL)
}

QuoteRequestIdGenerator.jinit_0 <- function(this) {
    UniqueIdGenerator.jinit_0(this)
    QuoteRequestIdGenerator.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", this$IDFILE)
        JR.send(stringBuffer, "jm_append_1", UniqueIdGenerator.jstatic_EXT())
        JR.sendSuper(QuoteRequestIdGenerator.jclass, this, "jm_setFile_2", JR.toString(stringBuffer), this$IDFILE)
    invisible(this)
}
QuoteRequestIdGenerator.jnew_0 <- function() { this <- JR.newObject(QuoteRequestIdGenerator.jclass); QuoteRequestIdGenerator.jinit_0(this); this }



