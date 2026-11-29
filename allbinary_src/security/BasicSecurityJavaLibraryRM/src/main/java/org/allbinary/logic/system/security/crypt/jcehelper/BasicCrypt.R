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
# package org.allbinary.logic.system.security.crypt.jcehelper

BasicCrypt.jclass <- JR.newClass("BasicCrypt", function() JObject.jclass, function() list(CryptInterface.jclass),
    list(byteUtil = NULL, key = NULL), FALSE)
BasicCrypt.jclinitDone <- FALSE
BasicCrypt.jclinit <- function() {
    if (!BasicCrypt.jclinitDone) {
        BasicCrypt.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicCrypt.jfields <- function(this) {
    this$byteUtil <- ByteUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BasicCrypt.jinit_1 <- function(this, keyAsString) {
    JObject.jinit_0(this)
    BasicCrypt.jfields(this)
        key <- JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY")
        jcaught1 <- tryCatch({
            key <- JR.send(TsUtil.jm_getInstance_0(), "jm_getByteArray_1", keyAsString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, "AbCrypt(alg,key)", e)
            } else JR.throw(jcaught1)
        }
        this$key <- key
    invisible(this)
}
BasicCrypt.jnew_1 <- function(jp1) { this <- JR.newObject(BasicCrypt.jclass); BasicCrypt.jinit_1(this, jp1); this }

BasicCrypt.jvm_encrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            return(JR.send(this, "jm_mutilate_1", array))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("Encrypt Failed", this, "encrypt", e)
            return(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicCrypt.jclass, "jm_encrypt_1", BasicCrypt.jvm_encrypt_1)

BasicCrypt.jvm_decrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            return(JR.send(this, "jm_mutilate_1", array))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("decrypt Failed", this, "decrypt", e)
            return(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicCrypt.jclass, "jm_decrypt_1", BasicCrypt.jvm_decrypt_1)

BasicCrypt.jvm_mutilate_1 <- function(this, array) {
        value <- 0
        {
            index <- 0
            while (index < JR.alength(this$key)) {
            value <- JR.aget(this$key, index)
            array <- JR.send(this$byteUtil, "jm_xor_2", array, value)
                index <- JR.i32(index + 1)
            }
        }
        return(array)
}
JR.defineMethod(BasicCrypt.jclass, "jm_mutilate_1", BasicCrypt.jvm_mutilate_1)



