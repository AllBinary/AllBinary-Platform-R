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

AcceptableResponseUtil.jclass <- JR.newClass("AcceptableResponseUtil", function() JObject.jclass, function() list(),
    list(candidateVector = NULL, tagNameVector = NULL), FALSE)
AcceptableResponseUtil.jcell_instance <- NULL
AcceptableResponseUtil.jclinitDone <- FALSE
AcceptableResponseUtil.jclinit <- function() {
    if (!AcceptableResponseUtil.jclinitDone) {
        AcceptableResponseUtil.jclinitDone <<- TRUE
        AcceptableResponseUtil.jcell_instance <<- AcceptableResponseUtil.jnew_0()
        (function() {
        JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", JR.get(AcceptableResponseFactory.jm_getInstance_0(), "HTML"))
        })()
    }
    invisible(NULL)
}
AcceptableResponseUtil.jstatic_instance <- function() { AcceptableResponseUtil.jclinit(); AcceptableResponseUtil.jcell_instance }
AcceptableResponseUtil.jsetstatic_instance <- function(jvalue) { AcceptableResponseUtil.jclinit(); AcceptableResponseUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AcceptableResponseUtil.jfields <- function(this) {
    this$candidateVector <- BasicArrayListD.jnew_0()
    this$tagNameVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
AcceptableResponseUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AcceptableResponseUtil.jfields(this)
    invisible(this)
}
AcceptableResponseUtil.jnew_0 <- function() { this <- JR.newObject(AcceptableResponseUtil.jclass); AcceptableResponseUtil.jinit_0(this); this }

AcceptableResponseUtil.jm_getInstance_0 <- function() {
        return(AcceptableResponseUtil.jstatic_instance())
}

AcceptableResponseUtil.jvm_get_1 <- function(this, index) {
        return(JR.send(this$candidateVector, "jm_get_1", index))
}
JR.defineMethod(AcceptableResponseUtil.jclass, "jm_get_1", AcceptableResponseUtil.jvm_get_1)

AcceptableResponseUtil.jvm_getTagName_1 <- function(this, index) {
        return(JR.send(this$tagNameVector, "jm_get_1", index))
}
JR.defineMethod(AcceptableResponseUtil.jclass, "jm_getTagName_1", AcceptableResponseUtil.jvm_getTagName_1)

AcceptableResponseUtil.jvm_size_0 <- function(this) {
        return(JR.send(this$candidateVector, "jm_size_0"))
}
JR.defineMethod(AcceptableResponseUtil.jclass, "jm_size_0", AcceptableResponseUtil.jvm_size_0)



