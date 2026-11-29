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
# package org.allbinary.business.user.commerce.inventory.item

BasicItem.jclass <- JR.newClass("BasicItem", function() JObject.jclass, function() list(ItemInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, basicItemData = NULL, itemId = NULL, number = NULL, inBaskets = NULL, weight = NULL, enabled = NULL, newOrUsed = NULL, summary = NULL, distributor = NULL, idUsedByDistributor = NULL, producedBy = NULL, productionDate = NULL, startProductionDate = NULL, description = NULL, keywords = NULL, category = NULL, type = NULL, smallImage = NULL, mediumImage = NULL, largeImage = NULL, price = NULL, comment = NULL, customs = NULL, downloads = NULL, groups = NULL, options = NULL, permissions = NULL, specials = NULL, downloadable = FALSE, timeEntered = NULL, lastModified = NULL), FALSE)
BasicItem.jclinitDone <- FALSE
BasicItem.jclinit <- function() {
    if (!BasicItem.jclinitDone) {
        BasicItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicItem.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicItem.jinit_1 <- function(this, itemHashMap) {
    JObject.jinit_0(this)
    BasicItem.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "Constructor(HashMap)")
        }
        this$itemId <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "ID"))
        this$number <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "NUMBER"))
        this$inBaskets <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "INBASKETS"))
        this$weight <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "WEIGHT"))
        this$enabled <- JR.send(itemHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE"))
        this$newOrUsed <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "NEWORUSED"))
        this$summary <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "SUMMARY"))
        this$distributor <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "DISTRIBUTOR"))
        this$idUsedByDistributor <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "IDUSEDBYDISTRIBUTOR"))
        this$producedBy <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "PRODUCEDBY"))
        this$productionDate <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "PRODUCTIONDATE"))
        this$startProductionDate <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "STARTPRODUCTIONDATE"))
        this$description <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "DESCRIPTION"))
        this$keywords <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "KEYWORDS"))
        this$category <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "CATEGORY"))
        this$type <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "TYPE"))
        this$smallImage <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "SMALLIMAGE"))
        this$mediumImage <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "MEDIUMIMAGE"))
        this$largeImage <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "LARGEIMAGE"))
        this$timeEntered <- JR.send(itemHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        this$lastModified <- JR.send(itemHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
        this$price <- Money.jnew_1(JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "PRICE")))
        this$comment <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "COMMENT"))
        this$customs <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "CUSTOMS"))
        JR.send(this, "jm_setDownloads_1", JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "DOWNLOADS")))
        this$groups <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "GROUPS"))
        this$options <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "OPTIONS"))
        this$permissions <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "PERMISSIONS"))
        this$specials <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "SPECIALS"))
    invisible(this)
}
BasicItem.jnew_1 <- function(jp1) { this <- JR.newObject(BasicItem.jclass); BasicItem.jinit_1(this, jp1); this }

BasicItem.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicItem.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        EMPTY <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        this$itemId <- JR.send(ProductIdGenerator.jnew_0(), "jm_getNext_0")
        this$number <- JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO")
        this$inBaskets <- EMPTY
        this$weight <- EMPTY
        this$enabled <- EMPTY
        this$newOrUsed <- EMPTY
        this$summary <- EMPTY
        this$distributor <- EMPTY
        this$idUsedByDistributor <- EMPTY
        this$producedBy <- EMPTY
        this$productionDate <- EMPTY
        this$startProductionDate <- EMPTY
        this$description <- EMPTY
        this$keywords <- EMPTY
        this$category <- EMPTY
        this$type <- EMPTY
        this$smallImage <- EMPTY
        this$mediumImage <- EMPTY
        this$largeImage <- EMPTY
        this$timeEntered <- EMPTY
        this$lastModified <- EMPTY
        this$price <- Money.jnew_0()
        this$comment <- EMPTY
        this$customs <- EMPTY
        JR.send(this, "jm_setDownloads_1", EMPTY)
        this$groups <- EMPTY
        this$options <- EMPTY
        this$permissions <- EMPTY
        this$specials <- EMPTY
    invisible(this)
}
BasicItem.jnew_0 <- function() { this <- JR.newObject(BasicItem.jclass); BasicItem.jinit_0(this); this }

