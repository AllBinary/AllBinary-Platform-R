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
# package tags.generic.inventory

InventoryTag.jclass <- JR.newClass("InventoryTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
InventoryTag.jclinitDone <- FALSE
InventoryTag.jclinit <- function() {
    if (!InventoryTag.jclinitDone) {
        InventoryTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InventoryTag.jinit_0 <- function(this) {
        StoreValidationTransformTag.jinit_0(this)
        InventoryTag.jfields(this)
    invisible(this)
}
InventoryTag.jnew_0 <- function() { this <- JR.newObject(InventoryTag.jclass); InventoryTag.jinit_0(this); this }

InventoryTag.jvm_search_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(InventoryHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "search", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to search Inventory by keyword"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "search()", e)
            }
            jcaught2 <- tryCatch({
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(error), "<br>"))
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(JR.concat("Exception: ", JR.str(e))), "<br>"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", "Exception in Exception Handling", this, "search()", e)
                }
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryTag.jclass, "jm_search_0", InventoryTag.jvm_search_0)

InventoryTag.jvm_viewSummary_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(InventoryHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "viewSummary", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to View Summary"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewSummary()", e)
            }
            jcaught2 <- tryCatch({
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(error), "<br>"))
                JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(JR.concat("Exception: ", JR.str(e))), "<br>"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", "Exception in Exception Handling", this, "viewSummary())", e)
                }
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryTag.jclass, "jm_viewSummary_0", InventoryTag.jvm_viewSummary_0)

InventoryTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_SEARCH()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Search Inventory View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.inventory.AutoSearchValidationInventoryView")
                    JR.send(this, "jm_search_0")
                    return(StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE())
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEWSUMMARY()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Inventory View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.inventory.AutoValidationInventoryView")
                    JR.send(this, "jm_viewSummary_0")
                    return(StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE())
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Basic Inventory View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.inventory.AutoValidationInventoryView")
                    return(JR.sendSuper(InventoryTag.jclass, this, "jm_doStartTag_0"))
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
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
JR.defineMethod(InventoryTag.jclass, "jm_doStartTag_0", InventoryTag.jvm_doStartTag_0)



