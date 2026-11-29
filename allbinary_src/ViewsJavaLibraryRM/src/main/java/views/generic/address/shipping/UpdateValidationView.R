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
# package views.generic.address.shipping

UpdateValidationView.jclass <- JR.newClass("UpdateValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
UpdateValidationView.jclinitDone <- FALSE
UpdateValidationView.jclinit <- function() {
    if (!UpdateValidationView.jclinitDone) {
        UpdateValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateValidationView.jfields <- function(this) {
    invisible(NULL)
}

UpdateValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        UpdateValidationView.jfields(this)
    invisible(this)
}
UpdateValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(UpdateValidationView.jclass); UpdateValidationView.jinit_1(this, jp1); this }

UpdateValidationView.jvm_isValid_0 <- function(this) {
        this$streetAddress <- StreetAddress.jnew_1(JR.send(this, "jm_getRequest_0"))
        if (JR.same(JR.send(this$streetAddress, "jm_isValid_0"), FALSE)) {
            return(FALSE)
        }
        return(JR.send(this$streetAddress, "jm_isValid_0"))
}
JR.defineMethod(UpdateValidationView.jclass, "jm_isValid_0", UpdateValidationView.jvm_isValid_0)

UpdateValidationView.jvm_validationInfo_0 <- function(this) {
        return(JR.send(this$streetAddress, "jm_validationInfo_0"))
}
JR.defineMethod(UpdateValidationView.jclass, "jm_validationInfo_0", UpdateValidationView.jvm_validationInfo_0)

UpdateValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UpdateValidationView.jclass, "jm_toValidationInfoDoc_0", UpdateValidationView.jvm_toValidationInfoDoc_0)

UpdateValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UpdateValidationView.jclass, "jm_toValidationInfoNode_1", UpdateValidationView.jvm_toValidationInfoNode_1)

UpdateValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UpdateValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UpdateValidationView.jclass, "jm_getTransformInfoInterface_0", UpdateValidationView.jvm_getTransformInfoInterface_0)



