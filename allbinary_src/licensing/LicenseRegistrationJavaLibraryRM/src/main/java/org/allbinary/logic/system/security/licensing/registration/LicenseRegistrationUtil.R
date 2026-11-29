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

LicenseRegistrationUtil.jclass <- JR.newClass("LicenseRegistrationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseRegistrationUtil.jclinitDone <- FALSE
LicenseRegistrationUtil.jclinit <- function() {
    if (!LicenseRegistrationUtil.jclinitDone) {
        LicenseRegistrationUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseRegistrationUtil.jfields <- function(this) {
    invisible(NULL)
}

LicenseRegistrationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseRegistrationUtil.jfields(this)
    invisible(this)
}
LicenseRegistrationUtil.jnew_0 <- function() { this <- JR.newObject(LicenseRegistrationUtil.jclass); LicenseRegistrationUtil.jinit_0(this); this }

LicenseRegistrationUtil.jm_process_2 <- function(abeClientInformation, registrationId) {
        jcaught1 <- tryCatch({
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_put_3(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "License Registration"), "LicenseRegistrationUtil", JR.get(commonStrings, "PROCESS"))
            registrationConfiguration <- RegistrationConfiguration.jm_getInstance_0()
            JR.send(registrationConfiguration, "jm_setRegistrationCode_1", registrationId)
            JR.send(registrationConfiguration, "jm_write_0")
            hashtable <- JR.send(abeClientInformation, "jm_toHashtable_0")
            JR.send(hashtable, "jm_put_2", JR.get(RegistrationConfiguration.jm_getInstance_0(), "NAME"), registrationId)
            JR.send(hashtable, "jm_put_2", "message", JR.send(SpecialMessageUtil.jm_getInstance_0(), "jm_get_0"))
            JR.send(XmlRpcRemoteLicenseRegistrationClient.jnew_1(abeClientInformation), "jm_get_1", hashtable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4("License Registration Exception", "LicenseRegistrationUtil", "License Registration", e)
            } else JR.throw(jcaught1)
        }
}



