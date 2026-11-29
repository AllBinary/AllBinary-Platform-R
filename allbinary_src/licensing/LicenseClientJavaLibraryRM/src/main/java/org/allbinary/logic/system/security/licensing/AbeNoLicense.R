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

AbeNoLicense.jclass <- JR.newClass("AbeNoLicense", function() JObject.jclass, function() list(AbeLicenseInterface.jclass),
    list(serverVector = NULL), FALSE)
AbeNoLicense.jcell_abeNoLicense <- NULL
AbeNoLicense.jclinitDone <- FALSE
AbeNoLicense.jclinit <- function() {
    if (!AbeNoLicense.jclinitDone) {
        AbeNoLicense.jclinitDone <<- TRUE
        AbeNoLicense.jcell_abeNoLicense <<- AbeNoLicense.jnew_0()
    }
    invisible(NULL)
}
AbeNoLicense.jstatic_abeNoLicense <- function() { AbeNoLicense.jclinit(); AbeNoLicense.jcell_abeNoLicense }
AbeNoLicense.jsetstatic_abeNoLicense <- function(jvalue) { AbeNoLicense.jclinit(); AbeNoLicense.jcell_abeNoLicense <<- jvalue; invisible(jvalue) }

AbeNoLicense.jfields <- function(this) {
    this$serverVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AbeNoLicense.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeNoLicense.jfields(this)
    invisible(this)
}
AbeNoLicense.jnew_0 <- function() { this <- JR.newObject(AbeNoLicense.jclass); AbeNoLicense.jinit_0(this); this }

AbeNoLicense.jm_getInstance_0 <- function() {
        return(AbeNoLicense.jstatic_abeNoLicense())
}

AbeNoLicense.jvm_hasKey_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AbeNoLicense.jclass, "jm_hasKey_0", AbeNoLicense.jvm_hasKey_0)

AbeNoLicense.jvm_getKey_1 <- function(this, keyName) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AbeNoLicense.jclass, "jm_getKey_1", AbeNoLicense.jvm_getKey_1)

AbeNoLicense.jvm_getLicenseId_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AbeNoLicense.jclass, "jm_getLicenseId_0", AbeNoLicense.jvm_getLicenseId_0)

AbeNoLicense.jvm_getSpecial_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AbeNoLicense.jclass, "jm_getSpecial_0", AbeNoLicense.jvm_getSpecial_0)

AbeNoLicense.jvm_getServers_0 <- function(this) {
        return(this$serverVector)
}
JR.defineMethod(AbeNoLicense.jclass, "jm_getServers_0", AbeNoLicense.jvm_getServers_0)

AbeNoLicense.jvm_isValid_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AbeNoLicense.jclass, "jm_isValid_0", AbeNoLicense.jvm_isValid_0)

AbeNoLicense.jvm_getLicenseType_0 <- function(this) {
        return(JR.get(LicenseTypeFactory.jm_getInstance_0(), "UNKNOWN"))
}
JR.defineMethod(AbeNoLicense.jclass, "jm_getLicenseType_0", AbeNoLicense.jvm_getLicenseType_0)