BasicItem.jvm_setId_1 <- function(this, itemId) {
        this$itemId <- itemId
}
JR.defineMethod(BasicItem.jclass, "jm_setId_1", BasicItem.jvm_setId_1)

BasicItem.jvm_setNumber_1 <- function(this, number) {
        this$number <- number
}
JR.defineMethod(BasicItem.jclass, "jm_setNumber_1", BasicItem.jvm_setNumber_1)

BasicItem.jvm_setInBaskets_1 <- function(this, value) {
        this$inBaskets <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setInBaskets_1", BasicItem.jvm_setInBaskets_1)

BasicItem.jvm_setWeight_1 <- function(this, value) {
        this$weight <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setWeight_1", BasicItem.jvm_setWeight_1)

BasicItem.jvm_setNewOrUsed_1 <- function(this, value) {
        this$newOrUsed <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setNewOrUsed_1", BasicItem.jvm_setNewOrUsed_1)

BasicItem.jvm_setSummary_1 <- function(this, value) {
        this$summary <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setSummary_1", BasicItem.jvm_setSummary_1)

BasicItem.jvm_setDistributor_1 <- function(this, value) {
        this$distributor <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setDistributor_1", BasicItem.jvm_setDistributor_1)

BasicItem.jvm_setIdUsedByDistributor_1 <- function(this, value) {
        this$idUsedByDistributor <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setIdUsedByDistributor_1", BasicItem.jvm_setIdUsedByDistributor_1)

BasicItem.jvm_setProducedBy_1 <- function(this, value) {
        this$producedBy <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setProducedBy_1", BasicItem.jvm_setProducedBy_1)

BasicItem.jvm_setProductionDate_1 <- function(this, value) {
        this$productionDate <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setProductionDate_1", BasicItem.jvm_setProductionDate_1)

BasicItem.jvm_setStartProductionDate_1 <- function(this, value) {
        this$startProductionDate <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setStartProductionDate_1", BasicItem.jvm_setStartProductionDate_1)

BasicItem.jvm_setDescription_1 <- function(this, value) {
        this$description <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setDescription_1", BasicItem.jvm_setDescription_1)

BasicItem.jvm_setKeywords_1 <- function(this, value) {
        this$keywords <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setKeywords_1", BasicItem.jvm_setKeywords_1)

BasicItem.jvm_setCategory_1 <- function(this, value) {
        this$category <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setCategory_1", BasicItem.jvm_setCategory_1)

BasicItem.jvm_setType_1 <- function(this, value) {
        this$type <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setType_1", BasicItem.jvm_setType_1)

BasicItem.jvm_setSmallImage_1 <- function(this, value) {
        this$smallImage <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setSmallImage_1", BasicItem.jvm_setSmallImage_1)

BasicItem.jvm_setMediumImage_1 <- function(this, value) {
        this$mediumImage <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setMediumImage_1", BasicItem.jvm_setMediumImage_1)

BasicItem.jvm_setLargeImage_1 <- function(this, value) {
        this$largeImage <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setLargeImage_1", BasicItem.jvm_setLargeImage_1)

BasicItem.jvm_setTimeEntered_1 <- function(this, value) {
        this$timeEntered <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setTimeEntered_1", BasicItem.jvm_setTimeEntered_1)

BasicItem.jvm_setLastModified_1 <- function(this, value) {
        this$lastModified <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setLastModified_1", BasicItem.jvm_setLastModified_1)

BasicItem.jvm_setPrice_1 <- function(this, value) {
        this$price <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setPrice_1", BasicItem.jvm_setPrice_1)

BasicItem.jvm_setComment_1 <- function(this, value) {
        this$comment <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setComment_1", BasicItem.jvm_setComment_1)

BasicItem.jvm_setCustoms_1 <- function(this, value) {
        this$customs <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setCustoms_1", BasicItem.jvm_setCustoms_1)

BasicItem.jvm_setDownloads_1 <- function(this, value) {
        this$downloads <- value
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$downloads)) {
            downloadInteger <- Integer.jm_valueOf_1(this$downloads)
            if (JR.send(downloadInteger, "jm_intValue_0") != 0) {
                JR.send(this, "jm_setDownloadable_1", TRUE)
            }
        }
}
JR.defineMethod(BasicItem.jclass, "jm_setDownloads_1", BasicItem.jvm_setDownloads_1)

BasicItem.jvm_setGroups_1 <- function(this, value) {
        this$groups <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setGroups_1", BasicItem.jvm_setGroups_1)

BasicItem.jvm_setOptions_1 <- function(this, value) {
        this$options <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setOptions_1", BasicItem.jvm_setOptions_1)

BasicItem.jvm_setPermissions_1 <- function(this, value) {
        this$permissions <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setPermissions_1", BasicItem.jvm_setPermissions_1)

BasicItem.jvm_setSpecials_1 <- function(this, value) {
        this$specials <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setSpecials_1", BasicItem.jvm_setSpecials_1)

BasicItem.jvm_setEnabled_1 <- function(this, value) {
        this$enabled <- value
}
JR.defineMethod(BasicItem.jclass, "jm_setEnabled_1", BasicItem.jvm_setEnabled_1)

BasicItem.jvm_getId_0 <- function(this) {
        return(this$itemId)
}
JR.defineMethod(BasicItem.jclass, "jm_getId_0", BasicItem.jvm_getId_0)

BasicItem.jvm_getNumber_0 <- function(this) {
        return(this$number)
}
JR.defineMethod(BasicItem.jclass, "jm_getNumber_0", BasicItem.jvm_getNumber_0)

BasicItem.jvm_getInBaskets_0 <- function(this) {
        return(this$inBaskets)
}
JR.defineMethod(BasicItem.jclass, "jm_getInBaskets_0", BasicItem.jvm_getInBaskets_0)

BasicItem.jvm_getWeight_0 <- function(this) {
        return(this$weight)
}
JR.defineMethod(BasicItem.jclass, "jm_getWeight_0", BasicItem.jvm_getWeight_0)

BasicItem.jvm_getNewOrUsed_0 <- function(this) {
        return(this$newOrUsed)
}
JR.defineMethod(BasicItem.jclass, "jm_getNewOrUsed_0", BasicItem.jvm_getNewOrUsed_0)

BasicItem.jvm_getSummary_0 <- function(this) {
        return(this$summary)
}
JR.defineMethod(BasicItem.jclass, "jm_getSummary_0", BasicItem.jvm_getSummary_0)

BasicItem.jvm_getDistributor_0 <- function(this) {
        return(this$distributor)
}
JR.defineMethod(BasicItem.jclass, "jm_getDistributor_0", BasicItem.jvm_getDistributor_0)

BasicItem.jvm_getIdUsedByDistributor_0 <- function(this) {
        return(this$idUsedByDistributor)
}
JR.defineMethod(BasicItem.jclass, "jm_getIdUsedByDistributor_0", BasicItem.jvm_getIdUsedByDistributor_0)

BasicItem.jvm_getProducedBy_0 <- function(this) {
        return(this$producedBy)
}
JR.defineMethod(BasicItem.jclass, "jm_getProducedBy_0", BasicItem.jvm_getProducedBy_0)

BasicItem.jvm_getProductionDate_0 <- function(this) {
        return(this$productionDate)
}
JR.defineMethod(BasicItem.jclass, "jm_getProductionDate_0", BasicItem.jvm_getProductionDate_0)

BasicItem.jvm_getStartProductionDate_0 <- function(this) {
        return(this$startProductionDate)
}
JR.defineMethod(BasicItem.jclass, "jm_getStartProductionDate_0", BasicItem.jvm_getStartProductionDate_0)

BasicItem.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(BasicItem.jclass, "jm_getDescription_0", BasicItem.jvm_getDescription_0)

BasicItem.jvm_getKeywords_0 <- function(this) {
        return(this$keywords)
}
JR.defineMethod(BasicItem.jclass, "jm_getKeywords_0", BasicItem.jvm_getKeywords_0)

BasicItem.jvm_getCategory_0 <- function(this) {
        return(this$category)
}
JR.defineMethod(BasicItem.jclass, "jm_getCategory_0", BasicItem.jvm_getCategory_0)

BasicItem.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(BasicItem.jclass, "jm_getType_0", BasicItem.jvm_getType_0)

BasicItem.jvm_getSmallImage_0 <- function(this) {
        return(this$smallImage)
}
JR.defineMethod(BasicItem.jclass, "jm_getSmallImage_0", BasicItem.jvm_getSmallImage_0)

BasicItem.jvm_getMediumImage_0 <- function(this) {
        return(this$mediumImage)
}
JR.defineMethod(BasicItem.jclass, "jm_getMediumImage_0", BasicItem.jvm_getMediumImage_0)

BasicItem.jvm_getLargeImage_0 <- function(this) {
        return(this$largeImage)
}
JR.defineMethod(BasicItem.jclass, "jm_getLargeImage_0", BasicItem.jvm_getLargeImage_0)

BasicItem.jvm_getTimeEntered_0 <- function(this) {
        return(this$timeEntered)
}
JR.defineMethod(BasicItem.jclass, "jm_getTimeEntered_0", BasicItem.jvm_getTimeEntered_0)

BasicItem.jvm_getLastModified_0 <- function(this) {
        return(this$lastModified)
}
JR.defineMethod(BasicItem.jclass, "jm_getLastModified_0", BasicItem.jvm_getLastModified_0)

BasicItem.jvm_getPrice_0 <- function(this) {
        return(this$price)
}
JR.defineMethod(BasicItem.jclass, "jm_getPrice_0", BasicItem.jvm_getPrice_0)

BasicItem.jvm_getComment_0 <- function(this) {
        return(this$comment)
}
JR.defineMethod(BasicItem.jclass, "jm_getComment_0", BasicItem.jvm_getComment_0)

BasicItem.jvm_getCustoms_0 <- function(this) {
        return(this$customs)
}
JR.defineMethod(BasicItem.jclass, "jm_getCustoms_0", BasicItem.jvm_getCustoms_0)

BasicItem.jvm_getDownloads_0 <- function(this) {
        return(this$downloads)
}
JR.defineMethod(BasicItem.jclass, "jm_getDownloads_0", BasicItem.jvm_getDownloads_0)

BasicItem.jvm_getGroups_0 <- function(this) {
        return(this$groups)
}
JR.defineMethod(BasicItem.jclass, "jm_getGroups_0", BasicItem.jvm_getGroups_0)

BasicItem.jvm_getOptions_0 <- function(this) {
        return(this$options)
}
JR.defineMethod(BasicItem.jclass, "jm_getOptions_0", BasicItem.jvm_getOptions_0)

BasicItem.jvm_getPermissions_0 <- function(this) {
        return(this$permissions)
}
JR.defineMethod(BasicItem.jclass, "jm_getPermissions_0", BasicItem.jvm_getPermissions_0)

BasicItem.jvm_getSpecials_0 <- function(this) {
        return(this$specials)
}
JR.defineMethod(BasicItem.jclass, "jm_getSpecials_0", BasicItem.jvm_getSpecials_0)

BasicItem.jvm_setDownloadable_1 <- function(this, downloadable) {
        this$downloadable <- downloadable
}
JR.defineMethod(BasicItem.jclass, "jm_setDownloadable_1", BasicItem.jvm_setDownloadable_1)

BasicItem.jvm_isDownloadable_0 <- function(this) {
        return(this$downloadable)
}
JR.defineMethod(BasicItem.jclass, "jm_isDownloadable_0", BasicItem.jvm_isDownloadable_0)

BasicItem.jvm_getEnabled_0 <- function(this) {
        return(this$enabled)
}
JR.defineMethod(BasicItem.jclass, "jm_getEnabled_0", BasicItem.jvm_getEnabled_0)

BasicItem.jvm_getTotal_0 <- function(this) {
        itemTotal <- Money.jnew_1(this$price)
        JR.send(itemTotal, "jm_multiply_1", JR.send(this$number, "jm_intValue_0"))
        return(itemTotal)
}
JR.defineMethod(BasicItem.jclass, "jm_getTotal_0", BasicItem.jvm_getTotal_0)

BasicItem.jvm_toHashMap_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toHashMap")
        }
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "ID"), this$itemId)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "NUMBER"), this$number)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "INBASKETS"), this$inBaskets)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "WEIGHT"), this$weight)
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENABLE"), this$enabled)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "NEWORUSED"), this$newOrUsed)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "SUMMARY"), this$summary)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "DISTRIBUTOR"), this$distributor)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "IDUSEDBYDISTRIBUTOR"), this$idUsedByDistributor)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "PRODUCEDBY"), this$producedBy)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "PRODUCTIONDATE"), this$productionDate)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "STARTPRODUCTIONDATE"), this$startProductionDate)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "DESCRIPTION"), this$description)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "KEYWORDS"), this$keywords)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "CATEGORY"), this$category)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "TYPE"), this$type)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "SMALLIMAGE"), this$smallImage)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "MEDIUMIMAGE"), this$mediumImage)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "LARGEIMAGE"), this$largeImage)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "PRICE"), JR.toString(this$price))
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "COMMENT"), this$comment)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "CUSTOMS"), this$customs)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "DOWNLOADS"), JR.send(this, "jm_getDownloads_0"))
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "GROUPS"), this$groups)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "OPTIONS"), this$options)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "PERMISSIONS"), this$permissions)
        JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "SPECIALS"), this$specials)
        return(hashMap)
}
JR.defineMethod(BasicItem.jclass, "jm_toHashMap_0", BasicItem.jvm_toHashMap_0)

