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

AndroidOS.jclass <- JR.newClass("AndroidOS", function() GenericOperatingSystem.jclass, function() list(),
    list(stringBuffer = NULL, DEVICE_ID = NULL, DEVICE_SOFTWARE_VERSION = NULL, LINE_1_NUMBER = NULL, OUYA = NULL), FALSE)
AndroidOS.jclinitDone <- FALSE
AndroidOS.jclinit <- function() {
    if (!AndroidOS.jclinitDone) {
        AndroidOS.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidOS.jfields <- function(this) {
    this$stringBuffer <- StringMaker.jnew_0()
    this$DEVICE_ID <- "DeviceId"
    this$DEVICE_SOFTWARE_VERSION <- "DeviceSoftwareVersion"
    this$LINE_1_NUMBER <- "Line1Number"
    this$OUYA <- "ouya"
    invisible(NULL)
}

AndroidOS.jinit_0 <- function(this) {
    GenericOperatingSystem.jinit_0(this)
    AndroidOS.jfields(this)
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION > 10) {
            this$scalable <- TRUE
        }
        properties <- AndroidSystemProperties.jm_getInstance_0()
        commonStrings <- CommonSeps.jm_getInstance_0()
        JR.send(this$stringBuffer, "jm_append_1", this$DEVICE_ID)
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getDeviceId_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", this$DEVICE_SOFTWARE_VERSION)
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getDeviceSoftwareVersion_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", this$LINE_1_NUMBER)
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getLine1Number_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "NetworkCountryIso")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getNetworkCountryIso_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "NetworkOperator")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getNetworkOperator_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "NetworkOperatorName")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getNetworkOperatorName_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "NetworkType")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_appendint_1", JR.send(properties, "jm_getNetworkType_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "PhoneType")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_appendint_1", JR.send(properties, "jm_getPhoneType_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "SimCountryIso")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getSimCountryIso_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "SimOperator")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getSimOperator_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "SimOperatorName")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getSimOperatorName_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "SimSerialNumber")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getSimSerialNumber_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "SubscriberId")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getSubscriberId_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "VoiceMailAlphaTag")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getVoiceMailAlphaTag_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
        JR.send(this$stringBuffer, "jm_append_1", "VoiceMailNumber")
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "EQUALS"))
        JR.send(this$stringBuffer, "jm_append_1", JR.send(properties, "jm_getVoiceMailNumber_0"))
        JR.send(this$stringBuffer, "jm_append_1", JR.get(commonStrings, "SPACE"))
    invisible(this)
}
AndroidOS.jnew_0 <- function() { this <- JR.newObject(AndroidOS.jclass); AndroidOS.jinit_0(this); this }

AndroidOS.jvm_isOverScan_0 <- function(this) {
        properties <- AndroidSystemProperties.jm_getInstance_0()
        if (JR.indexOf(JR.send(JR.send(properties, "jm_getDevice_0"), "jm_toLowerCase_0"), this$OUYA) >= 0) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidOS.jclass, "jm_isOverScan_0", AndroidOS.jvm_isOverScan_0)

AndroidOS.jvm_getOverScanXPercent_0 <- function(this) {
        return(90)
}
JR.defineMethod(AndroidOS.jclass, "jm_getOverScanXPercent_0", AndroidOS.jvm_getOverScanXPercent_0)

AndroidOS.jvm_getOverScanYPercent_0 <- function(this) {
        return(90)
}
JR.defineMethod(AndroidOS.jclass, "jm_getOverScanYPercent_0", AndroidOS.jvm_getOverScanYPercent_0)

AndroidOS.jvm_toString_0 <- function(this) {
        osBuffer <- StringMaker.jnew_0()
        JR.send(osBuffer, "jm_append_1", JR.sendSuper(AndroidOS.jclass, this, "jm_toString_0"))
        JR.send(osBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(osBuffer, "jm_append_1", "Other System Info: \n")
        JR.send(osBuffer, "jm_append_1", JR.toString(this$stringBuffer))
        return(JR.toString(osBuffer))
}
JR.defineMethod(AndroidOS.jclass, "jm_toString_0", AndroidOS.jvm_toString_0)



