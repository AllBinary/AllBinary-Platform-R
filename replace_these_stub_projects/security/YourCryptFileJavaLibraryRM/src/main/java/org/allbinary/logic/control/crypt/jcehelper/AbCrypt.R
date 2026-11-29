# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.control.crypt.jcehelper

AbCrypt.jclass <- JR.newClass("AbCrypt", function() JObject.jclass, function() list(),
    list(), FALSE)
AbCrypt.jclinitDone <- FALSE
AbCrypt.jclinit <- function() {
    if (!AbCrypt.jclinitDone) {
        AbCrypt.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbCrypt.jfields <- function(this) {
    invisible(NULL)
}

AbCrypt.jinit_2 <- function(this, algorithm, key) {
    JObject.jinit_0(this)
    AbCrypt.jfields(this)
    invisible(this)
}
AbCrypt.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbCrypt.jclass); AbCrypt.jinit_2(this, jp1, jp2); this }

AbCrypt.jvm_encrypt_1 <- function(this, array) {
        return(NULL)
}
JR.defineMethod(AbCrypt.jclass, "jm_encrypt_1", AbCrypt.jvm_encrypt_1)

AbCrypt.jvm_decrypt_1 <- function(this, array) {
        return(NULL)
}
JR.defineMethod(AbCrypt.jclass, "jm_decrypt_1", AbCrypt.jvm_decrypt_1)

AbCrypt.jvm_mutilate_1 <- function(this, array) {
        return(NULL)
}
JR.defineMethod(AbCrypt.jclass, "jm_mutilate_1", AbCrypt.jvm_mutilate_1)



