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
# package org.allbinary.logic.system.security.crypt.jcehelper

SecretComposite.jclass <- JR.newClass("SecretComposite", function() BaseSecretComposite.jclass, function() list(),
    list(byteUtil = NULL, cipher = NULL, secretKey = NULL, key = NULL), FALSE)
SecretComposite.jclinitDone <- FALSE
SecretComposite.jclinit <- function() {
    if (!SecretComposite.jclinitDone) {
        SecretComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SecretComposite.jfields <- function(this) {
    this$byteUtil <- ByteUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SecretComposite.jinit_3 <- function(this, secretKey, cipher, key) {
    BaseSecretComposite.jinit_0(this)
    SecretComposite.jfields(this)
        this$secretKey <- secretKey
        this$cipher <- cipher
        this$key <- key
    invisible(this)
}
SecretComposite.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SecretComposite.jclass); SecretComposite.jinit_3(this, jp1, jp2, jp3); this }

SecretComposite.jvm_encrypt_1 <- function(this, array) {
        array <- JR.send(this, "jm_mutilate_1", array)
        JR.send(this$cipher, "jm_init_2", Cipher.jstatic_ENCRYPT_MODE(), this$secretKey)
        return(JR.send(this$cipher, "jm_doFinal_1", array))
}
JR.defineMethod(SecretComposite.jclass, "jm_encrypt_1", SecretComposite.jvm_encrypt_1)

SecretComposite.jvm_decrypt_1 <- function(this, array) {
        JR.send(this$cipher, "jm_init_2", Cipher.jstatic_DECRYPT_MODE(), this$secretKey)
        return(JR.send(this, "jm_mutilate_1", JR.send(this$cipher, "jm_doFinal_1", array)))
}
JR.defineMethod(SecretComposite.jclass, "jm_decrypt_1", SecretComposite.jvm_decrypt_1)

SecretComposite.jvm_mutilate_1 <- function(this, array) {
        {
            index <- 0
            while (index < JR.alength(this$key)) {
            value <- JR.aget(this$key, index)
            if (value < 8 && value > 0) {
                array <- JR.send(this$byteUtil, "jm_xorByte_2", array, value)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(array)
}
JR.defineMethod(SecretComposite.jclass, "jm_mutilate_1", SecretComposite.jvm_mutilate_1)



