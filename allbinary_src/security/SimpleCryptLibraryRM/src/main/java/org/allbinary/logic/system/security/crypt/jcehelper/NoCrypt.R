# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

NoCrypt.jclass <- JR.newClass("NoCrypt", function() JObject.jclass, function() list(CryptInterface.jclass),
    list(), FALSE)
NoCrypt.jclinitDone <- FALSE
NoCrypt.jclinit <- function() {
    if (!NoCrypt.jclinitDone) {
        NoCrypt.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoCrypt.jfields <- function(this) {
    invisible(NULL)
}
NoCrypt.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoCrypt.jfields(this)
    invisible(this)
}
NoCrypt.jnew_0 <- function() { this <- JR.newObject(NoCrypt.jclass); NoCrypt.jinit_0(this); this }

NoCrypt.jvm_encrypt_1 <- function(this, array) {
        return(array)
}
JR.defineMethod(NoCrypt.jclass, "jm_encrypt_1", NoCrypt.jvm_encrypt_1)

NoCrypt.jvm_decrypt_1 <- function(this, array) {
        return(array)
}
JR.defineMethod(NoCrypt.jclass, "jm_decrypt_1", NoCrypt.jvm_decrypt_1)



