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
# package org.allbinary.logic.communication.http

AcceptableResponse.jclass <- JR.newClass("AcceptableResponse", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
AcceptableResponse.jclinitDone <- FALSE
AcceptableResponse.jclinit <- function() {
    if (!AcceptableResponse.jclinitDone) {
        AcceptableResponse.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AcceptableResponse.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

AcceptableResponse.jinit_3 <- function(this, candidate, tagName, index) {
    JObject.jinit_0(this)
    AcceptableResponse.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", tagName, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        acceptableResponseUtil <- AcceptableResponseUtil.jm_getInstance_0()
        JR.send(JR.get(acceptableResponseUtil, "candidateVector"), "jm_addAt_2", index, candidate)
        JR.send(JR.get(acceptableResponseUtil, "tagNameVector"), "jm_addAt_2", index, tagName)
    invisible(this)
}
AcceptableResponse.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AcceptableResponse.jclass); AcceptableResponse.jinit_3(this, jp1, jp2, jp3); this }



