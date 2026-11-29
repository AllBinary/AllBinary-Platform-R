# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary

#TempBase
TsUtil.jclass <- JR.newClass("TsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
TsUtil.jcell_instance <- NULL
TsUtil.jclinitDone <- FALSE
TsUtil.jclinit <- function() {
    if (!TsUtil.jclinitDone) {
        TsUtil.jclinitDone <<- TRUE
        TsUtil.jcell_instance <<- TsUtil.jnew_0()
    }
    invisible(NULL)
}
TsUtil.jstatic_instance <- function() { TsUtil.jclinit(); TsUtil.jcell_instance }
TsUtil.jsetstatic_instance <- function(jvalue) { TsUtil.jclinit(); TsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TsUtil.jfields <- function(this) {
    invisible(NULL)
}
TsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TsUtil.jfields(this)
    invisible(this)
}
TsUtil.jnew_0 <- function() { this <- JR.newObject(TsUtil.jclass); TsUtil.jinit_0(this); this }

TsUtil.jm_getInstance_0 <- function() {
        return(TsUtil.jstatic_instance())
}

TsUtil.jvm_longBitsToDouble_1 <- function(this, bits) {
        return(Double.jm_longBitsToDouble_1(bits))
}
JR.defineMethod(TsUtil.jclass, "jm_longBitsToDouble_1", TsUtil.jvm_longBitsToDouble_1)

TsUtil.jvm_intBitsToFloat_1 <- function(this, bits) {
        return(Float.jm_intBitsToFloat_1(bits))
}
JR.defineMethod(TsUtil.jclass, "jm_intBitsToFloat_1", TsUtil.jvm_intBitsToFloat_1)

TsUtil.jvm_hashCode_1 <- function(this, anyType) {
        return(JR.hashCodeOf(anyType))
}
JR.defineMethod(TsUtil.jclass, "jm_hashCode_1", TsUtil.jvm_hashCode_1)

TsUtil.jvm_waitFor_2 <- function(this, any, timeoutMillis) {
        anyType <- any
        JR.send(anyType, "jm_wait_1", timeoutMillis)
}
JR.defineMethod(TsUtil.jclass, "jm_waitFor_2", TsUtil.jvm_waitFor_2)

TsUtil.jvm_compareTo_2 <- function(this, a, b) {
        return(JR.compareTo(a, b))
}
JR.defineMethod(TsUtil.jclass, "jm_compareTo_2", TsUtil.jvm_compareTo_2)



