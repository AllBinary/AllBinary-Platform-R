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
# package views.admin.payment.gateway

GatewayValidationView.jclass <- JR.newClass("GatewayValidationView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
GatewayValidationView.jclinitDone <- FALSE
GatewayValidationView.jclinit <- function() {
    if (!GatewayValidationView.jclinitDone) {
        GatewayValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GatewayValidationView.jfields <- function(this) {
    invisible(NULL)
}

GatewayValidationView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        GatewayValidationView.jfields(this)
    invisible(this)
}
GatewayValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(GatewayValidationView.jclass); GatewayValidationView.jinit_1(this, jp1); this }

GatewayValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(GatewayValidationView.jclass, "jm_isValid_0", GatewayValidationView.jvm_isValid_0)

GatewayValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GatewayValidationView.jclass, "jm_toValidationInfoDoc_0", GatewayValidationView.jvm_toValidationInfoDoc_0)

GatewayValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GatewayValidationView.jclass, "jm_toValidationInfoNode_1", GatewayValidationView.jvm_toValidationInfoNode_1)

GatewayValidationView.jvm_validationInfo_0 <- function(this) {
        JR.throw(Exception.jnew_1("validationInfo"))
}
JR.defineMethod(GatewayValidationView.jclass, "jm_validationInfo_0", GatewayValidationView.jvm_validationInfo_0)

GatewayValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(GatewayValidationView.jclass, "jm_toXmlDoc_0", GatewayValidationView.jvm_toXmlDoc_0)

GatewayValidationView.jvm_toXmlNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(GatewayValidationView.jclass, "jm_toXmlNode_1", GatewayValidationView.jvm_toXmlNode_1)

GatewayValidationView.jvm_view_0 <- function(this) {
        return(JR.send(GatewayView.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0")), "jm_view_0"))
}
JR.defineMethod(GatewayValidationView.jclass, "jm_view_0", GatewayValidationView.jvm_view_0)

GatewayValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(GatewayValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(GatewayValidationView.jclass, "jm_getTransformInfoInterface_0", GatewayValidationView.jvm_getTransformInfoInterface_0)



