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

#Android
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

TsUtil.jvm_getRecord_2 <- function(this, anyType, recordId) {
        recordStore <- anyType
        data <- NULL
        {
            data <- JR.newArray(0, JR.send(recordStore, "jm_getRecordSize_1", recordId))
            JR.send(recordStore, "jm_getRecord_3", recordId, data, 0)
        }
        return((if (JR.alength(data) < 1) JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY") else data))
}
JR.defineMethod(TsUtil.jclass, "jm_getRecord_2", TsUtil.jvm_getRecord_2)

TsUtil.jvm_compareTo_2 <- function(this, a, b) {
        return(JR.compareTo(a, b))
}
JR.defineMethod(TsUtil.jclass, "jm_compareTo_2", TsUtil.jvm_compareTo_2)

TsUtil.jvm_equalIgnoreCase_2 <- function(this, a, b) {
        return(JR.equalsIgnoreCase(a, b))
}
JR.defineMethod(TsUtil.jclass, "jm_equalIgnoreCase_2", TsUtil.jvm_equalIgnoreCase_2)

TsUtil.jvm_equalsNotstring_2 <- function(this, anyType, object2) {
        return(JR.equals(anyType, object2))
}
JR.defineMethod(TsUtil.jclass, "jm_equalsNotstring_2", TsUtil.jvm_equalsNotstring_2)

TsUtil.jvm_getClassClassLoader_1 <- function(this, anyType) {
        return(JR.send(JR.className(anyType), "jm_getClassLoader_0"))
}
JR.defineMethod(TsUtil.jclass, "jm_getClassClassLoader_1", TsUtil.jvm_getClassClassLoader_1)

TsUtil.jvm_toNumberFromChar_1 <- function(this, value) {
        return(value)
}
JR.defineMethod(TsUtil.jclass, "jm_toNumberFromChar_1", TsUtil.jvm_toNumberFromChar_1)

TsUtil.jvm_toNumber_1 <- function(this, value) {
        return(value)
}
JR.defineMethod(TsUtil.jclass, "jm_toNumber_1", TsUtil.jvm_toNumber_1)

TsUtil.jvm_getByteArray_1 <- function(this, string) {
        return(JR.getBytes(string))
}
JR.defineMethod(TsUtil.jclass, "jm_getByteArray_1", TsUtil.jvm_getByteArray_1)

TsUtil.jvm_isItemListener_1 <- function(this, owner) {
        if (JR.instanceOf(owner, Form.jclass)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TsUtil.jclass, "jm_isItemListener_1", TsUtil.jvm_isItemListener_1)

TsUtil.jvm_gc_0 <- function(this) {
        System.jm_gc_0()
}
JR.defineMethod(TsUtil.jclass, "jm_gc_0", TsUtil.jvm_gc_0)



