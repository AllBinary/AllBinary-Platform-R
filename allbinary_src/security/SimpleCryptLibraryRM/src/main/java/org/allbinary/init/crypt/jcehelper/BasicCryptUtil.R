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
# package org.allbinary.init.crypt.jcehelper

BasicCryptUtil.jclass <- JR.newClass("BasicCryptUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, tsUtil = NULL, XML_START = NULL), FALSE)
BasicCryptUtil.jcell_instance <- NULL
BasicCryptUtil.jclinitDone <- FALSE
BasicCryptUtil.jclinit <- function() {
    if (!BasicCryptUtil.jclinitDone) {
        BasicCryptUtil.jclinitDone <<- TRUE
        BasicCryptUtil.jcell_instance <<- BasicCryptUtil.jnew_0()
    }
    invisible(NULL)
}
BasicCryptUtil.jstatic_instance <- function() { BasicCryptUtil.jclinit(); BasicCryptUtil.jcell_instance }
BasicCryptUtil.jsetstatic_instance <- function(jvalue) { BasicCryptUtil.jclinit(); BasicCryptUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicCryptUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$XML_START <- "<?xml"
    invisible(NULL)
}
BasicCryptUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicCryptUtil.jfields(this)
    invisible(this)
}
BasicCryptUtil.jnew_0 <- function() { this <- JR.newObject(BasicCryptUtil.jclass); BasicCryptUtil.jinit_0(this); this }

BasicCryptUtil.jm_getInstance_0 <- function() {
        return(BasicCryptUtil.jstatic_instance())
}

BasicCryptUtil.jvm_getDecryptedInputStream_2 <- function(this, inputStream, cryptInterface) {
        buffer <- ByteArrayOutputStream.jnew_0()
        ch <- 0
        while (TRUE) {
            ch <- JR.send(inputStream, "jm_read_0")
            if (ch == JR.i32(-1)) {
                break
            }
            JR.send(buffer, "jm_write_1", ch)
        }
        decrypted <- JR.send(cryptInterface, "jm_decrypt_1", JR.send(buffer, "jm_toByteArray_0"))
        decryptedString <- JR.newString(decrypted)
        index <- JR.indexOf(decryptedString, this$XML_START)
        if (index > 0) {
            decryptedString <- JR.substring(decryptedString, index)
        }
        return(ByteArrayInputStream.jnew_1(JR.send(this$tsUtil, "jm_getByteArray_1", decryptedString)))
}
JR.defineMethod(BasicCryptUtil.jclass, "jm_getDecryptedInputStream_2", BasicCryptUtil.jvm_getDecryptedInputStream_2)



