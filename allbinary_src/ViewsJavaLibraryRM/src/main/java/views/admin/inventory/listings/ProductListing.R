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
# package views.admin.inventory.listings

ProductListing.jclass <- JR.newClass("ProductListing", function() JObject.jclass, function() list(ProductListingInterface.jclass),
    list(logUtil = NULL, directory = NULL, basicItemData = NULL, storeFronts = NULL, staticPages = NULL, inventory = NULL, searchRequest = NULL, INVENTORY = NULL), FALSE)
ProductListing.jclinitDone <- FALSE
ProductListing.jclinit <- function() {
    if (!ProductListing.jclinitDone) {
        ProductListing.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProductListing.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$INVENTORY <- ".InventoryView"
    invisible(NULL)
}

ProductListing.jinit_1 <- function(this, searchRequest) {
    JObject.jinit_0(this)
    ProductListing.jfields(this)
        this$searchRequest <- searchRequest
        this$storeFronts <- StoreFrontsEntity.jnew_0()
        this$staticPages <- StaticPagesEntity.jnew_0()
        this$inventory <- InventoryEntity.jnew_0()
    invisible(this)
}
ProductListing.jnew_1 <- function(jp1) { this <- JR.newObject(ProductListing.jclass); ProductListing.jinit_1(this, jp1); this }

ProductListing.jvm_getHashSet_1 <- function(this, storeFront) {
        inventoryColumnUtil <- InventoryColumnUtil.jm_getInstance_0()
        keywords <- JR.send(inventoryColumnUtil, "jm_getColumnWhereLike_3", this$inventory, JR.send(storeFront, "jm_getCategoryPath_0"), JR.get(this$basicItemData, "KEYWORDS"))
        subStoreVector <- JR.send(storeFront, "jm_getSubStores_0")
        size <- JR.send(subStoreVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            subStore <- JR.send(subStoreVector, "jm_get_1", index)
            substoreKeywords <- JR.send(inventoryColumnUtil, "jm_getColumnWhereLike_3", this$inventory, JR.concat(JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")), JR.str(subStore)), JR.get(this$basicItemData, "CATEGORY"))
            JR.send(keywords, "jm_addAllList_1", substoreKeywords)
                index <- JR.i32(index + 1)
            }
        }
        uniqueTokens <- UniqueTokens.jnew_0()
        keywordHashSet <- JR.send(uniqueTokens, "jm_getWhithoutDashesAndSkipNumberOnlyTokens_1", keywords)
        return(keywordHashSet)
}
JR.defineMethod(ProductListing.jclass, "jm_getHashSet_1", ProductListing.jvm_getHashSet_1)

ProductListing.jvm_savePage_2 <- function(this, file, data) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STATICPAGEGENERATIONLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Creating File: ", JR.str(file)), this, "generateAll()")
        }
        newFile <- AbFile.jm_createAbFile_1(file)
        if (JR.send(newFile, "jm_exists_0")) {
            JR.send(newFile, "jm_delete_0")
        }
        JR.send(newFile, "jm_createNewFile_0")
        if (JR.send(newFile, "jm_exists_0")) {
            idOutData <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", newFile)
            JR.send(idOutData, "jm_writeBytes_1", data)
            JR.send(idOutData, "jm_flush_0")
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", idOutData)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STATICPAGEGENERATIONLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Wrote Total Bytes: ", JR.str(JR.send(newFile, "jm_length_0"))), this, "generateAll()")
            }
        } else {
            JR.throw(Exception.jnew_1(JR.concat("Could Not Create: ", JR.str(file))))
        }
}
JR.defineMethod(ProductListing.jclass, "jm_savePage_2", ProductListing.jvm_savePage_2)

