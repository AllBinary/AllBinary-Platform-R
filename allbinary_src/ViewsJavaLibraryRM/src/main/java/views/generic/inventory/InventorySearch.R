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
# package views.generic.inventory

InventorySearch.jclass <- JR.newClass("InventorySearch", function() JObject.jclass, function() list(InventoryViewSearchInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, basicItemData = NULL, searchRequest = NULL), FALSE)
InventorySearch.jclinitDone <- FALSE
InventorySearch.jclinit <- function() {
    if (!InventorySearch.jclinitDone) {
        InventorySearch.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventorySearch.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InventorySearch.jinit_1 <- function(this, searchRequest) {
        JObject.jinit_0(this)
        InventorySearch.jfields(this)
        this$searchRequest <- searchRequest
    invisible(this)
}
InventorySearch.jnew_1 <- function(jp1) { this <- JR.newObject(InventorySearch.jclass); InventorySearch.jinit_1(this, jp1); this }

InventorySearch.jvm_searchSingleStaticPage_0 <- function(this) {
        jcaught1 <- tryCatch({
            storeFront <- JR.send(this$searchRequest, "jm_getStoreFront_0")
            searchParams <- JR.send(this$searchRequest, "jm_getParams_0")
            columnValueHashMap <- JR.send(searchParams, "jm_get_0")
            file <- JR.send(StaticPagesEntity.jnew_0(), "jm_getFile_2", JR.send(storeFront, "jm_getName_0"), JR.send(Replace.jnew_2("-", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_all_1", JR.send(columnValueHashMap, "jm_get_1", JR.get(this$basicItemData, "KEYWORDS"))))
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", file)) {
                return(NULL)
            } else {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getCurrentHostName_0"))
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getCurrentHostNamePath_0"))
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getStaticPath_0"))
                JR.send(stringBuffer, "jm_append_1", file)
                JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this$searchRequest, "jm_getParams_0"), "jm_getEndPage_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
                JR.send(stringBuffer, "jm_append_1", JR.get(InputOutputTypeData.jm_getInstance_0(), "DEFAULT"))
                filePath <- JR.send(Replace.jnew_2(JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), "%20"), "jm_all_1", JR.toString(stringBuffer))
                return(filePath)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "searchSingleStaticPage", e)
            }
            JR.throw(Exception.jnew_1("Failed retrieve Single Product Page Static"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventorySearch.jclass, "jm_searchSingleStaticPage_0", InventorySearch.jvm_searchSingleStaticPage_0)

InventorySearch.jvm_searchSingleDynamicPage_0 <- function(this) {
        jcaught1 <- tryCatch({
            str <- JR.send(this, "jm_search_0")
            return(JR.aget(str, JR.send(JR.send(JR.send(this$searchRequest, "jm_getParams_0"), "jm_getStartPageInt_0"), "jm_intValue_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "searchSingleDynamicPage", e)
            }
            JR.throw(Exception.jnew_1("Failed retrieve Single Product Page Dynamically"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventorySearch.jclass, "jm_searchSingleDynamicPage_0", InventorySearch.jvm_searchSingleDynamicPage_0)

InventorySearch.jvm_search_0 <- function(this) {
        abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
        inventorySearchUtil <- InventorySearchUtil.jm_getInstance_0()
        vector <- JR.send(inventorySearchUtil, "jm_getBasicItemIdColumn_1", this$searchRequest)
        return(JR.send(inventorySearchUtil, "jm_search_3", abeClientInformation, this$searchRequest, vector))
}
JR.defineMethod(InventorySearch.jclass, "jm_search_0", InventorySearch.jvm_search_0)

InventorySearch.jvm_getProduct_1 <- function(this, product) {
        abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
        return(JR.send(InventorySearchProductUtil.jm_getInstance_0(), "jm_getProduct_3", abeClientInformation, this$searchRequest, product))
}
JR.defineMethod(InventorySearch.jclass, "jm_getProduct_1", InventorySearch.jvm_getProduct_1)



