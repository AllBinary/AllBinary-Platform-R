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
# package tags.generic.address.shipping

ShippingAddressTag.jclass <- JR.newClass("ShippingAddressTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(value = NULL), FALSE)
ShippingAddressTag.jclinitDone <- FALSE
ShippingAddressTag.jclinit <- function() {
    if (!ShippingAddressTag.jclinitDone) {
        ShippingAddressTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingAddressTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ShippingAddressTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    ShippingAddressTag.jfields(this)
    invisible(this)
}
ShippingAddressTag.jnew_0 <- function() { this <- JR.newObject(ShippingAddressTag.jclass); ShippingAddressTag.jinit_0(this); this }

ShippingAddressTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.ViewShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.EditShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_NEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.NewShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.AddShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.DeleteShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", ShippingAddressData.jstatic_SELECT()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.SelectShippingAddressesView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", ShippingAddressData.jstatic_SETTOBILLINGADDRESS()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Shipping Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.shipping.SetShippingAddressesView")
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(ShippingAddressTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressTag.jclass, "jm_doStartTag_0", ShippingAddressTag.jvm_doStartTag_0)



