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

AbCrypt.jclass <- JR.newClass("AbCrypt", function() JObject.jclass, function() list(CryptInterface.jclass),
    list(tsUtil = NULL, secretComposite = NULL, algorithm = NULL), FALSE)
AbCrypt.jclinitDone <- FALSE
AbCrypt.jclinit <- function() {
    if (!AbCrypt.jclinitDone) {
        AbCrypt.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbCrypt.jfields <- function(this) {
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$secretComposite <- BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE()
    invisible(NULL)
    invisible(NULL)
}

AbCrypt.jinit_1 <- function(this, algorithm) {
    JObject.jinit_0(this)
    AbCrypt.jfields(this)
        this$algorithm <- algorithm
    invisible(this)
}
AbCrypt.jnew_1 <- function(jp1) { this <- JR.newObject(AbCrypt.jclass); AbCrypt.jinit_1(this, jp1); this }

AbCrypt.jvm_init_1 <- function(this, keyAsString) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            jcaught2 <- tryCatch({
                Security.jm_addProvider_1(BouncyCastleProvider.jnew_0())
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e <- jcaught2
                PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "INIT"), e)
                } else JR.throw(jcaught2)
            }
            key <- JR.send(this$tsUtil, "jm_getByteArray_1", keyAsString)
            keySpec <- JR.send(KeySpecFactory.jm_getInstance_0(), "jm_getInstance_2", this$algorithm, key)
            keyFactory <- SecretKeyFactory.jm_getInstance_1(this$algorithm)
            secretKey <- JR.send(keyFactory, "jm_generateSecret_1", keySpec)
            cipher <- Cipher.jm_getInstance_1(this$algorithm)
            this$secretComposite <- SecretComposite.jnew_3(secretKey, cipher, key)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("init Failed", this, JR.get(commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbCrypt.jclass, "jm_init_1", AbCrypt.jvm_init_1)

AbCrypt.jvm_encrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            return(JR.send(this$secretComposite, "jm_encrypt_1", array))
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
JR.defineMethod(AbCrypt.jclass, "jm_encrypt_1", AbCrypt.jvm_encrypt_1)

AbCrypt.jvm_decrypt_1 <- function(this, array) {
        jcaught1 <- tryCatch({
            return(JR.send(this$secretComposite, "jm_decrypt_1", array))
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
JR.defineMethod(AbCrypt.jclass, "jm_decrypt_1", AbCrypt.jvm_decrypt_1)



