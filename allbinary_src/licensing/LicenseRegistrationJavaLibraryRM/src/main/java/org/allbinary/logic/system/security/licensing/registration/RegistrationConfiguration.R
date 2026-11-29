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
# package org.allbinary.logic.system.security.licensing.registration

RegistrationConfiguration.jclass <- JR.newClass("RegistrationConfiguration", function() JObject.jclass, function() list(),
    list(logUtil = NULL, registrationCode = NULL, NAME = NULL, FILE = NULL), FALSE)
RegistrationConfiguration.jcell_SINGLETON <- NULL
RegistrationConfiguration.jclinitDone <- FALSE
RegistrationConfiguration.jclinit <- function() {
    if (!RegistrationConfiguration.jclinitDone) {
        RegistrationConfiguration.jclinitDone <<- TRUE
        RegistrationConfiguration.jcell_SINGLETON <<- RegistrationConfiguration.jnew_0()
    }
    invisible(NULL)
}
RegistrationConfiguration.jstatic_SINGLETON <- function() { RegistrationConfiguration.jclinit(); RegistrationConfiguration.jcell_SINGLETON }
RegistrationConfiguration.jsetstatic_SINGLETON <- function(jvalue) { RegistrationConfiguration.jclinit(); RegistrationConfiguration.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RegistrationConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$registrationCode <- "No Registration Code"
    this$NAME <- "registrationid"
    this$FILE <- "Registration.dat"
    invisible(NULL)
}

RegistrationConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RegistrationConfiguration.jfields(this)
        jcaught1 <- tryCatch({
            if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", this$FILE)) {
                JR.send(this, "jm_read_0")
            } else {
                JR.send(this, "jm_write_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
RegistrationConfiguration.jnew_0 <- function() { this <- JR.newObject(RegistrationConfiguration.jclass); RegistrationConfiguration.jinit_0(this); this }

RegistrationConfiguration.jm_getInstance_0 <- function() {
        return(RegistrationConfiguration.jstatic_SINGLETON())
}

RegistrationConfiguration.jvm_read_0 <- function(this) {
        fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
        fileInputStream <- JR.send(fileInputStreamFactory, "jm_getFileInputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
        dataInputStream <- DataInputStream.jnew_1(fileInputStream)
        JR.send(this, "jm_setRegistrationCode_1", JR.send(dataInputStream, "jm_readUTF_0"))
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Read Configuration: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, "read")
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_read_0", RegistrationConfiguration.jvm_read_0)

RegistrationConfiguration.jvm_write_0 <- function(this) {
        dataOutputStream <- NULL
        tryCatch({
            {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Write Configuration: "), "jm_append_1", JR.send(this, "jm_toString_0"))), this, "write")
            fileInputStreamFactory <- FileStreamFactory.jm_getInstance_0()
            fileOutputStream <- JR.send(fileInputStreamFactory, "jm_getFileOutputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$FILE)
            dataOutputStream <- AbDataOutputStream.jnew_1(fileOutputStream)
            JR.send(dataOutputStream, "jm_writeUTF_1", JR.send(this, "jm_getRegistrationCode_0"))
            JR.send(dataOutputStream, "jm_flush_0")
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", dataOutputStream)
        })
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_write_0", RegistrationConfiguration.jvm_write_0)

RegistrationConfiguration.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Registration Code: "), "jm_append_1", JR.send(this, "jm_getRegistrationCode_0"))))
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_toString_0", RegistrationConfiguration.jvm_toString_0)

RegistrationConfiguration.jvm_setRegistrationCode_1 <- function(this, registrationCode) {
        this$registrationCode <- registrationCode
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_setRegistrationCode_1", RegistrationConfiguration.jvm_setRegistrationCode_1)

RegistrationConfiguration.jvm_getRegistrationCode_0 <- function(this) {
        return(this$registrationCode)
}
JR.defineMethod(RegistrationConfiguration.jclass, "jm_getRegistrationCode_0", RegistrationConfiguration.jvm_getRegistrationCode_0)



