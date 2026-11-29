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

StoreAppClientInformation.jclass <- JR.newClass("StoreAppClientInformation", function() AbeClientInformation.jclass, function() list(LongArrayIdentifierInterface.jclass),
    list(longArrayIdentifier = NULL), FALSE)
StoreAppClientInformation.jclinitDone <- FALSE
StoreAppClientInformation.jclinit <- function() {
    if (!StoreAppClientInformation.jclinitDone) {
        StoreAppClientInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreAppClientInformation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreAppClientInformation.jinit_5 <- function(this, name, version, specialName, shortName, longArrayIdentifier) {
        AbeClientInformation.jinit_4(this, name, version, specialName, shortName)
        StoreAppClientInformation.jfields(this)
        this$longArrayIdentifier <- longArrayIdentifier
    invisible(this)
}
StoreAppClientInformation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(StoreAppClientInformation.jclass); StoreAppClientInformation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

StoreAppClientInformation.jvm_getLongArrayIdentifier_0 <- function(this) {
        return(this$longArrayIdentifier)
}
JR.defineMethod(StoreAppClientInformation.jclass, "jm_getLongArrayIdentifier_0", StoreAppClientInformation.jvm_getLongArrayIdentifier_0)



