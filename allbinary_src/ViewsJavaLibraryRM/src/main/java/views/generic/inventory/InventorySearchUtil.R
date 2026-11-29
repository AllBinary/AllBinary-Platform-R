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

InventorySearchUtil.jclass <- JR.newClass("InventorySearchUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, commonPhoneStrings = NULL, basicItemData = NULL), FALSE)
InventorySearchUtil.jcell_instance <- NULL
InventorySearchUtil.jclinitDone <- FALSE
InventorySearchUtil.jclinit <- function() {
    if (!InventorySearchUtil.jclinitDone) {
        InventorySearchUtil.jclinitDone <<- TRUE
        InventorySearchUtil.jcell_instance <<- InventorySearchUtil.jnew_0()
    }
    invisible(NULL)
}
InventorySearchUtil.jstatic_instance <- function() { InventorySearchUtil.jclinit(); InventorySearchUtil.jcell_instance }
InventorySearchUtil.jsetstatic_instance <- function(jvalue) { InventorySearchUtil.jclinit(); InventorySearchUtil.jcell_instance <<- jvalue; invisible(jvalue) }

InventorySearchUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
}
InventorySearchUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventorySearchUtil.jfields(this)
    invisible(this)
}
InventorySearchUtil.jnew_0 <- function() { this <- JR.newObject(InventorySearchUtil.jclass); InventorySearchUtil.jinit_0(this); this }

InventorySearchUtil.jm_getInstance_0 <- function() {
        return(InventorySearchUtil.jstatic_instance())
}

InventorySearchUtil.jvm_getBasicItemIdColumn_1 <- function(this, searchRequest) {
        inventoryEntityInterface <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
        storeFrontInterface <- JR.send(searchRequest, "jm_getStoreFront_0")
        inventorySearchUtil <- InventoryColumnUtil.jm_getInstance_0()
        column <- JR.send(inventorySearchUtil, "jm_getColumnWhereLike_3", inventoryEntityInterface, JR.send(storeFrontInterface, "jm_getCategoryPath_0"), JR.get(this$basicItemData, "ID"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Items Found: ", JR.str(JR.send(column, "jm_size_0"))), this, "search")
        }
        subStoreVector <- JR.send(storeFrontInterface, "jm_getSubStores_0")
        size <- JR.send(subStoreVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            subStore <- JR.send(subStoreVector, "jm_get_1", index)
            substoreIdColumn <- JR.send(inventorySearchUtil, "jm_getColumnWhereLike_3", inventoryEntityInterface, subStore, JR.get(this$basicItemData, "ID"))
            JR.send(column, "jm_addAllList_1", substoreIdColumn)
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Number Of Items Found Including SubStores: ", JR.str(JR.send(column, "jm_size_0"))), this, "search")
        }
        return(column)
}
JR.defineMethod(InventorySearchUtil.jclass, "jm_getBasicItemIdColumn_1", InventorySearchUtil.jvm_getBasicItemIdColumn_1)

InventorySearchUtil.jvm_getNoResults_2 <- function(this, viewDocumentInterface, inventoryNode) {
        JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_TOTAL_NUMBER_PAGES(), JR.get(this$commonPhoneStrings, "ZERO")))
        JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_TOTAL_NUMBER_ITEMS(), JR.get(this$commonPhoneStrings, "ZERO")))
        success <- XmlDocumentHelper.jm_toString_1(JR.send(viewDocumentInterface, "jm_getDoc_0"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("No Results Xml: ", JR.str(success)), this, "search")
        }
        return(success)
}
JR.defineMethod(InventorySearchUtil.jclass, "jm_getNoResults_2", InventorySearchUtil.jvm_getNoResults_2)

