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
# package org.allbinary.business.user.commerce.inventory.item.download

DownloadableItemView.jclass <- JR.newClass("DownloadableItemView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, downloadableItem = NULL), FALSE)
DownloadableItemView.jclinitDone <- FALSE
DownloadableItemView.jclinit <- function() {
    if (!DownloadableItemView.jclinitDone) {
        DownloadableItemView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadableItemView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DownloadableItemView.jinit_1 <- function(this, downloadableItem) {
    JObject.jinit_0(this)
    DownloadableItemView.jfields(this)
        this$downloadableItem <- downloadableItem
    invisible(this)
}
DownloadableItemView.jnew_1 <- function(jp1) { this <- JR.newObject(DownloadableItemView.jclass); DownloadableItemView.jinit_1(this, jp1); this }

DownloadableItemView.jvm_toXmlNode_1 <- function(this, document) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toXmlNode")
        }
        hashMap <- JR.send(this$downloadableItem, "jm_toHashMap_0")
        totalTime <- JR.send(JR.send(this$downloadableItem, "jm_getValidTime_0"), "jm_longValue_0")
        calendar <- Calendar.jm_getInstance_0()
        year <- JR.send(calendar, "jm_get_1", Calendar.jstatic_YEAR())
        month <- JR.send(calendar, "jm_get_1", Calendar.jstatic_MONTH())
        day <- JR.send(calendar, "jm_get_1", Calendar.jstatic_DAY_OF_MONTH())
        hour <- JR.send(calendar, "jm_get_1", Calendar.jstatic_HOUR())
        minute <- JR.send(calendar, "jm_get_1", Calendar.jstatic_MINUTE())
        second <- JR.send(calendar, "jm_get_1", Calendar.jstatic_SECOND())
        JR.send(calendar, "jm_setTimeInMillis_1", JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") + totalTime))
        yearDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_YEAR())
        monthDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_MONTH())
        dayDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_DAY_OF_MONTH())
        hourDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_HOUR())
        minuteDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_MINUTE())
        secondDelta <- JR.send(calendar, "jm_get_1", Calendar.jstatic_SECOND())
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_YEARS(), Integer.jm_valueOf_1(JR.i32(yearDelta - year)))
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_MONTHS(), Integer.jm_valueOf_1(JR.i32(monthDelta - month)))
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_DAYS(), Integer.jm_valueOf_1(JR.i32(dayDelta - day)))
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_HOURS(), Integer.jm_valueOf_1(JR.i32(hourDelta - hour)))
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_MINUTES(), Integer.jm_valueOf_1(JR.i32(minuteDelta - minute)))
        JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_VALID_TIME_SECONDS(), Integer.jm_valueOf_1(JR.i32(secondDelta - second)))
        keySet <- JR.send(hashMap, "jm_keySet_0")
        node <- JR.send(document, "jm_createElement_1", DownloadItemData.jstatic_NAME())
        stringUtil <- StringUtil.jm_getInstance_0()
        nameArray <- JR.send(keySet, "jm_toArray_0")
        size <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size) {
            name <- JR.aget(nameArray, index)
            value <- JR.send(hashMap, "jm_get_1", name)
            value <- JR.send(stringUtil, "jm_getNonNull_1", value)
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(DownloadableItemView.jclass, "jm_toXmlNode_1", DownloadableItemView.jvm_toXmlNode_1)

DownloadableItemView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DownloadableItemView.jclass, "jm_toXmlDoc_0", DownloadableItemView.jvm_toXmlDoc_0)

DownloadableItemView.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DownloadableItemView.jclass, "jm_view_0", DownloadableItemView.jvm_view_0)



