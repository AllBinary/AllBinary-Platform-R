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
# package org.allbinary.business.user.commerce.shipping.modules

PickUpShippingModuleView.jclass <- JR.newClass("PickUpShippingModuleView", function() PickUpShippingModule.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL), FALSE)
PickUpShippingModuleView.jclinitDone <- FALSE
PickUpShippingModuleView.jclinit <- function() {
    if (!PickUpShippingModuleView.jclinitDone) {
        PickUpShippingModuleView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PickUpShippingModuleView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PickUpShippingModuleView.jinit_0 <- function(this) {
    PickUpShippingModule.jinit_0(this)
    PickUpShippingModuleView.jfields(this)
    invisible(this)
}
PickUpShippingModuleView.jnew_0 <- function() { this <- JR.newObject(PickUpShippingModuleView.jclass); PickUpShippingModuleView.jinit_0(this); this }

PickUpShippingModuleView.jvm_isValid_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_isValid_0", PickUpShippingModuleView.jvm_isValid_0)

PickUpShippingModuleView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_toValidationInfoDoc_0", PickUpShippingModuleView.jvm_toValidationInfoDoc_0)

PickUpShippingModuleView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_toValidationInfoNode_1", PickUpShippingModuleView.jvm_toValidationInfoNode_1)

PickUpShippingModuleView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_toXmlDoc_0", PickUpShippingModuleView.jvm_toXmlDoc_0)

PickUpShippingModuleView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            shippingMethodNode <- JR.send(document, "jm_createElement_1", ShippingMethodData.jstatic_NAME())
            JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodData.jstatic_NAME(), JR.send(this, "jm_getName_0")))
            JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodData.jstatic_DESCRIPTION(), JR.send(this, "jm_getDescription_0")))
            return(shippingMethodNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_toXmlNode_1", PickUpShippingModuleView.jvm_toXmlNode_1)

PickUpShippingModuleView.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_validationInfo_0", PickUpShippingModuleView.jvm_validationInfo_0)

PickUpShippingModuleView.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PickUpShippingModuleView.jclass, "jm_view_0", PickUpShippingModuleView.jvm_view_0)



