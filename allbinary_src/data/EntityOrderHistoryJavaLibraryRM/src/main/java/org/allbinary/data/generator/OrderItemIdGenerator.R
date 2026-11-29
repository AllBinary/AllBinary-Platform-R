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

OrderItemIdGenerator.jclass <- JR.newClass("OrderItemIdGenerator", function() UniqueIdGenerator.jclass, function() list(),
    list(IDFILE = NULL), FALSE)
OrderItemIdGenerator.jclinitDone <- FALSE
OrderItemIdGenerator.jclinit <- function() {
    if (!OrderItemIdGenerator.jclinitDone) {
        OrderItemIdGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderItemIdGenerator.jfields <- function(this) {
    this$IDFILE <- "orderitemId.unq"
    invisible(NULL)
}

OrderItemIdGenerator.jinit_0 <- function(this) {
    UniqueIdGenerator.jinit_0(this)
    OrderItemIdGenerator.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", this$IDFILE)
        JR.send(stringBuffer, "jm_append_1", UniqueIdGenerator.jstatic_EXT())
        JR.sendSuper(OrderItemIdGenerator.jclass, this, "jm_setFile_2", JR.toString(stringBuffer), this$IDFILE)
    invisible(this)
}
OrderItemIdGenerator.jnew_0 <- function() { this <- JR.newObject(OrderItemIdGenerator.jclass); OrderItemIdGenerator.jinit_0(this); this }



