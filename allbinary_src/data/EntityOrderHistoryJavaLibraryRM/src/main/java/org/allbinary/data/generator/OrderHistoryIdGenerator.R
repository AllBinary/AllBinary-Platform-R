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

OrderHistoryIdGenerator.jclass <- JR.newClass("OrderHistoryIdGenerator", function() UniqueIdGenerator.jclass, function() list(),
    list(IDFILE = NULL), FALSE)
OrderHistoryIdGenerator.jclinitDone <- FALSE
OrderHistoryIdGenerator.jclinit <- function() {
    if (!OrderHistoryIdGenerator.jclinitDone) {
        OrderHistoryIdGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryIdGenerator.jfields <- function(this) {
    this$IDFILE <- "orderhistoryId"
    invisible(NULL)
}

OrderHistoryIdGenerator.jinit_0 <- function(this) {
    UniqueIdGenerator.jinit_0(this)
    OrderHistoryIdGenerator.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", this$IDFILE)
        JR.send(stringBuffer, "jm_append_1", UniqueIdGenerator.jstatic_EXT())
        JR.sendSuper(OrderHistoryIdGenerator.jclass, this, "jm_setFile_2", JR.toString(stringBuffer), this$IDFILE)
    invisible(this)
}
OrderHistoryIdGenerator.jnew_0 <- function() { this <- JR.newObject(OrderHistoryIdGenerator.jclass); OrderHistoryIdGenerator.jinit_0(this); this }



