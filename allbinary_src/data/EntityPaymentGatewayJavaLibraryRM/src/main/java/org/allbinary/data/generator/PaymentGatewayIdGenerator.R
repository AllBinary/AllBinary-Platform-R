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

PaymentGatewayIdGenerator.jclass <- JR.newClass("PaymentGatewayIdGenerator", function() UniqueIdGenerator.jclass, function() list(),
    list(IDFILE = NULL), FALSE)
PaymentGatewayIdGenerator.jclinitDone <- FALSE
PaymentGatewayIdGenerator.jclinit <- function() {
    if (!PaymentGatewayIdGenerator.jclinitDone) {
        PaymentGatewayIdGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayIdGenerator.jfields <- function(this) {
    this$IDFILE <- "paymentgatewayId"
    invisible(NULL)
}

PaymentGatewayIdGenerator.jinit_0 <- function(this) {
    UniqueIdGenerator.jinit_0(this)
    PaymentGatewayIdGenerator.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", this$IDFILE)
        JR.send(stringBuffer, "jm_append_1", UniqueIdGenerator.jstatic_EXT())
        JR.sendSuper(PaymentGatewayIdGenerator.jclass, this, "jm_setFile_2", JR.toString(stringBuffer), this$IDFILE)
    invisible(this)
}
PaymentGatewayIdGenerator.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayIdGenerator.jclass); PaymentGatewayIdGenerator.jinit_0(this); this }



