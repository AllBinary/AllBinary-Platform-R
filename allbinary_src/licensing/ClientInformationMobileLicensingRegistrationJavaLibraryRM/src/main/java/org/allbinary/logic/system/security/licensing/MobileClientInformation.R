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

MobileClientInformation.jclass <- JR.newClass("MobileClientInformation", function() AbeClientInformation.jclass, function() list(),
    list(), FALSE)
MobileClientInformation.jcell_DESC <- NULL
MobileClientInformation.jcell_ANDROID_DESC <- NULL
MobileClientInformation.jclinitDone <- FALSE
MobileClientInformation.jclinit <- function() {
    if (!MobileClientInformation.jclinitDone) {
        MobileClientInformation.jclinitDone <<- TRUE
        MobileClientInformation.jcell_DESC <<- "Mobile"
        MobileClientInformation.jcell_ANDROID_DESC <<- JR.concat("Android", JR.str(MobileClientInformation.jstatic_DESC()))
    }
    invisible(NULL)
}
MobileClientInformation.jstatic_DESC <- function() { MobileClientInformation.jclinit(); MobileClientInformation.jcell_DESC }
MobileClientInformation.jsetstatic_DESC <- function(jvalue) { MobileClientInformation.jclinit(); MobileClientInformation.jcell_DESC <<- jvalue; invisible(jvalue) }
MobileClientInformation.jstatic_ANDROID_DESC <- function() { MobileClientInformation.jclinit(); MobileClientInformation.jcell_ANDROID_DESC }
MobileClientInformation.jsetstatic_ANDROID_DESC <- function(jvalue) { MobileClientInformation.jclinit(); MobileClientInformation.jcell_ANDROID_DESC <<- jvalue; invisible(jvalue) }

MobileClientInformation.jfields <- function(this) {
    invisible(NULL)
}

MobileClientInformation.jinit_4 <- function(this, name, version, specialName, shortName) {
        AbeClientInformation.jinit_4(this, name, version, JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", specialName), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.send(PartnerIdentifierFileUtil.jm_getInstance_0(), "jm_get_0"))), shortName)
        MobileClientInformation.jfields(this)
        string <- JR.send(this, "jm_getSpecialName_0")
        number <- JR.substring(string, JR.i32(JR.length(string) - 1))
        if (is.null(Integer.jm_getInteger_1(number))) {
            JR.send(this, "jm_setHardSale_1", FALSE)
        }
        commonStrings <- CommonStrings.jm_getInstance_0()
        if (JR.send(this, "jm_isHardSale_0")) {
            JR.send(this$logUtil, "jm_putF_3", "Use Hard Coded Selling", this, JR.get(commonStrings, "CONSTRUCTOR"))
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Don't Use Hard Coded Selling", this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
MobileClientInformation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(MobileClientInformation.jclass); MobileClientInformation.jinit_4(this, jp1, jp2, jp3, jp4); this }

MobileClientInformation.jvm_toHashtable_0 <- function(this) {
        hashtable <- JR.sendSuper(MobileClientInformation.jclass, this, "jm_toHashtable_0")
        registrationConfiguration <- RegistrationConfiguration.jm_getInstance_0()
        JR.send(hashtable, "jm_put_2", JR.get(registrationConfiguration, "NAME"), JR.send(registrationConfiguration, "jm_getRegistrationCode_0"))
        return(hashtable)
}
JR.defineMethod(MobileClientInformation.jclass, "jm_toHashtable_0", MobileClientInformation.jvm_toHashtable_0)



