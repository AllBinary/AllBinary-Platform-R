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
# package taghelpers

InventoryHelper.jclass <- JR.newClass("InventoryHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, basicItemData = NULL, weblisketSession = NULL, response = NULL, request = NULL, streetAddress = NULL, id = NULL, searchRequest = NULL), FALSE)
InventoryHelper.jclinitDone <- FALSE
InventoryHelper.jclinit <- function() {
    if (!InventoryHelper.jclinitDone) {
        InventoryHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InventoryHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    TagHelper.jinit_0(this)
    InventoryHelper.jfields(this)
        this$response <- JR.send(pageContext, "jm_getResponse_0")
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        storeName <- JR.send(propertiesHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        xslFile <- JR.send(propertiesHashMap, "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATEFILENAME"))
        if (!is.null(storeName)) {
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
            contentType <- JR.send(AcceptableResponseGenerator.jm_getInstance_0(), "jm_get_1", this$request)
            searchParams <- SearchParams.jnew_1(this$request)
            this$searchRequest <- SearchRequest.jnew_6(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext)
        }
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
InventoryHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InventoryHelper.jclass); InventoryHelper.jinit_2(this, jp1, jp2); this }

InventoryHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", JR.get(this$basicItemData, "ID"))
}
JR.defineMethod(InventoryHelper.jclass, "jm_getFormData_0", InventoryHelper.jvm_getFormData_0)

InventoryHelper.jvm_viewSummary_0 <- function(this) {
        jcaught1 <- tryCatch({
            inventoryViewSearchInterface <- InventoryViewFactory.jm_getInstance_1(this$searchRequest)
            result <- JR.send(inventoryViewSearchInterface, "jm_getProduct_1", this$id)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfull Inventory View Summary", this, "viewSummary()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to View Summary"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewSummary()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br>")), "Exception: ")), JR.str(e))), "<br>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryHelper.jclass, "jm_viewSummary_0", InventoryHelper.jvm_viewSummary_0)

InventoryHelper.jvm_search_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            keywords <- JR.send(JR.send(JR.send(this$searchRequest, "jm_getParams_0"), "jm_get_0"), "jm_get_1", JR.get(this$basicItemData, "KEYWORDS"))
            if (is.null(keywords) || JR.compareTo(keywords, JR.get(stringUtil, "EMPTY_STRING")) == 0) {
                return("Please enter a keyword in the search field above the Search button.")
            }
            inventoryViewSearchInterface <- InventoryViewFactory.jm_getInstance_1(this$searchRequest)
            result <- JR.send(inventoryViewSearchInterface, "jm_searchSingleDynamicPage_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to search Inventory by keyword"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "searchSingleDynamicPage()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br>")), "Exception: ")), JR.str(e))), "<br>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryHelper.jclass, "jm_search_0", InventoryHelper.jvm_search_0)



