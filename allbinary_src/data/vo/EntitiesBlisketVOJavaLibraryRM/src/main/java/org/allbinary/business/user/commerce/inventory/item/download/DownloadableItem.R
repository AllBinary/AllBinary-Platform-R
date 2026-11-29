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
# package org.allbinary.business.user.commerce.inventory.item.download

DownloadableItem.jclass <- JR.newClass("DownloadableItem", function() JObject.jclass, function() list(),
    list(id = NULL, basicItemId = NULL, enabled = NULL, system = NULL, platform = NULL, specialName = NULL, version = NULL, changes = NULL, licenseFile = NULL, file = NULL, size = NULL, validTime = NULL, retries = NULL), FALSE)
DownloadableItem.jclinitDone <- FALSE
DownloadableItem.jclinit <- function() {
    if (!DownloadableItem.jclinitDone) {
        DownloadableItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadableItem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

DownloadableItem.jinit_1 <- function(this, jp1) {
    invisible(this)
}
DownloadableItem.jnew_1 <- function(jp1) { this <- JR.newObject(DownloadableItem.jclass); DownloadableItem.jinit_1(this, jp1); this }

DownloadableItem.jvm_toVector_0 <- function(this) {
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
        values <- BasicArrayListD.jnew_0()
        JR.send(values, "jm_add_1", JR.send(this, "jm_getId_0"))
        JR.send(values, "jm_add_1", this$basicItemId)
        JR.send(values, "jm_add_1", this$enabled)
        JR.send(values, "jm_add_1", JR.send(this, "jm_getSpecialName_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getVersion_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getChanges_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getSystem_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getPlatform_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getLicenseFile_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getFile_0"))
        JR.send(values, "jm_add_1", JR.toString(JR.send(this, "jm_getSize_0")))
        JR.send(values, "jm_add_1", JR.toString(JR.send(this, "jm_getValidTime_0")))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getRetries_0"))
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", time)
        return(values)
}
JR.defineMethod(DownloadableItem.jclass, "jm_toVector_0", DownloadableItem.jvm_toVector_0)

DownloadableItem.jvm_toHashMap_0 <- function(this) {
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_ID(), JR.send(this, "jm_getId_0"))
        JR.send(values, "jm_put_2", JR.get(BasicItemData.jm_getInstance_0(), "ID"), this$basicItemId)
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENABLE"), this$enabled)
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_SYSTEM(), JR.send(this, "jm_getSystem_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_PLATFORM(), JR.send(this, "jm_getPlatform_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_SPECIAL_NAME(), JR.send(this, "jm_getSpecialName_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_VERSION(), JR.send(this, "jm_getVersion_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_CHANGES(), JR.send(this, "jm_getChanges_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_LICENSE_FILE(), JR.send(this, "jm_getLicenseFile_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_FILE(), JR.send(this, "jm_getFile_0"))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_SIZE(), JR.toString(JR.send(this, "jm_getSize_0")))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_VALID_TIME(), JR.toString(JR.send(this, "jm_getValidTime_0")))
        JR.send(values, "jm_put_2", DownloadItemData.jstatic_RETRIES(), JR.send(this, "jm_getRetries_0"))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(values)
}
JR.defineMethod(DownloadableItem.jclass, "jm_toHashMap_0", DownloadableItem.jvm_toHashMap_0)

DownloadableItem.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getId_0", DownloadableItem.jvm_getId_0)

DownloadableItem.jvm_getSystem_0 <- function(this) {
        return(this$system)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getSystem_0", DownloadableItem.jvm_getSystem_0)

DownloadableItem.jvm_getPlatform_0 <- function(this) {
        return(this$platform)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getPlatform_0", DownloadableItem.jvm_getPlatform_0)

DownloadableItem.jvm_getSpecialName_0 <- function(this) {
        return(this$specialName)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getSpecialName_0", DownloadableItem.jvm_getSpecialName_0)

DownloadableItem.jvm_getVersion_0 <- function(this) {
        return(this$version)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getVersion_0", DownloadableItem.jvm_getVersion_0)

DownloadableItem.jvm_getChanges_0 <- function(this) {
        return(this$changes)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getChanges_0", DownloadableItem.jvm_getChanges_0)

DownloadableItem.jvm_getLicenseFile_0 <- function(this) {
        return(this$licenseFile)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getLicenseFile_0", DownloadableItem.jvm_getLicenseFile_0)

DownloadableItem.jvm_getFile_0 <- function(this) {
        return(this$file)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getFile_0", DownloadableItem.jvm_getFile_0)

DownloadableItem.jvm_getSize_0 <- function(this) {
        return(this$size)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getSize_0", DownloadableItem.jvm_getSize_0)

DownloadableItem.jvm_getValidTime_0 <- function(this) {
        return(this$validTime)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getValidTime_0", DownloadableItem.jvm_getValidTime_0)

DownloadableItem.jvm_getRetries_0 <- function(this) {
        return(this$retries)
}
JR.defineMethod(DownloadableItem.jclass, "jm_getRetries_0", DownloadableItem.jvm_getRetries_0)



