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

SelectNewValidationView.jclass <- JR.newClass("SelectNewValidationView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
SelectNewValidationView.jclinitDone <- FALSE
SelectNewValidationView.jclinit <- function() {
    if (!SelectNewValidationView.jclinitDone) {
        SelectNewValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectNewValidationView.jfields <- function(this) {
    invisible(NULL)
}

SelectNewValidationView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        SelectNewValidationView.jfields(this)
    invisible(this)
}
SelectNewValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(SelectNewValidationView.jclass); SelectNewValidationView.jinit_1(this, jp1); this }

SelectNewValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_isValid_0", SelectNewValidationView.jvm_isValid_0)

SelectNewValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_toValidationInfoDoc_0", SelectNewValidationView.jvm_toValidationInfoDoc_0)

SelectNewValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_toValidationInfoNode_1", SelectNewValidationView.jvm_toValidationInfoNode_1)

SelectNewValidationView.jvm_validationInfo_0 <- function(this) {
        JR.throw(Exception.jnew_1("validationInfo"))
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_validationInfo_0", SelectNewValidationView.jvm_validationInfo_0)

SelectNewValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_toXmlDoc_0", SelectNewValidationView.jvm_toXmlDoc_0)

SelectNewValidationView.jvm_toXmlNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_toXmlNode_1", SelectNewValidationView.jvm_toXmlNode_1)

SelectNewValidationView.jvm_view_0 <- function(this) {
        return(JR.send(SelectNewView.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0")), "jm_view_0"))
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_view_0", SelectNewValidationView.jvm_view_0)

SelectNewValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(SelectNewValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(SelectNewValidationView.jclass, "jm_getTransformInfoInterface_0", SelectNewValidationView.jvm_getTransformInfoInterface_0)



