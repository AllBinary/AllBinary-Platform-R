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

AddFileValidationView.jclass <- JR.newClass("AddFileValidationView", function() DownloadableInventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL), FALSE)
AddFileValidationView.jcell_ADDPRODUCT <- NULL
AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE <- NULL
AddFileValidationView.jclinitDone <- FALSE
AddFileValidationView.jclinit <- function() {
    if (!AddFileValidationView.jclinitDone) {
        AddFileValidationView.jclinitDone <<- TRUE
        AddFileValidationView.jcell_ADDPRODUCT <<- "Finish"
        AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE <<- "Add Another"
    }
    invisible(NULL)
}
AddFileValidationView.jstatic_ADDPRODUCT <- function() { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDPRODUCT }
AddFileValidationView.jsetstatic_ADDPRODUCT <- function(jvalue) { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDPRODUCT <<- jvalue; invisible(jvalue) }
AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE <- function() { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE }
AddFileValidationView.jsetstatic_ADDANOTHERDOWNLOADABLE <- function(jvalue) { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE <<- jvalue; invisible(jvalue) }

AddFileValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
}

AddFileValidationView.jinit_1 <- function(this, transformInfoInterface) {
        DownloadableInventoryItemView.jinit_1(this, transformInfoInterface)
        AddFileValidationView.jfields(this)
    invisible(this)
}
AddFileValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(AddFileValidationView.jclass); AddFileValidationView.jinit_1(this, jp1); this }

AddFileValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            command <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", command) || (JR.compareTo(command, AddFileValidationView.jstatic_ADDPRODUCT()) != 0 && JR.compareTo(command, AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE()) != 0)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Invalid AdminCommand=", JR.str(command)), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            jcaught2 <- tryCatch({
                inventoryEntity <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
                this$itemInterface <- JR.send(inventoryEntity, "jm_getItem_1", this$id)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, MoneyException.jclass)) {
                    e <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_put_4", "Existing Item With MoneyException", this, JR.get(this$commonStrings, "IS_VALID"), e)
                }
                } else JR.throw(jcaught2)
            }
            if (is.null(this$itemInterface)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Item Does Not Exist", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (JR.same(JR.send(BasicItemValidation.jnew_1(this$itemInterface), "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "BasicItem is not valid", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
            fullCategory <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", URLGLOBALS.jm_getWebappPath_0()), "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")), "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0")))
            categoryFile <- AbFile.jm_createAbFile_1(fullCategory)
            if (!JR.send(categoryFile, "jm_isDirectory_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Category Does Not Exist: ", JR.str(fullCategory)), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            downloadableFileObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_FILE())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", downloadableFileObject)) {
                fileItem <- downloadableFileObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                HttpFileUploadUtil.jm_log_1(fileItem)
                if (JR.same(JR.send(this, "jm_isValid_2", fileName, size), FALSE)) {
                    return(FALSE)
                } else {
                    JR.send(this, "jm_processFile_1", fileItem)
                    JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_put_2", DownloadItemData.jstatic_SIZE(), JR.str(size))
                }
            } else {
                JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_remove_1", DownloadItemData.jstatic_FILE())
            }
            licenseFileObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_LICENSE_FILE())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", licenseFileObject)) {
                fileItem <- licenseFileObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                HttpFileUploadUtil.jm_log_1(fileItem)
                if (JR.same(JR.send(this, "jm_isValid_2", fileName, size), FALSE)) {
                    invisible(NULL)
                } else {
                    JR.send(this, "jm_processFile_1", fileItem)
                }
            } else {
                JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_remove_1", DownloadItemData.jstatic_LICENSE_FILE())
            }
            extraFilesObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_EXTRA_FILES())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", extraFilesObject)) {
                fileItem <- extraFilesObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                HttpFileUploadUtil.jm_log_1(fileItem)
                if (JR.same(JR.send(this, "jm_isValid_2", fileName, size), FALSE)) {
                    invisible(NULL)
                } else {
                    JR.send(this, "jm_processFile_1", fileItem)
                    JR.send(this, "jm_unzip_1", fileItem)
                }
            } else {
                JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_remove_1", DownloadItemData.jstatic_EXTRA_FILES())
            }
            hashMap <- JR.send(this, "jm_getRequestHashMap_0")
            JR.send(hashMap, "jm_put_2", JR.get(this$basicItemData, "ID"), JR.send(this$itemInterface, "jm_getId_0"))
            licenseObject <- JR.send(hashMap, "jm_get_1", DownloadItemData.jstatic_LICENSE_FILE())
            if (!is.null(licenseObject)) {
                JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_LICENSE_FILE(), JR.send((licenseObject), "jm_getName_0"))
            } else {
                JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_LICENSE_FILE(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            }
            fileObject <- JR.send(hashMap, "jm_get_1", DownloadItemData.jstatic_FILE())
            if (!is.null(fileObject)) {
                JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_FILE(), JR.send((fileObject), "jm_getName_0"))
            } else {
                JR.send(hashMap, "jm_put_2", DownloadItemData.jstatic_FILE(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            }
            this$downloadableItem <- DownloadableItem.jnew_1(hashMap)
            downloadableItemValidation <- DownloadableItemValidation.jnew_1(this$downloadableItem)
            if (JR.same(JR.send(downloadableItemValidation, "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "DownloadableItem is not valid", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Exception in validation", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddFileValidationView.jclass, "jm_isValid_0", AddFileValidationView.jvm_isValid_0)

AddFileValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddFileValidationView.jclass, "jm_toValidationInfoDoc_0", AddFileValidationView.jvm_toValidationInfoDoc_0)

AddFileValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddFileValidationView.jclass, "jm_toValidationInfoNode_1", AddFileValidationView.jvm_toValidationInfoNode_1)

AddFileValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            command <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", command) || (JR.compareTo(command, AddFileValidationView.jstatic_ADDPRODUCT()) != 0 && JR.compareTo(command, AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE()) != 0)) {
                return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            }
            if (is.null(this$itemInterface)) {
                ITEM_NOT_FOUND <- "Item Does Not Exist"
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", ITEM_NOT_FOUND, this, "validationInfo()")
                }
                return(ITEM_NOT_FOUND)
            }
            basicItemValidation <- BasicItemValidation.jnew_1(this$itemInterface)
            if (JR.same(JR.send(basicItemValidation, "jm_isValid_0"), FALSE)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(basicItemValidation, "jm_validationInfo_0"))
                JR.send(stringBuffer, "jm_append_1", "<br/>")
            }
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
            fullCategory <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", URLGLOBALS.jm_getWebappPath_0()), "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")), "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0")))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Category: ", JR.str(fullCategory)), this, "validationInfo()")
            }
            categoryFile <- AbFile.jm_createAbFile_1(fullCategory)
            if (!JR.send(categoryFile, "jm_isDirectory_0")) {
                JR.send(stringBuffer, "jm_append_1", "Category ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0"))
                JR.send(stringBuffer, "jm_append_1", " does not exist.")
                JR.send(stringBuffer, "jm_append_1", "<br />")
            }
            downloadableFileObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_FILE())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", downloadableFileObject)) {
                fileItem <- downloadableFileObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                JR.send(this, "jm_validationInfo_3", stringBuffer, fileName, size)
            } else {
                JR.send(stringBuffer, "jm_append_1", "Download File Missing")
                JR.send(stringBuffer, "jm_append_1", "<br/>")
            }
            licenseFileObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_LICENSE_FILE())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", licenseFileObject)) {
                fileItem <- licenseFileObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                JR.send(this, "jm_validationInfo_3", stringBuffer, fileName, size)
            } else {
                invisible(NULL)
            }
            extraFilesObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", DownloadItemData.jstatic_EXTRA_FILES())
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", extraFilesObject)) {
                fileItem <- extraFilesObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                JR.send(this, "jm_validationInfo_3", stringBuffer, fileName, size)
            } else {
                invisible(NULL)
            }
            if (!is.null(this$downloadableItem)) {
                downloadableItemValidation <- DownloadableItemValidation.jnew_1(this$downloadableItem)
                if (JR.same(JR.send(downloadableItemValidation, "jm_isValid_0"), FALSE)) {
                    log <- JR.send(downloadableItemValidation, "jm_validationInfo_0")
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        JR.send(this$logUtil, "jm_putF_3", log, this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    JR.send(stringBuffer, "jm_append_1", log)
                    JR.send(stringBuffer, "jm_append_1", "<br/>")
                }
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Getting Validation Info")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddFileValidationView.jclass, "jm_validationInfo_0", AddFileValidationView.jvm_validationInfo_0)

AddFileValidationView.jvm_isValid_2 <- function(this, fileName, size) {
        fileData <- FileData.jm_getInstance_0()
        if (size > JR.get(fileData, "MINDOWNLOADABLEFILESIZE")) {
            if (size < JR.get(fileData, "MAXDOWNLOADABLEFILESIZE")) {
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", "File name is not valid: ")
                        JR.send(stringBuffer, "jm_append_1", fileName)
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    return(FALSE)
                } else {
                    invisible(NULL)
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "File Size To Large: ")
                    JR.send(stringBuffer, "jm_appendlong_1", size)
                    JR.send(stringBuffer, "jm_append_1", ">")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXDOWNLOADABLEFILESIZE"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "File Size To Small: ")
                JR.send(stringBuffer, "jm_appendlong_1", size)
                JR.send(stringBuffer, "jm_append_1", ">")
                JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINDOWNLOADABLEFILESIZE"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(AddFileValidationView.jclass, "jm_isValid_2", AddFileValidationView.jvm_isValid_2)

AddFileValidationView.jvm_validationInfo_3 <- function(this, stringBuffer, fileName, size) {
        fileData <- FileData.jm_getInstance_0()
        if (size > JR.get(fileData, "MINDOWNLOADABLEFILESIZE")) {
            if (size < JR.get(fileData, "MAXDOWNLOADABLEFILESIZE")) {
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                    JR.send(stringBuffer, "jm_append_1", "File Name must be more than ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINLEN"))
                    JR.send(stringBuffer, "jm_append_1", " and less than ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXLEN"))
                    JR.send(stringBuffer, "jm_append_1", " characters in length: ")
                    JR.send(stringBuffer, "jm_append_1", fileName)
                    JR.send(stringBuffer, "jm_append_1", "<br/>")
                } else {
                    invisible(NULL)
                }
            } else {
                JR.send(stringBuffer, "jm_append_1", "File Is Not The Right Size. ")
                JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINDOWNLOADABLEFILESIZE"))
                JR.send(stringBuffer, "jm_append_1", "< >")
                JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXDOWNLOADABLEFILESIZE"))
                JR.send(stringBuffer, "jm_append_1", "<br/>")
            }
        }
}
JR.defineMethod(AddFileValidationView.jclass, "jm_validationInfo_3", AddFileValidationView.jvm_validationInfo_3)

AddFileValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddFileValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddFileValidationView.jclass, "jm_getTransformInfoInterface_0", AddFileValidationView.jvm_getTransformInfoInterface_0)



