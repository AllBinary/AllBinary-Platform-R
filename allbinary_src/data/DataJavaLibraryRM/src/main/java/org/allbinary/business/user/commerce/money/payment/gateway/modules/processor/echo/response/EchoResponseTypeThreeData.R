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

EchoResponseTypeThreeData.jclass <- JR.newClass("EchoResponseTypeThreeData", function() JObject.jclass, function() list(),
    list(), FALSE)
EchoResponseTypeThreeData.jcell_NAME <- NULL
EchoResponseTypeThreeData.jclinitDone <- FALSE
EchoResponseTypeThreeData.jclinit <- function() {
    if (!EchoResponseTypeThreeData.jclinitDone) {
        EchoResponseTypeThreeData.jclinitDone <<- TRUE
        EchoResponseTypeThreeData.jcell_NAME <<- "ECHOTYPE3"
    }
    invisible(NULL)
}
EchoResponseTypeThreeData.jstatic_NAME <- function() { EchoResponseTypeThreeData.jclinit(); EchoResponseTypeThreeData.jcell_NAME }
EchoResponseTypeThreeData.jsetstatic_NAME <- function(jvalue) { EchoResponseTypeThreeData.jclinit(); EchoResponseTypeThreeData.jcell_NAME <<- jvalue; invisible(jvalue) }

EchoResponseTypeThreeData.jfields <- function(this) {
    invisible(NULL)
}

EchoResponseTypeThreeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EchoResponseTypeThreeData.jfields(this)
    invisible(this)
}
EchoResponseTypeThreeData.jnew_0 <- function() { this <- JR.newObject(EchoResponseTypeThreeData.jclass); EchoResponseTypeThreeData.jinit_0(this); this }



