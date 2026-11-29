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

LicenseType.jclass <- JR.newClass("LicenseType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
LicenseType.jclinitDone <- FALSE
LicenseType.jclinit <- function() {
    if (!LicenseType.jclinitDone) {
        LicenseType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LicenseType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    LicenseType.jfields(this)
        JR.send(this, "jm_setName_1", name)
    invisible(this)
}
LicenseType.jnew_1 <- function(jp1) { this <- JR.newObject(LicenseType.jclass); LicenseType.jinit_1(this, jp1); this }

LicenseType.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(LicenseType.jclass, "jm_setName_1", LicenseType.jvm_setName_1)

LicenseType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(LicenseType.jclass, "jm_getName_0", LicenseType.jvm_getName_0)



