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
# package org.allbinary.logic.system.security

AbCryptUtil.jclass <- JR.newClass("AbCryptUtil", function() JObject.jclass, function() list(),
    list(streamUtil = NULL), FALSE)
AbCryptUtil.jcell_instance <- NULL
AbCryptUtil.jclinitDone <- FALSE
AbCryptUtil.jclinit <- function() {
    if (!AbCryptUtil.jclinitDone) {
        AbCryptUtil.jclinitDone <<- TRUE
        AbCryptUtil.jcell_instance <<- AbCryptUtil.jnew_0()
    }
    invisible(NULL)
}
AbCryptUtil.jstatic_instance <- function() { AbCryptUtil.jclinit(); AbCryptUtil.jcell_instance }
AbCryptUtil.jsetstatic_instance <- function(jvalue) { AbCryptUtil.jclinit(); AbCryptUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AbCryptUtil.jfields <- function(this) {
    this$streamUtil <- StreamUtil.jm_getInstance_0()
    invisible(NULL)
}

AbCryptUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbCryptUtil.jfields(this)
    invisible(this)
}
AbCryptUtil.jnew_0 <- function() { this <- JR.newObject(AbCryptUtil.jclass); AbCryptUtil.jinit_0(this); this }

AbCryptUtil.jm_getInstance_0 <- function() {
        return(AbCryptUtil.jstatic_instance())
}

AbCryptUtil.jvm_decrypt_2 <- function(this, inputStream, key) {
        outputStream <- NULL
        tryCatch({
            {
            outputStream <- JR.send(this$streamUtil, "jm_get_3", inputStream, ByteArrayOutputStream.jnew_0(), JR.newArray(0, 16384))
            abCrypt <- AbCrypt.jnew_1(JR.get(KeySpecFactory.jm_getInstance_0(), "DESEDE"))
            JR.send(abCrypt, "jm_init_1", key)
            return(JR.send(abCrypt, "jm_decrypt_1", JR.send(outputStream, "jm_toByteArray_0")))
        }
        }, finally = {
            JR.send(this$streamUtil, "jm_close_1", outputStream)
            JR.send(this$streamUtil, "jm_close_1", inputStream)
        })
}
JR.defineMethod(AbCryptUtil.jclass, "jm_decrypt_2", AbCryptUtil.jvm_decrypt_2)



