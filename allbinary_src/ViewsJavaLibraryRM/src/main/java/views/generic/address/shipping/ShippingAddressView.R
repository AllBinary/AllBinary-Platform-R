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

ShippingAddressView.jclass <- JR.newClass("ShippingAddressView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, request = NULL, streetAddress = NULL), FALSE)
ShippingAddressView.jclinitDone <- FALSE
ShippingAddressView.jclinit <- function() {
    if (!ShippingAddressView.jclinitDone) {
        ShippingAddressView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingAddressView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingAddressView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        ShippingAddressView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        this$request <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPageContext_0"), "jm_getRequest_0")
    invisible(this)
}
ShippingAddressView.jnew_1 <- function(jp1) { this <- JR.newObject(ShippingAddressView.jclass); ShippingAddressView.jinit_1(this, jp1); this }

ShippingAddressView.jvm_getRequest_0 <- function(this) {
        return(this$request)
}
JR.defineMethod(ShippingAddressView.jclass, "jm_getRequest_0", ShippingAddressView.jvm_getRequest_0)

ShippingAddressView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            formNode <- JR.send(document, "jm_createElement_1", StreetAddressData.jstatic_FORM())
            JR.send(formNode, "jm_appendChild_1", JR.send(this$streetAddress, "jm_toXmlNode_1", document))
            return(formNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressView.jclass, "jm_toXmlNode_1", ShippingAddressView.jvm_toXmlNode_1)

ShippingAddressView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
        JR.send(this, "jm_addDomNodeInterface_1", StatesView.jnew_0())
}
JR.defineMethod(ShippingAddressView.jclass, "jm_addDomNodeInterfaces_0", ShippingAddressView.jvm_addDomNodeInterfaces_0)

ShippingAddressView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(ShippingAddressView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressView.jclass, "jm_view_0", ShippingAddressView.jvm_view_0)