ProductListing.jvm_create_4 <- function(this, keywordData, keywordFilenameHashMap, vector, staticPath) {
        stringBuffer <- StringMaker.jnew_0()
        hashMap <- SpecialCharacterUtil.jm_getHashMap_0()
        JR.send(hashMap, "jm_put_2", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        pageName <- JR.send(Replace.jnew_1(hashMap), "jm_all_1", keywordData)
        searchParams <- JR.send(this$searchRequest, "jm_getParams_0")
        JR.send(searchParams, "jm_add_2", JR.get(this$basicItemData, "KEYWORDS"), keywordData)
        JR.send(searchParams, "jm_setStartPage_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$searchRequest, "jm_setParams_1", searchParams)
        JR.send(this$searchRequest, "jm_setFileBaseName_1", pageName)
        abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
        inventorySearchUtil <- InventorySearchUtil.jm_getInstance_0()
        productListingPages <- JR.send(inventorySearchUtil, "jm_search_3", abeClientInformation, this$searchRequest, vector)
        {
            index <- 0
            while (index < JR.alength(productListingPages)) {
            if (is.null(JR.aget(productListingPages, index))) {
                break
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STATICPAGEGENERATIONLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Saving Listing: ", JR.str(index)), this, "generateAll()")
            }
            indexStr <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (index > 0) {
                indexStr <- JR.toString(index)
            }
            JR.send(keywordFilenameHashMap, "jm_put_2", keywordData, JR.concat(JR.str(pageName), JR.str(indexStr)))
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", JR.toString(staticPath))
            JR.send(stringBuffer, "jm_append_1", pageName)
            JR.send(stringBuffer, "jm_append_1", indexStr)
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
            JR.send(stringBuffer, "jm_append_1", JR.get(InputOutputTypeData.jm_getInstance_0(), "DEFAULT"))
            file <- JR.toString(stringBuffer)
            if (!JR.send(this$directory, "jm_create_1", staticPath)) {
                JR.throw(Exception.jnew_1(JR.concat("Could Not Create Directory: ", JR.str(staticPath))))
            }
            JR.send(this, "jm_savePage_2", file, JR.aget(productListingPages, index))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ProductListing.jclass, "jm_create_4", ProductListing.jvm_create_4)

ProductListing.jvm_addStaticPageInfoToDatabase_2 <- function(this, storeFront, keywordFilenameHashMap) {
        keywordHashSet <- JR.send(keywordFilenameHashMap, "jm_keySet_0")
        keywordArray <- JR.send(keywordHashSet, "jm_toArray_0")
        size <- JR.alength(keywordArray)
        {
            index <- 0
            while (index < size) {
            insertVector <- BasicArrayListD.jnew_0()
            keywordData <- JR.aget(keywordArray, index)
            fileName <- JR.send(keywordFilenameHashMap, "jm_get_1", keywordData)
            JR.send(insertVector, "jm_add_1", JR.send(storeFront, "jm_getName_0"))
            JR.send(insertVector, "jm_add_1", keywordData)
            JR.send(insertVector, "jm_add_1", fileName)
            JR.send(this$staticPages, "jm_insert_1", insertVector)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ProductListing.jclass, "jm_addStaticPageInfoToDatabase_2", ProductListing.jvm_addStaticPageInfoToDatabase_2)

ProductListing.jvm_generateAll_0 <- function(this) {
        jcaught1 <- tryCatch({
            storeFront <- JR.send(this$searchRequest, "jm_getStoreFront_0")
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getStaticPath_0"))
            staticPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "STATICPAGEGENERATIONLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Store Static Pages Path: ", JR.str(staticPath)), this, "generateAll()")
            }
            keywordHashSet <- JR.send(this, "jm_getHashSet_1", storeFront)
            keywordArray <- JR.send(keywordHashSet, "jm_toArray_0")
            size <- JR.alength(keywordArray)
            keywordFilenameHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            if (size == 0) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Products For ")
                JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", " Store Not Found")
                return(JR.toString(stringBuffer))
            }
            inventorySearchUtil <- InventorySearchUtil.jm_getInstance_0()
            vector <- JR.send(inventorySearchUtil, "jm_getBasicItemIdColumn_1", this$searchRequest)
            {
                index <- 0
                while (index < size) {
                keywordData <- JR.aget(keywordArray, index)
                if (JR.length(keywordData) > 1) {
                    JR.send(this, "jm_create_4", keywordData, keywordFilenameHashMap, vector, staticPath)
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_addStaticPageInfoToDatabase_2", storeFront, keywordFilenameHashMap)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "Static Files Generated Successfully For ")
            JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", " it used packages ")
            JR.send(stringBuffer, "jm_append_1", JR.send(storeFront, "jm_getPackageLocation_0"))
            JR.send(stringBuffer, "jm_append_1", this$INVENTORY)
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ProductListing.jclass, "jm_generateAll_0", ProductListing.jvm_generateAll_0)

ProductListing.jvm_generateAll_1 <- function(this, storeName) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (!is.null(storeName)) {
                if (JR.compareTo(storeName, GLOBALS2.jstatic_GENERATEALLSTORES()) != 0) {
                    JR.send(this$searchRequest, "jm_setStoreFront_1", JR.send(this$storeFronts, "jm_getStoreFrontInterface_1", storeName))
                    JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_generateAll_0"))
                    JR.send(stringBuffer, "jm_append_1", "<br />")
                } else {
                    storeFrontVector <- JR.send(this$storeFronts, "jm_getStoreFrontNames_0")
                    size <- JR.send(storeFrontVector, "jm_size_0")
                    {
                        index <- 0
                        while (index < size) {
                        storeName <- JR.send(storeFrontVector, "jm_get_1", index)
                        JR.send(this$searchRequest, "jm_setStoreFront_1", JR.send(this$storeFronts, "jm_getStoreFrontInterface_1", storeName))
                        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_generateAll_0"))
                        JR.send(stringBuffer, "jm_append_1", "<br />")
                            index <- JR.i32(index + 1)
                        }
                    }
                }
            } else {
                return("Generation Failed No Store Specified<br/>")
            }
            JR.send(stringBuffer, "jm_append_1", "All Static Pages Generated<br/>")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ProductListing.jclass, "jm_generateAll_1", ProductListing.jvm_generateAll_1)



