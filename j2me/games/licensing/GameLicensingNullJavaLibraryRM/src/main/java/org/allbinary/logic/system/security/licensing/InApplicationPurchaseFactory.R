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

InApplicationPurchaseFactory.jclass <- JR.newClass("InApplicationPurchaseFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InApplicationPurchaseFactory.jcell_instance <- NULL
InApplicationPurchaseFactory.jclinitDone <- FALSE
InApplicationPurchaseFactory.jclinit <- function() {
    if (!InApplicationPurchaseFactory.jclinitDone) {
        InApplicationPurchaseFactory.jclinitDone <<- TRUE
        InApplicationPurchaseFactory.jcell_instance <<- InApplicationPurchaseFactory.jnew_0()
    }
    invisible(NULL)
}
InApplicationPurchaseFactory.jstatic_instance <- function() { InApplicationPurchaseFactory.jclinit(); InApplicationPurchaseFactory.jcell_instance }
InApplicationPurchaseFactory.jsetstatic_instance <- function(jvalue) { InApplicationPurchaseFactory.jclinit(); InApplicationPurchaseFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InApplicationPurchaseFactory.jfields <- function(this) {
    invisible(NULL)
}

InApplicationPurchaseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InApplicationPurchaseFactory.jfields(this)
    invisible(this)
}
InApplicationPurchaseFactory.jnew_0 <- function() { this <- JR.newObject(InApplicationPurchaseFactory.jclass); InApplicationPurchaseFactory.jinit_0(this); this }

InApplicationPurchaseFactory.jm_getInstance_0 <- function() {
        return(InApplicationPurchaseFactory.jstatic_instance())
}

InApplicationPurchaseFactory.jvm_init_2 <- function(this, anyType, stateObject) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_init_2", InApplicationPurchaseFactory.jvm_init_2)

InApplicationPurchaseFactory.jvm_onCreate_2 <- function(this, anyType, stateObject) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onCreate_2", InApplicationPurchaseFactory.jvm_onCreate_2)

InApplicationPurchaseFactory.jvm_onStart_0 <- function(this) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onStart_0", InApplicationPurchaseFactory.jvm_onStart_0)

InApplicationPurchaseFactory.jvm_onResult_3 <- function(this, requestCode, resultCode, data) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onResult_3", InApplicationPurchaseFactory.jvm_onResult_3)

InApplicationPurchaseFactory.jvm_onSaveState_1 <- function(this, anyType) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onSaveState_1", InApplicationPurchaseFactory.jvm_onSaveState_1)

InApplicationPurchaseFactory.jvm_onStop_0 <- function(this) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onStop_0", InApplicationPurchaseFactory.jvm_onStop_0)

InApplicationPurchaseFactory.jvm_onDestroy_0 <- function(this) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_onDestroy_0", InApplicationPurchaseFactory.jvm_onDestroy_0)

InApplicationPurchaseFactory.jvm_purchase_1 <- function(this, lockableFeature) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_purchase_1", InApplicationPurchaseFactory.jvm_purchase_1)

InApplicationPurchaseFactory.jvm_isPurchased_1 <- function(this, lockableFeature) {
        return(FALSE)
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_isPurchased_1", InApplicationPurchaseFactory.jvm_isPurchased_1)

InApplicationPurchaseFactory.jvm_add_1 <- function(this, lockableFeature) {
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_add_1", InApplicationPurchaseFactory.jvm_add_1)

InApplicationPurchaseFactory.jvm_getUserName_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_getUserName_0", InApplicationPurchaseFactory.jvm_getUserName_0)

InApplicationPurchaseFactory.jvm_isEnabled_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(InApplicationPurchaseFactory.jclass, "jm_isEnabled_0", InApplicationPurchaseFactory.jvm_isEnabled_0)



