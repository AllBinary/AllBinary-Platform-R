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

ShippingAddressesView.jclass <- JR.newClass("ShippingAddressesView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, request = NULL, streetAddressList = NULL), FALSE)
ShippingAddressesView.jclinitDone <- FALSE
ShippingAddressesView.jclinit <- function() {
    if (!ShippingAddressesView.jclinitDone) {
        ShippingAddressesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingAddressesView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingAddressesView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        ShippingAddressesView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        this$request <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPageContext_0"), "jm_getRequest_0")
    invisible(this)
}
ShippingAddressesView.jnew_1 <- function(jp1) { this <- JR.newObject(ShippingAddressesView.jclass); ShippingAddressesView.jinit_1(this, jp1); this }

ShippingAddressesView.jvm_getRequest_0 <- function(this) {
        return(this$request)
}
JR.defineMethod(ShippingAddressesView.jclass, "jm_getRequest_0", ShippingAddressesView.jvm_getRequest_0)

ShippingAddressesView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            billingAddressesNode <- JR.send(document, "jm_createElement_1", ShippingAddressData.jstatic_MULTIPLE())
            size <- JR.send(this$streetAddressList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                streetAddress <- JR.send(this$streetAddressList, "jm_get_1", index)
                JR.send(billingAddressesNode, "jm_appendChild_1", JR.send(streetAddress, "jm_toXmlNode_1", document))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(billingAddressesNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, StreetAddressData.jstatic_NUMBEROFADDRESSES(), JR.toString(JR.send(this$streetAddressList, "jm_size_0"))))
            return(billingAddressesNode)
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
JR.defineMethod(ShippingAddressesView.jclass, "jm_toXmlNode_1", ShippingAddressesView.jvm_toXmlNode_1)

ShippingAddressesView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(ShippingAddressesView.jclass, "jm_addDomNodeInterfaces_0", ShippingAddressesView.jvm_addDomNodeInterfaces_0)

ShippingAddressesView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(ShippingAddressesView.jclass, this, "jm_view_0"))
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
JR.defineMethod(ShippingAddressesView.jclass, "jm_view_0", ShippingAddressesView.jvm_view_0)



