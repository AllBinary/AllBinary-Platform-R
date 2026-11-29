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

AbBasicCrypt.jclass <- JR.newClass("AbBasicCrypt", function() JObject.jclass, function() list(CryptInterface.jclass),
    list(cipher = NULL, secretKey = NULL, algorithm = NULL, key = NULL), FALSE)
AbBasicCrypt.jclinitDone <- FALSE
AbBasicCrypt.jclinit <- function() {
    if (!AbBasicCrypt.jclinitDone) {
        AbBasicCrypt.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbBasicCrypt.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbBasicCrypt.jinit_2 <- function(this, algorithm, key) {
    JObject.jinit_0(this)
    AbBasicCrypt.jfields(this)
        jcaught1 <- tryCatch({
            this$algorithm <- algorithm
            this$key <- JR.getBytes(key)
            JR.send(this, "jm_init_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, "AbCrypt(alg,key)", e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
AbBasicCrypt.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbBasicCrypt.jclass); AbBasicCrypt.jinit_2(this, jp1, jp2); this }

AbBasicCrypt.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            sunJce <- SunJCE.jnew_0()
            Security.jm_addProvider_1(sunJce)
            keySpec <- JR.send(KeySpecFactory.jm_getInstance_0(), "jm_getInstance_2", this$algorithm, this$key)
            keyFactory <- SecretKeyFactory.jm_getInstance_1(this$algorithm)
            this$secretKey <- JR.send(keyFactory, "jm_generateSecret_1", keySpec)
            this$cipher <- Cipher.jm_getInstance_1(this$algorithm)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4("init Failed", this, JR.get(commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbBasicCrypt.jclass, "jm_init_0", AbBasicCrypt.jvm_init_0)

AbBasicCrypt.jvm_encrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            JR.send(this$cipher, "jm_init_2", Cipher.jstatic_ENCRYPT_MODE(), this$secretKey)
            ivArray <- JR.send(this$secretKey, "jm_getEncoded_0")
            encrypted <- JR.send(this$cipher, "jm_doFinal_1", array)
            result <- JR.newArray(0, JR.i32(JR.alength(ivArray) + JR.alength(encrypted)))
            PreLogUtil.jm_put_3(JR.concat("ivArray Length: ", JR.str(JR.alength(ivArray))), this, "encrypt")
            {
                index <- 0
                while (index < JR.alength(ivArray)) {
                JR.aset(result, index, JR.aget(ivArray, index))
                    index <- JR.i32(index + 1)
                }
            }
            {
                index <- 0
                while (index < JR.alength(encrypted)) {
                JR.aset(result, JR.i32(index + JR.alength(ivArray)), JR.aget(encrypted, index))
                    index <- JR.i32(index + 1)
                }
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("Encrypt Failed", this, "encrypt", e)
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbBasicCrypt.jclass, "jm_encrypt_1", AbBasicCrypt.jvm_encrypt_1)

AbBasicCrypt.jvm_decrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            JR.send(this$cipher, "jm_init_2", Cipher.jstatic_DECRYPT_MODE(), this$secretKey)
            ivArray <- JR.newArray(0, 8)
            {
                index <- 0
                while (index < 8) {
                JR.aset(ivArray, index, JR.aget(array, index))
                    index <- JR.i32(index + 1)
                }
            }
            PreLogUtil.jm_put_3(JR.concat("ivArray Length: ", JR.str(JR.alength(ivArray))), this, "encrypt")
            result <- JR.newArray(0, JR.i32(JR.alength(array) - JR.alength(ivArray)))
            {
                index <- JR.alength(ivArray)
                while (index < JR.alength(array)) {
                JR.aset(result, JR.i32(index - JR.alength(ivArray)), JR.aget(array, index))
                    index <- JR.i32(index + 1)
                }
            }
            decrypted <- JR.send(this$cipher, "jm_doFinal_1", result)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("decrypt Failed", this, "decrypt", e)
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbBasicCrypt.jclass, "jm_decrypt_1", AbBasicCrypt.jvm_decrypt_1)



