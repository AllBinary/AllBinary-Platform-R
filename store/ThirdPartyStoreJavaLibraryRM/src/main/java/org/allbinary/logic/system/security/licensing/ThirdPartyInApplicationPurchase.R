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

ThirdPartyInApplicationPurchase.jclass <- JR.newClass("ThirdPartyInApplicationPurchase", function() JObject.jclass, function() list(ThirdPartyInApplicationPurchaseInterface.jclass),
    list(), FALSE)
ThirdPartyInApplicationPurchase.jclinitDone <- FALSE
ThirdPartyInApplicationPurchase.jclinit <- function() {
    if (!ThirdPartyInApplicationPurchase.jclinitDone) {
        ThirdPartyInApplicationPurchase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThirdPartyInApplicationPurchase.jfields <- function(this) {
    invisible(NULL)
}
ThirdPartyInApplicationPurchase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThirdPartyInApplicationPurchase.jfields(this)
    invisible(this)
}
ThirdPartyInApplicationPurchase.jnew_0 <- function() { this <- JR.newObject(ThirdPartyInApplicationPurchase.jclass); ThirdPartyInApplicationPurchase.jinit_0(this); this }

ThirdPartyInApplicationPurchase.jvm_isPurchased_1 <- function(this, lockableFeature) {
        return(FALSE)
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_isPurchased_1", ThirdPartyInApplicationPurchase.jvm_isPurchased_1)

ThirdPartyInApplicationPurchase.jvm_onCreate_2 <- function(this, anyType, stateObject) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onCreate_2", ThirdPartyInApplicationPurchase.jvm_onCreate_2)

ThirdPartyInApplicationPurchase.jvm_onDestroy_0 <- function(this) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onDestroy_0", ThirdPartyInApplicationPurchase.jvm_onDestroy_0)

ThirdPartyInApplicationPurchase.jvm_onStart_0 <- function(this) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onStart_0", ThirdPartyInApplicationPurchase.jvm_onStart_0)

ThirdPartyInApplicationPurchase.jvm_onActivityResult_3 <- function(this, requestCode, resultCode, dataObject) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onActivityResult_3", ThirdPartyInApplicationPurchase.jvm_onActivityResult_3)

ThirdPartyInApplicationPurchase.jvm_onSaveInstanceState_1 <- function(this, anyType) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onSaveInstanceState_1", ThirdPartyInApplicationPurchase.jvm_onSaveInstanceState_1)

ThirdPartyInApplicationPurchase.jvm_onStop_0 <- function(this) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_onStop_0", ThirdPartyInApplicationPurchase.jvm_onStop_0)

ThirdPartyInApplicationPurchase.jvm_requestPurchase_1 <- function(this, lockableFeature) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_requestPurchase_1", ThirdPartyInApplicationPurchase.jvm_requestPurchase_1)

ThirdPartyInApplicationPurchase.jvm_requestReceipts_0 <- function(this) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_requestReceipts_0", ThirdPartyInApplicationPurchase.jvm_requestReceipts_0)

ThirdPartyInApplicationPurchase.jvm_add_1 <- function(this, lockableFeature) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_add_1", ThirdPartyInApplicationPurchase.jvm_add_1)

ThirdPartyInApplicationPurchase.jvm_getUserName_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_getUserName_0", ThirdPartyInApplicationPurchase.jvm_getUserName_0)

ThirdPartyInApplicationPurchase.jvm_isEnabled_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_isEnabled_0", ThirdPartyInApplicationPurchase.jvm_isEnabled_0)

ThirdPartyInApplicationPurchase.jvm_requestProducts_0 <- function(this) {
}
JR.defineMethod(ThirdPartyInApplicationPurchase.jclass, "jm_requestProducts_0", ThirdPartyInApplicationPurchase.jvm_requestProducts_0)



