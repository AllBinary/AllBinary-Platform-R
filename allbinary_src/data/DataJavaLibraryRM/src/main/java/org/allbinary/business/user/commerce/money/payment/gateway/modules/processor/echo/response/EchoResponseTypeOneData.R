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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

EchoResponseTypeOneData.jclass <- JR.newClass("EchoResponseTypeOneData", function() JObject.jclass, function() list(),
    list(), FALSE)
EchoResponseTypeOneData.jcell_NAME <- NULL
EchoResponseTypeOneData.jclinitDone <- FALSE
EchoResponseTypeOneData.jclinit <- function() {
    if (!EchoResponseTypeOneData.jclinitDone) {
        EchoResponseTypeOneData.jclinitDone <<- TRUE
        EchoResponseTypeOneData.jcell_NAME <<- "ECHOTYPE1"
    }
    invisible(NULL)
}
EchoResponseTypeOneData.jstatic_NAME <- function() { EchoResponseTypeOneData.jclinit(); EchoResponseTypeOneData.jcell_NAME }
EchoResponseTypeOneData.jsetstatic_NAME <- function(jvalue) { EchoResponseTypeOneData.jclinit(); EchoResponseTypeOneData.jcell_NAME <<- jvalue; invisible(jvalue) }

EchoResponseTypeOneData.jfields <- function(this) {
    invisible(NULL)
}

EchoResponseTypeOneData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EchoResponseTypeOneData.jfields(this)
    invisible(this)
}
EchoResponseTypeOneData.jnew_0 <- function() { this <- JR.newObject(EchoResponseTypeOneData.jclass); EchoResponseTypeOneData.jinit_0(this); this }