BasicItem.jvm_toVector_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toVector")
        }
        values <- BasicArrayListD.jnew_0()
        JR.send(values, "jm_add_1", this$itemId)
        JR.send(values, "jm_add_1", this$number)
        JR.send(values, "jm_add_1", this$inBaskets)
        JR.send(values, "jm_add_1", this$weight)
        JR.send(values, "jm_add_1", this$enabled)
        JR.send(values, "jm_add_1", this$newOrUsed)
        JR.send(values, "jm_add_1", this$summary)
        JR.send(values, "jm_add_1", this$distributor)
        JR.send(values, "jm_add_1", this$idUsedByDistributor)
        JR.send(values, "jm_add_1", this$producedBy)
        JR.send(values, "jm_add_1", this$productionDate)
        JR.send(values, "jm_add_1", this$startProductionDate)
        JR.send(values, "jm_add_1", this$description)
        JR.send(values, "jm_add_1", this$keywords)
        JR.send(values, "jm_add_1", this$category)
        JR.send(values, "jm_add_1", this$type)
        JR.send(values, "jm_add_1", JR.send(this, "jm_getSmallImage_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getMediumImage_0"))
        JR.send(values, "jm_add_1", JR.send(this, "jm_getLargeImage_0"))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", JR.toString(this$price))
        JR.send(values, "jm_add_1", this$comment)
        JR.send(values, "jm_add_1", this$customs)
        JR.send(values, "jm_add_1", JR.send(this, "jm_getDownloads_0"))
        JR.send(values, "jm_add_1", this$groups)
        JR.send(values, "jm_add_1", this$options)
        JR.send(values, "jm_add_1", this$permissions)
        JR.send(values, "jm_add_1", this$specials)
        return(values)
}
JR.defineMethod(BasicItem.jclass, "jm_toVector_0", BasicItem.jvm_toVector_0)

BasicItem.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getId_0"))
}
JR.defineMethod(BasicItem.jclass, "jm_getKey_0", BasicItem.jvm_getKey_0)



