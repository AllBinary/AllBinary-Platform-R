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
# package org.allbinary.logic.system.security.licensing

AbeClientLicense.jclass <- JR.newClass("AbeClientLicense", function() JObject.jclass, function() list(AbeLicenseInterface.jclass),
    list(hashtable = NULL, id = NULL, servers = NULL, special = NULL, licenseType = NULL), FALSE)
AbeClientLicense.jclinitDone <- FALSE
AbeClientLicense.jclinit <- function() {
    if (!AbeClientLicense.jclinitDone) {
        AbeClientLicense.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbeClientLicense.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbeClientLicense.jinit_1 <- function(this, hashtable) {
    JObject.jinit_0(this)
    AbeClientLicense.jfields(this)
        this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        abeClientInformationData <- AbeClientInformationData.jm_getInstance_0()
        keyValue <- JR.send(hashtable, "jm_get_1", JR.get(abeClientInformationData, "KEY"))
        if (!is.null(keyValue)) {
            if (is.character(keyValue)) {
                JR.send(this$hashtable, "jm_put_2", JR.get(abeClientInformationData, "KEY"), keyValue)
            }
        }
        this$id <- JR.send(hashtable, "jm_get_1", JR.get(abeClientInformationData, "LICENSEID"))
        vector <- JR.send(hashtable, "jm_get_1", JR.get(abeClientInformationData, "LICENSESERVERS"))
        this$servers <- BasicArrayListD.jnew_0()
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.send(this$servers, "jm_add_1", JR.send(vector, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(this, "jm_setSpecial_1", JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashtable, "jm_get_1", JR.get(abeClientInformationData, "SPECIAL"))))
        licenseTypeString <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashtable, "jm_get_1", JR.get(abeClientInformationData, "LICENSE_TYPE")))
        this$licenseType <- JR.send(LicenseTypeFactory.jm_getInstance_0(), "jm_getInstance_1", licenseTypeString)
    invisible(this)
}
AbeClientLicense.jnew_1 <- function(jp1) { this <- JR.newObject(AbeClientLicense.jclass); AbeClientLicense.jinit_1(this, jp1); this }

AbeClientLicense.jm_hasRequiredKeys_1 <- function(resultHashtable) {
        abeClientInformationData <- AbeClientInformationData.jm_getInstance_0()
        if (JR.send(resultHashtable, "jm_containsKey_1", JR.get(abeClientInformationData, "LICENSEID")) && JR.send(resultHashtable, "jm_containsKey_1", JR.get(abeClientInformationData, "LICENSESERVERS")) && JR.send(resultHashtable, "jm_containsKey_1", JR.get(abeClientInformationData, "KEY")) && JR.send(resultHashtable, "jm_containsKey_1", JR.get(abeClientInformationData, "LICENSE_TYPE"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}

AbeClientLicense.jvm_hasKey_0 <- function(this) {
        return(JR.send(this, "jm_isValid_0"))
}
JR.defineMethod(AbeClientLicense.jclass, "jm_hasKey_0", AbeClientLicense.jvm_hasKey_0)

AbeClientLicense.jvm_getKey_1 <- function(this, keyName) {
        return(JR.send(this$hashtable, "jm_get_1", keyName))
}
JR.defineMethod(AbeClientLicense.jclass, "jm_getKey_1", AbeClientLicense.jvm_getKey_1)

AbeClientLicense.jvm_getLicenseId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(AbeClientLicense.jclass, "jm_getLicenseId_0", AbeClientLicense.jvm_getLicenseId_0)

AbeClientLicense.jvm_getServers_0 <- function(this) {
        return(this$servers)
}
JR.defineMethod(AbeClientLicense.jclass, "jm_getServers_0", AbeClientLicense.jvm_getServers_0)

AbeClientLicense.jvm_isValid_0 <- function(this) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(this, "jm_getKey_1", JR.get(AbeClientInformationData.jm_getInstance_0(), "KEY")))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AbeClientLicense.jclass, "jm_isValid_0", AbeClientLicense.jvm_isValid_0)

AbeClientLicense.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        BREAK <- "<br/>"
        JR.send(stringBuffer, "jm_append_1", "License Id: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getLicenseId_0"))
        JR.send(stringBuffer, "jm_append_1", BREAK)
        JR.send(stringBuffer, "jm_append_1", "Is Valid: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isValid_0"))
        JR.send(stringBuffer, "jm_append_1", BREAK)
        JR.send(stringBuffer, "jm_append_1", "Keys: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$hashtable))
        JR.send(stringBuffer, "jm_append_1", BREAK)
        serverVector <- JR.send(this, "jm_getServers_0")
        size <- JR.send(serverVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextServerString <- JR.send(serverVector, "jm_get_1", index)
            JR.send(stringBuffer, "jm_append_1", "Server: ")
            JR.send(stringBuffer, "jm_append_1", nextServerString)
            JR.send(stringBuffer, "jm_append_1", BREAK)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AbeClientLicense.jclass, "jm_toString_0", AbeClientLicense.jvm_toString_0)

AbeClientLicense.jvm_setSpecial_1 <- function(this, special) {
        this$special <- special
}
JR.defineMethod(AbeClientLicense.jclass, "jm_setSpecial_1", AbeClientLicense.jvm_setSpecial_1)

AbeClientLicense.jvm_getSpecial_0 <- function(this) {
        return(this$special)
}
JR.defineMethod(AbeClientLicense.jclass, "jm_getSpecial_0", AbeClientLicense.jvm_getSpecial_0)

AbeClientLicense.jvm_getLicenseType_0 <- function(this) {
        return(this$licenseType)
}
JR.defineMethod(AbeClientLicense.jclass, "jm_getLicenseType_0", AbeClientLicense.jvm_getLicenseType_0)



