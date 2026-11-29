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

EchoResponseTypeTwoData.jclass <- JR.newClass("EchoResponseTypeTwoData", function() JObject.jclass, function() list(),
    list(), FALSE)
EchoResponseTypeTwoData.jcell_NAME <- NULL
EchoResponseTypeTwoData.jclinitDone <- FALSE
EchoResponseTypeTwoData.jclinit <- function() {
    if (!EchoResponseTypeTwoData.jclinitDone) {
        EchoResponseTypeTwoData.jclinitDone <<- TRUE
        EchoResponseTypeTwoData.jcell_NAME <<- "ECHOTYPE2"
    }
    invisible(NULL)
}
EchoResponseTypeTwoData.jstatic_NAME <- function() { EchoResponseTypeTwoData.jclinit(); EchoResponseTypeTwoData.jcell_NAME }
EchoResponseTypeTwoData.jsetstatic_NAME <- function(jvalue) { EchoResponseTypeTwoData.jclinit(); EchoResponseTypeTwoData.jcell_NAME <<- jvalue; invisible(jvalue) }

EchoResponseTypeTwoData.jfields <- function(this) {
    invisible(NULL)
}

EchoResponseTypeTwoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EchoResponseTypeTwoData.jfields(this)
    invisible(this)
}
EchoResponseTypeTwoData.jnew_0 <- function() { this <- JR.newObject(EchoResponseTypeTwoData.jclass); EchoResponseTypeTwoData.jinit_0(this); this }