InventorySearchUtil.jvm_search_3 <- function(this, abeClientInformation, searchRequest, column) {
        jcaught1 <- tryCatch({
            inventoryEntityInterface <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            searchParams <- JR.send(searchRequest, "jm_getParams_0")
            startPage <- JR.send(JR.send(searchParams, "jm_getStartPageInt_0"), "jm_intValue_0")
            endPage <- JR.send(JR.send(searchParams, "jm_getEndPageInt_0"), "jm_intValue_0")
            pageLength <- JR.send(JR.send(searchParams, "jm_getLengthInt_0"), "jm_intValue_0")
            savedPagesInRange <- 0
            columnValueHashMap <- JR.send(searchParams, "jm_get_0")
            keyword <- JR.send(Replace.jnew_2("-", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_all_1", JR.send(columnValueHashMap, "jm_get_1", JR.get(this$basicItemData, "KEYWORDS")))
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", keyword)) {
                return(NULL)
            }
            stringBuffer <- StringMaker.jnew_0()
            if (startPage >= 0) {
                if (pageLength == 0) {
                    pageLength <- SearchData.jstatic_DEFAULT_PAGE_LENGTH()
                }
                MAXPAGES <- 100
                productListingPages <- JR.newArray(NULL, MAXPAGES)
                documents <- JR.newArray(NULL, MAXPAGES)
                inventoryNodes <- JR.newArray(NULL, MAXPAGES)
                keyword <- JR.toUpperCase(keyword)
                lastPage <- JR.i32(-1)
                numberOfResultsOnCurrentPage <- 0
                numberOfResults <- 0
                viewDocumentInterface <- TransformStoreDocumentFactory.jm_getInstance_1(searchRequest)
                inventoryNode <- JR.send(JR.send(viewDocumentInterface, "jm_getDoc_0"), "jm_createElement_1", InventoryData.jstatic_INVENTORY())
                JR.send(JR.send(viewDocumentInterface, "jm_getBaseNode_0"), "jm_appendChild_1", inventoryNode)
                JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_PAGE(), JR.toString(startPage)))
                if (!is.null(JR.send(searchRequest, "jm_getFileBaseName_0"))) {
                    JR.send(inventoryNode, "jm_appendChild_1", JR.send(searchRequest, "jm_getFileBaseNameNode_1", JR.send(viewDocumentInterface, "jm_getDoc_0")))
                }
                currentPage <- JR.i32(-1)
                size <- JR.send(column, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    product <- JR.newString(JR.send(column, "jm_get_1", index))
                    itemInterface <- JR.send(inventoryEntityInterface, "jm_getItem_1", product)
                    keywords <- JR.send(itemInterface, "jm_getKeywords_0")
                    keywords <- JR.toUpperCase(keywords)
                    if (JR.indexOf(keywords, keyword) != JR.i32(-1)) {
                        if (JR.i32(currentPage + 1) >= startPage && JR.i32(currentPage + 1) <= endPage) {
                            itemNode <- JR.send(BasicItemView.jnew_2(itemInterface, BasicArrayListD.jnew_0()), "jm_toXmlNode_1", JR.send(viewDocumentInterface, "jm_getDoc_0"))
                            JR.send(itemNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), BasketData.jstatic_ITEMTOTALINBASKET(), JR.get(this$commonPhoneStrings, "ONE")))
                            JR.send(inventoryNode, "jm_appendChild_1", JR.send(itemNode, "jm_cloneNode_1", TRUE))
                        }
                        currentPage <- JR.i32((JR.idiv((JR.i32(numberOfResults + 1)), pageLength)) - 1)
                        numberOfResultsOnCurrentPage <- JR.i32(numberOfResultsOnCurrentPage + 1)
                        if (lastPage < currentPage) {
                            if (currentPage >= startPage && currentPage <= endPage) {
                                JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), JR.toString(numberOfResultsOnCurrentPage)))
                                JR.aset(documents, currentPage, JR.send(viewDocumentInterface, "jm_getDoc_0"))
                                JR.aset(inventoryNodes, currentPage, inventoryNode)
                                savedPagesInRange <- JR.i32(savedPagesInRange + 1)
                                viewDocumentInterface <- TransformStoreDocumentFactory.jm_getInstance_1(searchRequest)
                                inventoryNode <- JR.send(JR.send(viewDocumentInterface, "jm_getDoc_0"), "jm_createElement_1", InventoryData.jstatic_INVENTORY())
                                JR.send(JR.send(viewDocumentInterface, "jm_getBaseNode_0"), "jm_appendChild_1", inventoryNode)
                                JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_PAGE(), JR.toString(JR.i32(currentPage + 1))))
                                if (!is.null(JR.send(searchRequest, "jm_getFileBaseName_0"))) {
                                    JR.send(inventoryNode, "jm_appendChild_1", JR.send(searchRequest, "jm_getFileBaseNameNode_1", JR.send(viewDocumentInterface, "jm_getDoc_0")))
                                }
                            }
                            lastPage <- currentPage
                            numberOfResultsOnCurrentPage <- 0
                        }
                        numberOfResults <- JR.i32(numberOfResults + 1)
                        if (lastPage >= JR.i32(MAXPAGES - 1)) {
                            break
                        }
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                if (numberOfResultsOnCurrentPage > 0 && (JR.i32(currentPage + 1) >= startPage && JR.i32(currentPage + 1) <= endPage)) {
                    JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(JR.send(viewDocumentInterface, "jm_getDoc_0"), SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), JR.toString(JR.i32(numberOfResultsOnCurrentPage - 1))))
                    JR.aset(documents, JR.i32(lastPage + 1), JR.send(viewDocumentInterface, "jm_getDoc_0"))
                    JR.aset(inventoryNodes, JR.i32(lastPage + 1), inventoryNode)
                    savedPagesInRange <- JR.i32(savedPagesInRange + 1)
                }
                if (numberOfResultsOnCurrentPage > 0) {
                    lastPage <- JR.i32(lastPage + 1)
                }
                if (endPage > JR.i32(MAXPAGES - 1)) {
                    endPage <- JR.i32(MAXPAGES - 1)
                }
                {
                    index <- startPage
                    while (index <= endPage) {
                    if (index <= lastPage) {
                        tempDocument <- JR.aget(documents, index)
                        JR.send(JR.aget(inventoryNodes, index), "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(tempDocument, SearchData.jstatic_TOTAL_NUMBER_PAGES(), JR.toString(JR.i32(lastPage + 1))))
                        JR.send(JR.aget(inventoryNodes, index), "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(tempDocument, SearchData.jstatic_TOTAL_NUMBER_ITEMS(), JR.toString(numberOfResults)))
                        {
                            pageIndex <- 0
                            while (pageIndex <= lastPage) {
                            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                            JR.send(stringBuffer, "jm_append_1", JR.send(searchRequest, "jm_getFileBaseName_0"))
                            if (JR.send(stringBuffer, "jm_length_0") > 0) {
                                if (pageIndex != 0) {
                                    JR.send(stringBuffer, "jm_append_1", JR.str(pageIndex))
                                }
                                JR.send(JR.aget(inventoryNodes, index), "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_4(tempDocument, SearchData.jstatic_PAGE_INFO(), JR.str(pageIndex), JR.toString(stringBuffer)))
                            } else {
                                JR.send(JR.aget(inventoryNodes, index), "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_4(tempDocument, SearchData.jstatic_PAGE_INFO(), JR.str(pageIndex), SearchData.jstatic_SEARCH()))
                            }
                                pageIndex <- JR.i32(pageIndex + 1)
                            }
                        }
                        success <- XmlDocumentHelper.jm_toString_1(tempDocument)
                        JR.aset(productListingPages, index, JR.send(StoreTransformer.jnew_2(abeClientInformation, TransformInfoHttpSearch.jnew_1(searchRequest)), "jm_translate_1", success))
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                if (savedPagesInRange == 0) {
                    result <- JR.send(this, "jm_getNoResults_2", viewDocumentInterface, inventoryNode)
                    JR.aset(productListingPages, 0, JR.send(StoreTransformer.jnew_2(abeClientInformation, TransformInfoHttpSearch.jnew_1(searchRequest)), "jm_translate_1", result))
                }
                return(productListingPages)
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "search", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventorySearchUtil.jclass, "jm_search_3", InventorySearchUtil.jvm_search_3)



