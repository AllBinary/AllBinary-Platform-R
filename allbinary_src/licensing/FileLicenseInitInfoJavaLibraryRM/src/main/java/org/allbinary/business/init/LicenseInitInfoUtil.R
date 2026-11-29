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

LicenseInitInfoUtil.jclass <- JR.newClass("LicenseInitInfoUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL, INITFILENAME = NULL, ABOUT = NULL, PRIVACY_POLICY = NULL, filePath = NULL), FALSE)
LicenseInitInfoUtil.jcell_instance <- NULL
LicenseInitInfoUtil.jclinitDone <- FALSE
LicenseInitInfoUtil.jclinit <- function() {
    if (!LicenseInitInfoUtil.jclinitDone) {
        LicenseInitInfoUtil.jclinitDone <<- TRUE
        LicenseInitInfoUtil.jcell_instance <<- LicenseInitInfoUtil.jnew_0()
    }
    invisible(NULL)
}
LicenseInitInfoUtil.jstatic_instance <- function() { LicenseInitInfoUtil.jclinit(); LicenseInitInfoUtil.jcell_instance }
LicenseInitInfoUtil.jsetstatic_instance <- function(jvalue) { LicenseInitInfoUtil.jclinit(); LicenseInitInfoUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseInitInfoUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$INITFILENAME <- "licenseinitdata.dat"
    this$ABOUT <- "about"
    this$PRIVACY_POLICY <- "privacy_policy"
    this$filePath <- JR.get(this$stringUtil, "EMPTY_STRING")
    invisible(NULL)
}
LicenseInitInfoUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseInitInfoUtil.jfields(this)
    invisible(this)
}
LicenseInitInfoUtil.jnew_0 <- function() { this <- JR.newObject(LicenseInitInfoUtil.jclass); LicenseInitInfoUtil.jinit_0(this); this }

LicenseInitInfoUtil.jm_getInstance_0 <- function() {
        return(LicenseInitInfoUtil.jstatic_instance())
}

LicenseInitInfoUtil.jvm_setFilePath_1 <- function(this, filePath) {
        this$filePath <- filePath
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_setFilePath_1", LicenseInitInfoUtil.jvm_setFilePath_1)

LicenseInitInfoUtil.jvm_write_1 <- function(this, initData) {
        if (JR.same(this$filePath, JR.get(this$stringUtil, "EMPTY_STRING"))) {
            this$filePath <- JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")))
        }
        jcaught1 <- tryCatch({
            tsUtil <- TsUtil.jm_getInstance_0()
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstance_2", this$filePath, this$INITFILENAME)
            licenseIdCrypted <- JR.send(tsUtil, "jm_getByteArray_1", JR.send(WeakCrypt.jnew_1(1), "jm_encrypt_1", JR.send(initData, "jm_getLicenseId_0")))
            JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(licenseIdCrypted))
            numberOfLicenseServers <- JR.send(initData, "jm_getNumberOfServers_0")
            JR.send(dataOutputStream, "jm_writeInt_1", numberOfLicenseServers)
            licenseServerCrypted <- NULL
            {
                index <- 0
                while (index < numberOfLicenseServers) {
                licenseServerCrypted <- JR.send(tsUtil, "jm_getByteArray_1", JR.send(WeakCrypt.jnew_1(3), "jm_encrypt_1", JR.send(initData, "jm_getServer_1", index)))
                JR.send(dataOutputStream, "jm_writeUTF_1", DatabaseEncoder.jm_encode_1(licenseServerCrypted))
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat("Command Failed: ", JR.str(this$INITFILENAME)), this, "write", e)
            JR.send(FileStreamFactory.jm_getInstance_0(), "jm_delete_2", this$filePath, this$INITFILENAME)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_write_1", LicenseInitInfoUtil.jvm_write_1)

LicenseInitInfoUtil.jvm_read_0 <- function(this) {
        return(JR.send(this, "jm_readAgain_1", 0))
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_read_0", LicenseInitInfoUtil.jvm_read_0)

LicenseInitInfoUtil.jvm_readAgain_1 <- function(this, initializeCounter) {
        METHOD_NAME <- "readAgain"
        if (JR.same(this$filePath, JR.get(this$stringUtil, "EMPTY_STRING"))) {
            this$filePath <- JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")))
        }
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat("LicenseInitInfo File: ", JR.str(this$INITFILENAME)), this, METHOD_NAME)
            fileStreamFactory <- FileStreamFactory.jm_getInstance_0()
            iFile <- JR.send(fileStreamFactory, "jm_getFileInputStreamInstance_2", this$filePath, this$INITFILENAME)
            if (!is.null(iFile)) {
                iData <- AbDataInputStream.jnew_1(iFile)
                initInfo <- LicenseInitInfo.jnew_0()
                decodedByteArray <- DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0"))
                licenseIdDecoded <- JR.newString(decodedByteArray)
                JR.send(initInfo, "jm_setLicenseId_1", JR.send(WeakCrypt.jnew_1(1), "jm_decrypt_1", licenseIdDecoded))
                numberOfLicenseServers <- JR.send(iData, "jm_readInt_0")
                NEXT_FILE <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), "jm_append_1", " License Server From File: "))
                licenseServerDecoded <- NULL
                {
                    index <- 0
                    while (index < numberOfLicenseServers) {
                    decodedByteArray <- DatabaseEncoder.jm_decode_1(JR.send(iData, "jm_readUTF_0"))
                    licenseServerDecoded <- JR.newString(decodedByteArray)
                    JR.send(initInfo, "jm_setServer_2", JR.send(WeakCrypt.jnew_1(3), "jm_decrypt_1", licenseServerDecoded), index)
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(NEXT_FILE), JR.str(JR.send(initInfo, "jm_getServer_1", index))), this, METHOD_NAME)
                        index <- JR.i32(index + 1)
                    }
                }
                return(initInfo)
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Could Not Load License InitInfo: ", JR.str(this$INITFILENAME))))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            jcaught2 <- tryCatch({
                JR.send(this$logUtil, "jm_put_4", JR.concat("Command Failed: ", JR.str(this$INITFILENAME)), this, METHOD_NAME, e)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.concat("LicenseInitInfo Read Retry: ", JR.str(this$INITFILENAME)), this, "readAgain()", e2)
                } else JR.throw(jcaught2)
            }
            JR.throw(Exception.jnew_1(JR.concat("LicenseInitInfo Read Error: ", JR.str(this$INITFILENAME))))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_readAgain_1", LicenseInitInfoUtil.jvm_readAgain_1)

LicenseInitInfoUtil.jvm_getFilePath_0 <- function(this) {
        return(this$filePath)
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_getFilePath_0", LicenseInitInfoUtil.jvm_getFilePath_0)



