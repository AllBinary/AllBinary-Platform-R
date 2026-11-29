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
# package views.admin.inventory.download

DownloadableInventoryItemView.jclass <- JR.newClass("DownloadableInventoryItemView", function() HttpStoreComponentView.jclass, function() list(RequestMapInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, request = NULL, id = NULL, itemInterface = NULL, downloadableItem = NULL, requestHashMap = NULL), FALSE)
DownloadableInventoryItemView.jcell_TYPE_ID <- 0
DownloadableInventoryItemView.jclinitDone <- FALSE
DownloadableInventoryItemView.jclinit <- function() {
    if (!DownloadableInventoryItemView.jclinitDone) {
        DownloadableInventoryItemView.jclinitDone <<- TRUE
        DownloadableInventoryItemView.jcell_TYPE_ID <<- 11
    }
    invisible(NULL)
}
DownloadableInventoryItemView.jstatic_TYPE_ID <- function() { DownloadableInventoryItemView.jclinit(); DownloadableInventoryItemView.jcell_TYPE_ID }
DownloadableInventoryItemView.jsetstatic_TYPE_ID <- function(jvalue) { DownloadableInventoryItemView.jclinit(); DownloadableInventoryItemView.jcell_TYPE_ID <<- jvalue; invisible(jvalue) }

DownloadableInventoryItemView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

DownloadableInventoryItemView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        DownloadableInventoryItemView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
DownloadableInventoryItemView.jnew_1 <- function(jp1) { this <- JR.newObject(DownloadableInventoryItemView.jclass); DownloadableInventoryItemView.jinit_1(this, jp1); this }

DownloadableInventoryItemView.jinit_2 <- function(this, transformInfoInterface, empty) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        DownloadableInventoryItemView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
    invisible(this)
}
DownloadableInventoryItemView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DownloadableInventoryItemView.jclass); DownloadableInventoryItemView.jinit_2(this, jp1, jp2); this }

DownloadableInventoryItemView.jvm_getTypeId_0 <- function(this) {
        return(DownloadableInventoryItemView.jstatic_TYPE_ID())
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_getTypeId_0", DownloadableInventoryItemView.jvm_getTypeId_0)

DownloadableInventoryItemView.jvm_getFormData_0 <- function(this) {
        JR.send(this, "jm_setRequestHashMap_1", JR.send(MultipartRequestParams.jnew_1(this$request), "jm_toHashMap_0"))
        this$id <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "ID"))
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_getFormData_0", DownloadableInventoryItemView.jvm_getFormData_0)

DownloadableInventoryItemView.jvm_addDomNodeInterfaces_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        if (!is.null(this$downloadableItem)) {
            JR.send(vector, "jm_add_1", DownloadableItemView.jnew_1(this$downloadableItem))
        }
        JR.send(this, "jm_addDomNodeInterface_1", BasicItemView.jnew_2(this$itemInterface, vector))
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_addDomNodeInterfaces_0", DownloadableInventoryItemView.jvm_addDomNodeInterfaces_0)

DownloadableInventoryItemView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(DownloadableInventoryItemView.jclass, this, "jm_view_0"))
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
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_view_0", DownloadableInventoryItemView.jvm_view_0)

DownloadableInventoryItemView.jvm_processFile_1 <- function(this, fileItem) {
        fileName <- JR.send(fileItem, "jm_getName_0")
        fullPath <- JR.send(this, "jm_getItemFilePath_0")
        itemResourceFile <- AbFile.jm_createAbFile_1(fullPath)
        JR.send(itemResourceFile, "jm_mkdir_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", fullPath)
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(this$logUtil, "jm_putF_3", JR.concat("FileName: ", JR.str(fileName)), this, "processFile()")
        file <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
        JR.send(this$logUtil, "jm_putF_3", JR.send(file, "jm_getPath_0"), this, "processFiles()")
        JR.send(file, "jm_createNewFile_0")
        byteArray <- JR.send(fileItem, "jm_get_0")
        JR.send(FileUtil.jm_getInstance_0(), "jm_write_2", ByteArrayInputStream.jnew_1(byteArray), file)
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_processFile_1", DownloadableInventoryItemView.jvm_processFile_1)

DownloadableInventoryItemView.jvm_unzip_1 <- function(this, fileItem) {
        fileName <- JR.send(fileItem, "jm_getName_0")
        fullPath <- JR.send(this, "jm_getItemFilePath_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", fullPath)
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(this$logUtil, "jm_putF_3", JR.concat("FileName: ", JR.str(fileName)), this, "unzip()")
        file <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
        JR.send(this$logUtil, "jm_putF_3", JR.send(file, "jm_getPath_0"), this, "unzip()")
        JR.send(ZipFileUtil.jm_getInstance_0(), "jm_unzip_3", fullPath, file, fileName)
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_unzip_1", DownloadableInventoryItemView.jvm_unzip_1)

DownloadableInventoryItemView.jvm_getItemFilePath_0 <- function(this) {
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        filePathData <- FilePathData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0"))
        JR.send(stringBuffer, "jm_appendchar_1", JR.get(filePathData, "SEPARATORCHAR"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getId_0"))
        JR.send(stringBuffer, "jm_appendchar_1", JR.get(filePathData, "SEPARATORCHAR"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$downloadableItem, "jm_getId_0"))
        JR.send(stringBuffer, "jm_appendchar_1", JR.get(filePathData, "SEPARATORCHAR"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_getItemFilePath_0", DownloadableInventoryItemView.jvm_getItemFilePath_0)

DownloadableInventoryItemView.jvm_setRequestHashMap_1 <- function(this, requestHashMap) {
        this$requestHashMap <- requestHashMap
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_setRequestHashMap_1", DownloadableInventoryItemView.jvm_setRequestHashMap_1)

DownloadableInventoryItemView.jvm_getRequestHashMap_0 <- function(this) {
        return(this$requestHashMap)
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_getRequestHashMap_0", DownloadableInventoryItemView.jvm_getRequestHashMap_0)

DownloadableInventoryItemView.jvm_getDownloadableItem_0 <- function(this) {
        return(this$downloadableItem)
}
JR.defineMethod(DownloadableInventoryItemView.jclass, "jm_getDownloadableItem_0", DownloadableInventoryItemView.jvm_getDownloadableItem_0)



