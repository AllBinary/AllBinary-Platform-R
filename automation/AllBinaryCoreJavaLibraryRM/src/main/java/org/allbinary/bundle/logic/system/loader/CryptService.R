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
# package org.allbinary.bundle.logic.system.loader

CryptService.jclass <- JR.newClass("CryptService", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, abCryptUtil = NULL), FALSE)
CryptService.jclinitDone <- FALSE
CryptService.jclinit <- function() {
    if (!CryptService.jclinitDone) {
        CryptService.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CryptService.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$abCryptUtil <- AbCryptUtil.jm_getInstance_0()
    invisible(NULL)
}

CryptService.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CryptService.jfields(this)
        JR.send(Globals.jm_getInstance_0(), "jm_init_2", JR.send(JR.className(this), "jm_getClassLoader_0"), "./")
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Set Globals: ", JR.str(URLGLOBALS.jm_getWebappPath_0())), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
CryptService.jnew_0 <- function() { this <- JR.newObject(CryptService.jclass); CryptService.jinit_0(this); this }

CryptService.jvm_getDecryptedInputStream_3 <- function(this, abeClientInformation, name, inputStream) {
        jcaught1 <- tryCatch({
            key <- JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", abeClientInformation, name)
            decrypted <- JR.send(this$abCryptUtil, "jm_decrypt_2", inputStream, key)
            return(ByteArrayInputStream.jnew_1(decrypted))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.send(this, "jm_showLicenseDialog_2", abeClientInformation, e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this, "jm_showLicenseDialog_2", abeClientInformation, e)
            } else JR.throw(jcaught1)
        }
        return(NULL)
}
JR.defineMethod(CryptService.jclass, "jm_getDecryptedInputStream_3", CryptService.jvm_getDecryptedInputStream_3)

CryptService.jvm_showLicenseDialog_2 <- function(this, abeClientInformation, e) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            basicTextJDialog <- BasicTextJDialog.jnew_1(JR.send(e, "jm_getMessage_0"))
            jcaught2 <- tryCatch({
                abeLicenseInterface <- JR.send(AbeLicenseInterfaceFactory.jm_getInstance_0(), "jm_getLicenseInstance_1", abeClientInformation)
                if (!JR.same(abeLicenseInterface, AbeNoLicense.jm_getInstance_0())) {
                    if (JR.send(abeLicenseInterface, "jm_isValid_0")) {
                        JR.send(basicTextJDialog, "jm_setText_1", "Subscription Invalid")
                    }
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, LicensingException.jclass)) {
                    e2 <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e2)
                } else JR.throw(jcaught2)
            }
            JR.send(basicTextJDialog, "jm_addCloseListener_1", ExitCloseListener.jnew_0())
            JR.send(basicTextJDialog, "jm_setVisible_1", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e3 <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e3)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CryptService.jclass, "jm_showLicenseDialog_2", CryptService.jvm_showLicenseDialog_2)



