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
# package views.admin.inventory

InventoryItemView.jclass <- JR.newClass("InventoryItemView", function() HttpStoreComponentView.jclass, function() list(RequestMapInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, request = NULL, imageFileName = NULL, mediaData = NULL, itemInterface = NULL, downloadableItemVector = NULL, requestHashMap = NULL), FALSE)
InventoryItemView.jcell_TYPE_ID <- 0
InventoryItemView.jclinitDone <- FALSE
InventoryItemView.jclinit <- function() {
    if (!InventoryItemView.jclinitDone) {
        InventoryItemView.jclinitDone <<- TRUE
        InventoryItemView.jcell_TYPE_ID <<- 10
    }
    invisible(NULL)
}
InventoryItemView.jstatic_TYPE_ID <- function() { InventoryItemView.jclinit(); InventoryItemView.jcell_TYPE_ID }
InventoryItemView.jsetstatic_TYPE_ID <- function(jvalue) { InventoryItemView.jclinit(); InventoryItemView.jcell_TYPE_ID <<- jvalue; invisible(jvalue) }

InventoryItemView.jfields <- function(this) {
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

InventoryItemView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        InventoryItemView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
InventoryItemView.jnew_1 <- function(jp1) { this <- JR.newObject(InventoryItemView.jclass); InventoryItemView.jinit_1(this, jp1); this }

InventoryItemView.jinit_2 <- function(this, transformInfoInterface, empty) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        InventoryItemView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
    invisible(this)
}
InventoryItemView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InventoryItemView.jclass); InventoryItemView.jinit_2(this, jp1, jp2); this }

InventoryItemView.jvm_getTypeId_0 <- function(this) {
        return(InventoryItemView.jstatic_TYPE_ID())
}
JR.defineMethod(InventoryItemView.jclass, "jm_getTypeId_0", InventoryItemView.jvm_getTypeId_0)

InventoryItemView.jvm_getFormData_0 <- function(this) {
        JR.send(this, "jm_setRequestHashMap_1", JR.send(MultipartRequestParams.jnew_1(this$request), "jm_toHashMap_0"))
        imageFileItemObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
        if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", imageFileItemObject)) {
            fileItem <- imageFileItemObject
            if (!is.null(fileItem) && JR.send(fileItem, "jm_getSize_0") > 1) {
                this$imageFileName <- JR.send(HttpRequestUtil.jm_getInstance_0(), "jm_generateFileName_1", JR.send(fileItem, "jm_getName_0"))
                pathData <- AbPathData.jm_getInstance_0()
                pathUtil <- PathUtil.jm_getInstance_0()
                this$mediaData <- MediaData.jm_get_1(JR.send(pathData, "jm_getExtension_1", this$imageFileName))
                this$imageFileName <- JR.send(pathUtil, "jm_getWithoutExtension_1", this$imageFileName)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Uploaded File Data: ")
                    JR.send(stringBuffer, "jm_append_1", this$imageFileName)
                    JR.send(stringBuffer, "jm_append_1", " Extension: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(this$mediaData, "jm_getName_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "getFormData()")
                }
            }
        }
        this$itemInterface <- BasicItem.jnew_1(JR.send(this, "jm_getRequestHashMap_0"))
}
JR.defineMethod(InventoryItemView.jclass, "jm_getFormData_0", InventoryItemView.jvm_getFormData_0)

InventoryItemView.jvm_addDomNodeInterfaces_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        downloadableItem <- NULL
        size <- JR.send(this$downloadableItemVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            downloadableItem <- JR.send(this$downloadableItemVector, "jm_get_1", index)
            JR.send(vector, "jm_add_1", DownloadableItemView.jnew_1(downloadableItem))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_addDomNodeInterface_1", BasicItemView.jnew_2(this$itemInterface, vector))
}
JR.defineMethod(InventoryItemView.jclass, "jm_addDomNodeInterfaces_0", InventoryItemView.jvm_addDomNodeInterfaces_0)

InventoryItemView.jvm_getItemInterface_0 <- function(this) {
        return(this$itemInterface)
}
JR.defineMethod(InventoryItemView.jclass, "jm_getItemInterface_0", InventoryItemView.jvm_getItemInterface_0)

InventoryItemView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(InventoryItemView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryItemView.jclass, "jm_view_0", InventoryItemView.jvm_view_0)

InventoryItemView.jvm_processImageFiles_0 <- function(this) {
        set <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_keySet_0")
        fieldNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(fieldNameArray)
        {
            index <- 0
            while (index < size) {
            fieldName <- JR.aget(fieldNameArray, index)
            if (JR.compareTo(fieldName, JR.get(this$basicItemData, "IMAGE")) == 0) {
                storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
                inventoryUploadMediaUtil <- InventoryUploadMediaUtil.jnew_2(storeFrontInterface, this$itemInterface)
                fileItem <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
                this$itemInterface <- JR.send(inventoryUploadMediaUtil, "jm_saveFiles_3", JR.send(fileItem, "jm_get_0"), this$imageFileName, this$mediaData)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InventoryItemView.jclass, "jm_processImageFiles_0", InventoryItemView.jvm_processImageFiles_0)

InventoryItemView.jvm_setRequestHashMap_1 <- function(this, requestHashMap) {
        this$requestHashMap <- requestHashMap
}
JR.defineMethod(InventoryItemView.jclass, "jm_setRequestHashMap_1", InventoryItemView.jvm_setRequestHashMap_1)

InventoryItemView.jvm_getRequestHashMap_0 <- function(this) {
        return(this$requestHashMap)
}
JR.defineMethod(InventoryItemView.jclass, "jm_getRequestHashMap_0", InventoryItemView.jvm_getRequestHashMap_0)



