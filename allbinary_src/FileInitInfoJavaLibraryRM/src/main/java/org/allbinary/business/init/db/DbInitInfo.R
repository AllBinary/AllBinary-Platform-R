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
# package org.allbinary.business.init.db

DbInitInfo.jclass <- JR.newClass("DbInitInfo", function() DbConnectionInfo.jclass, function() list(),
    list(commonStrings = NULL, directory = NULL, httpData = NULL, GET_URL = NULL, PACKAGE = NULL, initFileName = NULL, hasRead = FALSE), FALSE)
DbInitInfo.jclinitDone <- FALSE
DbInitInfo.jclinit <- function() {
    if (!DbInitInfo.jclinitDone) {
        DbInitInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DbInitInfo.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    this$httpData <- HttpData.jm_getInstance_0()
    this$GET_URL <- "getUrl"
    this$PACKAGE <- JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "DBINITPATH")
    invisible(NULL)
    this$hasRead <- FALSE
    invisible(NULL)
}

DbInitInfo.jinit_2 <- function(this, initFileName, read) {
        DbConnectionInfo.jinit_0(this)
        DbInitInfo.jfields(this)
        this$initFileName <- initFileName
        if (read) {
            JR.send(this, "jm_updateIfNeeded_0")
        } else {
            JR.send(this, "jm_setHasRead_1", TRUE)
        }
    invisible(this)
}
DbInitInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DbInitInfo.jclass); DbInitInfo.jinit_2(this, jp1, jp2); this }

DbInitInfo.jvm_getUrl_0 <- function(this) {
        url <- JR.sendSuper(DbInitInfo.jclass, this, "jm_getUrl_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
            PreLogUtil.jm_put_3(JR.concat(JR.str(JR.get(this$httpData, "URL_LABEL")), JR.str(url)), this, this$GET_URL)
        }
        return(url)
}
JR.defineMethod(DbInitInfo.jclass, "jm_getUrl_0", DbInitInfo.jvm_getUrl_0)

DbInitInfo.jvm_write_0 <- function(this) {
        PATH <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(this$PACKAGE)), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this$directory, "jm_create_1", PATH)
        FILEABPATH <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(this$PACKAGE)), this$initFileName)
        jcaught1 <- tryCatch({
            newFile <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
            JR.send(newFile, "jm_createNewFile_0")
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", newFile)
            tryCatch({
                {
                cryptedJdbcDriver <- JR.send(JR.send(WeakCrypt.jnew_1(1), "jm_encrypt_1", JR.send(this, "jm_getJdbcDriver_0")), "jm_getBytes_0")
                cryptedName <- JR.send(JR.send(WeakCrypt.jnew_1(2), "jm_encrypt_1", JR.send(this, "jm_getName_0")), "jm_getBytes_0")
                cryptedUserName <- JR.send(JR.send(WeakCrypt.jnew_1(3), "jm_encrypt_1", JR.send(this, "jm_getUserName_0")), "jm_getBytes_0")
                cryptedPassword <- JR.send(JR.send(WeakCrypt.jnew_1(4), "jm_encrypt_1", JR.send(this, "jm_getPassword_0")), "jm_getBytes_0")
                cryptedSchema <- JR.send(JR.send(WeakCrypt.jnew_1(5), "jm_encrypt_1", JR.send(this, "jm_getSchema_0")), "jm_getBytes_0")
                cryptedServer <- JR.send(JR.send(WeakCrypt.jnew_1(6), "jm_encrypt_1", JR.send(this, "jm_getServer_0")), "jm_getBytes_0")
                cryptedPort <- JR.send(JR.send(WeakCrypt.jnew_1(7), "jm_encrypt_1", JR.send(this, "jm_getPort_0")), "jm_getBytes_0")
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedJdbcDriver))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedName))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedUserName))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedPassword))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedSchema))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedServer))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(cryptedPort))
                this$hasRead <- FALSE
            }
            }, finally = {
                JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", dataOutputStream)
            })
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.concat("Failed Write: ", JR.str(JR.toString(FILEABPATH))), this, "write", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DbInitInfo.jclass, "jm_write_0", DbInitInfo.jvm_write_0)

