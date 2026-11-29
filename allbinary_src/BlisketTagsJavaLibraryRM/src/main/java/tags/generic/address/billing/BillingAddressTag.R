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
# package tags.generic.address.billing

BillingAddressTag.jclass <- JR.newClass("BillingAddressTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
BillingAddressTag.jclinitDone <- FALSE
BillingAddressTag.jclinit <- function() {
    if (!BillingAddressTag.jclinitDone) {
        BillingAddressTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BillingAddressTag.jfields <- function(this) {
    invisible(NULL)
}

BillingAddressTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    BillingAddressTag.jfields(this)
    invisible(this)
}
BillingAddressTag.jnew_0 <- function() { this <- JR.newObject(BillingAddressTag.jclass); BillingAddressTag.jinit_0(this); this }

BillingAddressTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.ValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.EditValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_NEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.NewValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.AddValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.DeleteValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", BillingAddressData.jstatic_SELECT()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.SelectValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", BillingAddressData.jstatic_SETTOSHIPPINGADDRESS()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Billing Address View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.address.billing.SetValidationView")
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(BillingAddressTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(BillingAddressTag.jclass, "jm_doStartTag_0", BillingAddressTag.jvm_doStartTag_0)



