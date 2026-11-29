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

BaseSecretComposite.jclass <- JR.newClass("BaseSecretComposite", function() JObject.jclass, function() list(),
    list(), FALSE)
BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE <- NULL
BaseSecretComposite.jclinitDone <- FALSE
BaseSecretComposite.jclinit <- function() {
    if (!BaseSecretComposite.jclinitDone) {
        BaseSecretComposite.jclinitDone <<- TRUE
        BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE <<- BaseSecretComposite.jnew_0()
    }
    invisible(NULL)
}
BaseSecretComposite.jstatic_NULL_SECRET_COMPOSITE <- function() { BaseSecretComposite.jclinit(); BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE }
BaseSecretComposite.jsetstatic_NULL_SECRET_COMPOSITE <- function(jvalue) { BaseSecretComposite.jclinit(); BaseSecretComposite.jcell_NULL_SECRET_COMPOSITE <<- jvalue; invisible(jvalue) }

BaseSecretComposite.jfields <- function(this) {
    invisible(NULL)
}
BaseSecretComposite.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseSecretComposite.jfields(this)
    invisible(this)
}
BaseSecretComposite.jnew_0 <- function() { this <- JR.newObject(BaseSecretComposite.jclass); BaseSecretComposite.jinit_0(this); this }

BaseSecretComposite.jvm_encrypt_1 <- function(this, array) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY"))
}
JR.defineMethod(BaseSecretComposite.jclass, "jm_encrypt_1", BaseSecretComposite.jvm_encrypt_1)

BaseSecretComposite.jvm_decrypt_1 <- function(this, array) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY"))
}
JR.defineMethod(BaseSecretComposite.jclass, "jm_decrypt_1", BaseSecretComposite.jvm_decrypt_1)