DbInitInfo.jvm_load_0 <- function(this) {
        FILEABPATH <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(this$PACKAGE)), this$initFileName)
        jcaught1 <- tryCatch({
            file <- AbFile.jm_createAbFileFromAbPath_1(FILEABPATH)
            if (JR.send(file, "jm_isFile_0")) {
                iFile <- AbFileInputStream.jm_createFromAbFile_1(file)
                iData <- AbDataInputStream.jnew_1(iFile)
                tryCatch({
                    {
                    decryptedJdbcDriver <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedName <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedUserName <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedPassword <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedSchema <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedServer <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    decryptedPort <- JR.newString(DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0")))
                    JR.send(this, "jm_setJdbcDriver_1", JR.send(WeakCrypt.jnew_1(1), "jm_decrypt_1", decryptedJdbcDriver))
                    JR.send(this, "jm_setName_1", JR.send(WeakCrypt.jnew_1(2), "jm_decrypt_1", decryptedName))
                    JR.send(this, "jm_setUserName_1", JR.send(WeakCrypt.jnew_1(3), "jm_decrypt_1", decryptedUserName))
                    JR.send(this, "jm_setPassword_1", JR.send(WeakCrypt.jnew_1(4), "jm_decrypt_1", decryptedPassword))
                    JR.send(this, "jm_setSchema_1", JR.send(WeakCrypt.jnew_1(5), "jm_decrypt_1", decryptedSchema))
                    JR.send(this, "jm_setServer_1", JR.send(WeakCrypt.jnew_1(6), "jm_decrypt_1", decryptedServer))
                    JR.send(this, "jm_setPort_1", JR.send(WeakCrypt.jnew_1(7), "jm_decrypt_1", decryptedPort))
                    stringUtil <- StringUtil.jm_getInstance_0()
                }
                }, finally = {
                    JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", iData)
                })
            } else {
                this$hasRead <- FALSE
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    PreLogUtil.jm_put_3(JR.concat("Not a File - Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, JR.get(this$commonStrings, "LOAD"))
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.concat("Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, JR.get(this$commonStrings, "LOAD"), e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DbInitInfo.jclass, "jm_load_0", DbInitInfo.jvm_load_0)

DbInitInfo.jvm_setHasRead_1 <- function(this, value) {
        this$hasRead <- value
}
JR.defineMethod(DbInitInfo.jclass, "jm_setHasRead_1", DbInitInfo.jvm_setHasRead_1)

DbInitInfo.jvm_updateIfNeeded_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!this$hasRead) {
                this$hasRead <- TRUE
                JR.send(this, "jm_load_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this, "updateIfNeeded", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DbInitInfo.jclass, "jm_updateIfNeeded_0", DbInitInfo.jvm_updateIfNeeded_0)

DbInitInfo.jvm_getName_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
            PreLogUtil.jm_put_3(JR.concat("Name: ", JR.str(JR.sendSuper(DbInitInfo.jclass, this, "jm_getName_0"))), this, "getName")
        }
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getName_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getName_0", DbInitInfo.jvm_getName_0)

DbInitInfo.jvm_getUserName_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
            PreLogUtil.jm_put_3(JR.concat("Name: ", JR.str(JR.sendSuper(DbInitInfo.jclass, this, "jm_getUserName_0"))), this, "getUserName")
        }
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getUserName_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getUserName_0", DbInitInfo.jvm_getUserName_0)

DbInitInfo.jvm_getPassword_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getPassword_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getPassword_0", DbInitInfo.jvm_getPassword_0)

DbInitInfo.jvm_getSchema_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getSchema_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getSchema_0", DbInitInfo.jvm_getSchema_0)

DbInitInfo.jvm_getServer_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getServer_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getServer_0", DbInitInfo.jvm_getServer_0)

DbInitInfo.jvm_getPort_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(JR.sendSuper(DbInitInfo.jclass, this, "jm_getPort_0"))
}
JR.defineMethod(DbInitInfo.jclass, "jm_getPort_0", DbInitInfo.jvm_getPort_0)



