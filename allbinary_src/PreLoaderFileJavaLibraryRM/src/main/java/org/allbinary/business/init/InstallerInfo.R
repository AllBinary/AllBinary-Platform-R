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
# package org.allbinary.business.init

InstallerInfo.jclass <- JR.newClass("InstallerInfo", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
InstallerInfo.jcell_instance <- NULL
InstallerInfo.jcell_INITFILENAME <- NULL
InstallerInfo.jcell_PACKAGE <- NULL
InstallerInfo.jcell_userName <- NULL
InstallerInfo.jcell_password <- NULL
InstallerInfo.jcell_hasRead <- FALSE
InstallerInfo.jclinitDone <- FALSE
InstallerInfo.jclinit <- function() {
    if (!InstallerInfo.jclinitDone) {
        InstallerInfo.jclinitDone <<- TRUE
        InstallerInfo.jcell_instance <<- InstallerInfo.jnew_0()
        InstallerInfo.jcell_INITFILENAME <<- "installerdata.dat"
        InstallerInfo.jcell_PACKAGE <<- JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")
        InstallerInfo.jcell_userName <<- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        InstallerInfo.jcell_password <<- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        InstallerInfo.jcell_hasRead <<- FALSE
    }
    invisible(NULL)
}
InstallerInfo.jstatic_instance <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_instance }
InstallerInfo.jsetstatic_instance <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_instance <<- jvalue; invisible(jvalue) }
InstallerInfo.jstatic_INITFILENAME <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_INITFILENAME }
InstallerInfo.jsetstatic_INITFILENAME <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_INITFILENAME <<- jvalue; invisible(jvalue) }
InstallerInfo.jstatic_PACKAGE <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_PACKAGE }
InstallerInfo.jsetstatic_PACKAGE <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_PACKAGE <<- jvalue; invisible(jvalue) }
InstallerInfo.jstatic_userName <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_userName }
InstallerInfo.jsetstatic_userName <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_userName <<- jvalue; invisible(jvalue) }
InstallerInfo.jstatic_password <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_password }
InstallerInfo.jsetstatic_password <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_password <<- jvalue; invisible(jvalue) }
InstallerInfo.jstatic_hasRead <- function() { InstallerInfo.jclinit(); InstallerInfo.jcell_hasRead }
InstallerInfo.jsetstatic_hasRead <- function(jvalue) { InstallerInfo.jclinit(); InstallerInfo.jcell_hasRead <<- jvalue; invisible(jvalue) }

InstallerInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InstallerInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InstallerInfo.jfields(this)
    invisible(this)
}
InstallerInfo.jnew_0 <- function() { this <- JR.newObject(InstallerInfo.jclass); InstallerInfo.jinit_0(this); this }

InstallerInfo.jvm_write_0 <- function(this) {
        FILEABPATH <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(InstallerInfo.jstatic_PACKAGE())), InstallerInfo.jstatic_INITFILENAME())
        jcaught1 <- tryCatch({
            newFile <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
            JR.send(newFile, "jm_createNewFile_0")
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", newFile)
            cryptedUserName <- JR.send(JR.send(WeakCrypt.jnew_1(1), "jm_encrypt_1", JR.send(this, "jm_getUserName_0")), "jm_getBytes_0")
            cryptedPassword <- JR.send(JR.send(WeakCrypt.jnew_1(2), "jm_encrypt_1", JR.send(this, "jm_getPassword_0")), "jm_getBytes_0")
            JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedUserName))
            JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedPassword))
            InstallerInfo.jsetstatic_hasRead(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", "Failed", this, "write")
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InstallerInfo.jclass, "jm_write_0", InstallerInfo.jvm_write_0)

InstallerInfo.jvm_read_0 <- function(this) {
        FILEABPATH <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(InstallerInfo.jstatic_PACKAGE())), InstallerInfo.jstatic_INITFILENAME())
        jcaught1 <- tryCatch({
            file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
            if (JR.send(file, "jm_isFile_0")) {
                iFile <- AbFileLocalInputStream.jnew_1(file)
                iData <- AbDataInputStream.jnew_1(iFile)
                decryptedUserName <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                decryptedPassword <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                JR.send(this, "jm_setUserName_1", JR.send(WeakCrypt.jnew_1(1), "jm_decrypt_1", decryptedUserName))
                JR.send(this, "jm_setPassword_1", JR.send(WeakCrypt.jnew_1(2), "jm_decrypt_1", decryptedPassword))
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Not a File - Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, "read")
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", "Failed", this, "read")
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InstallerInfo.jclass, "jm_read_0", InstallerInfo.jvm_read_0)

InstallerInfo.jm_setHasRead_1 <- function(value) {
        InstallerInfo.jsetstatic_hasRead(value)
}

InstallerInfo.jvm_setUserName_1 <- function(this, userName) {
        InstallerInfo.jsetstatic_userName(userName)
}
JR.defineMethod(InstallerInfo.jclass, "jm_setUserName_1", InstallerInfo.jvm_setUserName_1)

InstallerInfo.jvm_setPassword_1 <- function(this, password) {
        InstallerInfo.jsetstatic_password(password)
}
JR.defineMethod(InstallerInfo.jclass, "jm_setPassword_1", InstallerInfo.jvm_setPassword_1)

InstallerInfo.jvm_updateIfNeeded_0 <- function(this) {
        if (!InstallerInfo.jstatic_hasRead()) {
            InstallerInfo.jsetstatic_hasRead(TRUE)
            JR.send(this, "jm_read_0")
            if (is.null(InstallerInfo.jstatic_userName()) || is.null(InstallerInfo.jstatic_password())) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Failed", this, "updateIfNeeded")
                }
            }
        }
}
JR.defineMethod(InstallerInfo.jclass, "jm_updateIfNeeded_0", InstallerInfo.jvm_updateIfNeeded_0)

InstallerInfo.jvm_getUserName_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(InstallerInfo.jstatic_userName())
}
JR.defineMethod(InstallerInfo.jclass, "jm_getUserName_0", InstallerInfo.jvm_getUserName_0)

InstallerInfo.jvm_getPassword_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(InstallerInfo.jstatic_password())
}
JR.defineMethod(InstallerInfo.jclass, "jm_getPassword_0", InstallerInfo.jvm_getPassword_0)

InstallerInfo.jvm_isValid_2 <- function(this, userName, password) {
        JR.send(this, "jm_updateIfNeeded_0")
        if (!is.null(InstallerInfo.jstatic_userName()) && JR.compareTo(InstallerInfo.jstatic_userName(), userName) == 0 && !is.null(InstallerInfo.jstatic_password()) && JR.compareTo(InstallerInfo.jstatic_password(), password) == 0) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(InstallerInfo.jclass, "jm_isValid_2", InstallerInfo.jvm_isValid_2)



