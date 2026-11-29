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

# This is the information sent to the license server
ClientInformation.jclass <- JR.newClass("ClientInformation", function() JObject.jclass, function() list(AbeClientInformationInterface.jclass),
    list(operatingSystemInterface = NULL, tsUtil = NULL, name = NULL, shortName = NULL, version = NULL, specialName = NULL, hardSale = FALSE, licenseId = NULL, licenseServers = NULL), FALSE)
ClientInformation.jclinitDone <- FALSE
ClientInformation.jclinit <- function() {
    if (!ClientInformation.jclinitDone) {
        ClientInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ClientInformation.jfields <- function(this) {
    this$operatingSystemInterface <- NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$hardSale <- TRUE
    this$licenseId <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$licenseServers <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    invisible(NULL)
}

ClientInformation.jinit_4 <- function(this, name, version, specialName, shortName) {
    JObject.jinit_0(this)
    ClientInformation.jfields(this)
        this$name <- name
        this$version <- version
        this$specialName <- specialName
        this$shortName <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", shortName), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", version))
        JR.send(this, "jm_init_0")
    invisible(this)
}
ClientInformation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ClientInformation.jclass); ClientInformation.jinit_4(this, jp1, jp2, jp3, jp4); this }

ClientInformation.jvm_init_0 <- function(this) {
}
JR.defineMethod(ClientInformation.jclass, "jm_init_0", ClientInformation.jvm_init_0)

ClientInformation.jvm_getOperatingSystemInterface_0 <- function(this) {
        return(this$operatingSystemInterface)
}
JR.defineMethod(ClientInformation.jclass, "jm_getOperatingSystemInterface_0", ClientInformation.jvm_getOperatingSystemInterface_0)

ClientInformation.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ClientInformation.jclass, "jm_getName_0", ClientInformation.jvm_getName_0)

ClientInformation.jvm_getSpecialName_0 <- function(this) {
        return(this$specialName)
}
JR.defineMethod(ClientInformation.jclass, "jm_getSpecialName_0", ClientInformation.jvm_getSpecialName_0)

ClientInformation.jvm_getVersion_0 <- function(this) {
        return(this$version)
}
JR.defineMethod(ClientInformation.jclass, "jm_getVersion_0", ClientInformation.jvm_getVersion_0)

ClientInformation.jvm_getLicenseId_0 <- function(this) {
        return(this$licenseId)
}
JR.defineMethod(ClientInformation.jclass, "jm_getLicenseId_0", ClientInformation.jvm_getLicenseId_0)

ClientInformation.jvm_getLicenseServers_0 <- function(this) {
        return(this$licenseServers)
}
JR.defineMethod(ClientInformation.jclass, "jm_getLicenseServers_0", ClientInformation.jvm_getLicenseServers_0)

ClientInformation.jvm_getLicenseServer_1 <- function(this, index) {
        return(JR.aget(JR.get(this$licenseServers, "objectArray"), index))
}
JR.defineMethod(ClientInformation.jclass, "jm_getLicenseServer_1", ClientInformation.jvm_getLicenseServer_1)

ClientInformation.jvm_getNumberOfLicenseServers_0 <- function(this) {
        return(JR.send(this$licenseServers, "jm_size_0"))
}
JR.defineMethod(ClientInformation.jclass, "jm_getNumberOfLicenseServers_0", ClientInformation.jvm_getNumberOfLicenseServers_0)

ClientInformation.jvm_toHashtable_0 <- function(this) {
        abeClientInformationData <- AbeClientInformationData.jm_getInstance_0()
        genericOperatingSystem <- JR.send(this, "jm_getOperatingSystemInterface_0")
        clientInfoHashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "NAME"), this$name)
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "VERSION"), this$version)
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "SPECIALNAME"), this$specialName)
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "LICENSEID"), JR.send(this, "jm_getLicenseId_0"))
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "OSNAME"), JR.send(genericOperatingSystem, "jm_getName_0"))
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "OSARCH"), JR.send(genericOperatingSystem, "jm_getArch_0"))
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "OSVERSION"), JR.send(genericOperatingSystem, "jm_getVersion_0"))
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "OS"), JR.toString(genericOperatingSystem))
        hardwareInterface <- JR.send(SystemHardwareFactory.jm_getInstance_0(), "jm_getInstance_1", genericOperatingSystem)
        hardwareString <- JR.toString(hardwareInterface)
        JR.send(clientInfoHashtable, "jm_put_2", JR.get(abeClientInformationData, "HARDWARE"), hardwareString)
        return(clientInfoHashtable)
}
JR.defineMethod(ClientInformation.jclass, "jm_toHashtable_0", ClientInformation.jvm_toHashtable_0)

ClientInformation.jvm_isSameId_1 <- function(this, alicenseId) {
        if (JR.send(this$tsUtil, "jm_compareTo_2", JR.send(this, "jm_getLicenseId_0"), alicenseId) == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ClientInformation.jclass, "jm_isSameId_1", ClientInformation.jvm_isSameId_1)

ClientInformation.jvm_isLargerOrDifferentServerList_1 <- function(this, list) {
        size <- JR.i32(JR.send(list, "jm_size_0") - 1)
        currentSize <- JR.i32(JR.send(this$licenseServers, "jm_size_0") - 1)
        if (size > currentSize) {
            return(TRUE)
        }
        {
            index <- size
            while (index >= 0) {
            newServerName <- JR.aget(JR.get(list, "objectArray"), index)
            {
                index2 <- currentSize
                while (index2 >= 0) {
                nextOldServerName <- JR.aget(JR.get(this$licenseServers, "objectArray"), index)
                if (JR.send(this$tsUtil, "jm_compareTo_2", newServerName, nextOldServerName) != 0) {
                    return(TRUE)
                }
                    index2 <- JR.i32(index2 - 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(ClientInformation.jclass, "jm_isLargerOrDifferentServerList_1", ClientInformation.jvm_isLargerOrDifferentServerList_1)

ClientInformation.jvm_setHardSale_1 <- function(this, hardSale) {
        this$hardSale <- hardSale
}
JR.defineMethod(ClientInformation.jclass, "jm_setHardSale_1", ClientInformation.jvm_setHardSale_1)

ClientInformation.jvm_isHardSale_0 <- function(this) {
        return(this$hardSale)
}
JR.defineMethod(ClientInformation.jclass, "jm_isHardSale_0", ClientInformation.jvm_isHardSale_0)

ClientInformation.jvm_setOperatingSystemInterface_1 <- function(this, operatingSystemInterface) {
        this$operatingSystemInterface <- operatingSystemInterface
}
JR.defineMethod(ClientInformation.jclass, "jm_setOperatingSystemInterface_1", ClientInformation.jvm_setOperatingSystemInterface_1)

ClientInformation.jvm_setLicenseId_1 <- function(this, licenseId) {
        this$licenseId <- licenseId
}
JR.defineMethod(ClientInformation.jclass, "jm_setLicenseId_1", ClientInformation.jvm_setLicenseId_1)

ClientInformation.jvm_setLicenseServers_1 <- function(this, licenseServers) {
        this$licenseServers <- licenseServers
}
JR.defineMethod(ClientInformation.jclass, "jm_setLicenseServers_1", ClientInformation.jvm_setLicenseServers_1)

ClientInformation.jvm_toShortString_0 <- function(this) {
        return(this$shortName)
}
JR.defineMethod(ClientInformation.jclass, "jm_toShortString_0", ClientInformation.jvm_toShortString_0)



