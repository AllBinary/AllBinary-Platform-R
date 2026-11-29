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
# package org.allbinary.logic.system.os.android

AndroidSystemProperties.jclass <- JR.newClass("AndroidSystemProperties", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
AndroidSystemProperties.jcell_SINGLETON <- NULL
AndroidSystemProperties.jclinitDone <- FALSE
AndroidSystemProperties.jclinit <- function() {
    if (!AndroidSystemProperties.jclinitDone) {
        AndroidSystemProperties.jclinitDone <<- TRUE
        AndroidSystemProperties.jcell_SINGLETON <<- AndroidSystemProperties.jnew_1(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"))
    }
    invisible(NULL)
}
AndroidSystemProperties.jstatic_SINGLETON <- function() { AndroidSystemProperties.jclinit(); AndroidSystemProperties.jcell_SINGLETON }
AndroidSystemProperties.jsetstatic_SINGLETON <- function(jvalue) { AndroidSystemProperties.jclinit(); AndroidSystemProperties.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

AndroidSystemProperties.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

AndroidSystemProperties.jinit_1 <- function(this, context) {
    JObject.jinit_0(this)
    AndroidSystemProperties.jfields(this)
    invisible(this)
}
AndroidSystemProperties.jnew_1 <- function(jp1) { this <- JR.newObject(AndroidSystemProperties.jclass); AndroidSystemProperties.jinit_1(this, jp1); this }

AndroidSystemProperties.jm_getInstance_0 <- function() {
        return(AndroidSystemProperties.jstatic_SINGLETON())
}

AndroidSystemProperties.jvm_getDeviceId_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getDeviceId_0", AndroidSystemProperties.jvm_getDeviceId_0)

AndroidSystemProperties.jvm_getDeviceSoftwareVersion_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getDeviceSoftwareVersion_0", AndroidSystemProperties.jvm_getDeviceSoftwareVersion_0)

AndroidSystemProperties.jvm_getLine1Number_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getLine1Number_0", AndroidSystemProperties.jvm_getLine1Number_0)

AndroidSystemProperties.jvm_getNetworkCountryIso_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getNetworkCountryIso_0", AndroidSystemProperties.jvm_getNetworkCountryIso_0)

AndroidSystemProperties.jvm_getNetworkOperator_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getNetworkOperator_0", AndroidSystemProperties.jvm_getNetworkOperator_0)

AndroidSystemProperties.jvm_getNetworkOperatorName_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getNetworkOperatorName_0", AndroidSystemProperties.jvm_getNetworkOperatorName_0)

AndroidSystemProperties.jvm_getSimCountryIso_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getSimCountryIso_0", AndroidSystemProperties.jvm_getSimCountryIso_0)

AndroidSystemProperties.jvm_getSimOperator_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getSimOperator_0", AndroidSystemProperties.jvm_getSimOperator_0)

AndroidSystemProperties.jvm_getSimOperatorName_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getSimOperatorName_0", AndroidSystemProperties.jvm_getSimOperatorName_0)

AndroidSystemProperties.jvm_getSimSerialNumber_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getSimSerialNumber_0", AndroidSystemProperties.jvm_getSimSerialNumber_0)

AndroidSystemProperties.jvm_getSubscriberId_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getSubscriberId_0", AndroidSystemProperties.jvm_getSubscriberId_0)

AndroidSystemProperties.jvm_getVoiceMailAlphaTag_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getVoiceMailAlphaTag_0", AndroidSystemProperties.jvm_getVoiceMailAlphaTag_0)

AndroidSystemProperties.jvm_getVoiceMailNumber_0 <- function(this) {
        return(JR.get(this$commonStrings, "DISABLE"))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getVoiceMailNumber_0", AndroidSystemProperties.jvm_getVoiceMailNumber_0)

AndroidSystemProperties.jvm_getNetworkType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getNetworkType_0", AndroidSystemProperties.jvm_getNetworkType_0)

AndroidSystemProperties.jvm_getPhoneType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getPhoneType_0", AndroidSystemProperties.jvm_getPhoneType_0)

AndroidSystemProperties.jvm_getBoard_0 <- function(this) {
        return(Build.jstatic_BOARD())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getBoard_0", AndroidSystemProperties.jvm_getBoard_0)

AndroidSystemProperties.jvm_getBrand_0 <- function(this) {
        return(Build.jstatic_BRAND())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getBrand_0", AndroidSystemProperties.jvm_getBrand_0)

AndroidSystemProperties.jvm_getDevice_0 <- function(this) {
        return(Build.jstatic_DEVICE())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getDevice_0", AndroidSystemProperties.jvm_getDevice_0)

AndroidSystemProperties.jvm_getFingerprint_0 <- function(this) {
        return(Build.jstatic_FINGERPRINT())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getFingerprint_0", AndroidSystemProperties.jvm_getFingerprint_0)

AndroidSystemProperties.jvm_getHost_0 <- function(this) {
        return(Build.jstatic_HOST())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getHost_0", AndroidSystemProperties.jvm_getHost_0)

AndroidSystemProperties.jvm_getId_0 <- function(this) {
        return(Build.jstatic_ID())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getId_0", AndroidSystemProperties.jvm_getId_0)

AndroidSystemProperties.jvm_getModel_0 <- function(this) {
        return(Build.jstatic_MODEL())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getModel_0", AndroidSystemProperties.jvm_getModel_0)

AndroidSystemProperties.jvm_getProduct_0 <- function(this) {
        return(Build.jstatic_PRODUCT())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getProduct_0", AndroidSystemProperties.jvm_getProduct_0)

AndroidSystemProperties.jvm_getTags_0 <- function(this) {
        return(Build.jstatic_TAGS())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getTags_0", AndroidSystemProperties.jvm_getTags_0)

AndroidSystemProperties.jvm_getTime_0 <- function(this) {
        return(Build.jstatic_TIME())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getTime_0", AndroidSystemProperties.jvm_getTime_0)

AndroidSystemProperties.jvm_getType_0 <- function(this) {
        return(Build.jstatic_TYPE())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getType_0", AndroidSystemProperties.jvm_getType_0)

AndroidSystemProperties.jvm_getUser_0 <- function(this) {
        return(Build.jstatic_USER())
}
JR.defineMethod(AndroidSystemProperties.jclass, "jm_getUser_0", AndroidSystemProperties.jvm_getUser_0)



