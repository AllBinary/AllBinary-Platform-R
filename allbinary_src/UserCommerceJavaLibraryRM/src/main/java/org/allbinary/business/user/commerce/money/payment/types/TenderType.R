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
# package org.allbinary.business.user.commerce.money.payment.types

TenderType.jclass <- JR.newClass("TenderType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
TenderType.jclinitDone <- FALSE
TenderType.jclinit <- function() {
    if (!TenderType.jclinitDone) {
        TenderType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TenderType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TenderType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    TenderType.jfields(this)
        this$name <- name
    invisible(this)
}
TenderType.jnew_1 <- function(jp1) { this <- JR.newObject(TenderType.jclass); TenderType.jinit_1(this, jp1); this }

TenderType.jvm_isEqual_1 <- function(this, tenderType) {
        if (JR.compareTo(JR.send(this, "jm_toString_0"), JR.toString(tenderType)) == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TenderType.jclass, "jm_isEqual_1", TenderType.jvm_isEqual_1)

TenderType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TenderType.jclass, "jm_toString_0", TenderType.jvm_toString_0)



