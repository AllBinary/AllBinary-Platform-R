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
# package views.admin.payment.gateways

SelectExistingValidationView.jclass <- JR.newClass("SelectExistingValidationView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
SelectExistingValidationView.jclinitDone <- FALSE
SelectExistingValidationView.jclinit <- function() {
    if (!SelectExistingValidationView.jclinitDone) {
        SelectExistingValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectExistingValidationView.jfields <- function(this) {
    invisible(NULL)
}

SelectExistingValidationView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        SelectExistingValidationView.jfields(this)
    invisible(this)
}
SelectExistingValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(SelectExistingValidationView.jclass); SelectExistingValidationView.jinit_1(this, jp1); this }

SelectExistingValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_isValid_0", SelectExistingValidationView.jvm_isValid_0)

SelectExistingValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_toValidationInfoDoc_0", SelectExistingValidationView.jvm_toValidationInfoDoc_0)

SelectExistingValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_toValidationInfoNode_1", SelectExistingValidationView.jvm_toValidationInfoNode_1)

SelectExistingValidationView.jvm_validationInfo_0 <- function(this) {
        JR.throw(Exception.jnew_1("validationInfo"))
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_validationInfo_0", SelectExistingValidationView.jvm_validationInfo_0)

SelectExistingValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_toXmlDoc_0", SelectExistingValidationView.jvm_toXmlDoc_0)

SelectExistingValidationView.jvm_toXmlNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_toXmlNode_1", SelectExistingValidationView.jvm_toXmlNode_1)

SelectExistingValidationView.jvm_view_0 <- function(this) {
        return(JR.send(SelectExistingView.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0")), "jm_view_0"))
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_view_0", SelectExistingValidationView.jvm_view_0)

SelectExistingValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(SelectExistingValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(SelectExistingValidationView.jclass, "jm_getTransformInfoInterface_0", SelectExistingValidationView.jvm_getTransformInfoInterface_0)



