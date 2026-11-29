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

UpdateFileValidationView.jclass <- JR.newClass("UpdateFileValidationView", function() InventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
UpdateFileValidationView.jcell_UPDATEPRODUCT <- NULL
UpdateFileValidationView.jclinitDone <- FALSE
UpdateFileValidationView.jclinit <- function() {
    if (!UpdateFileValidationView.jclinitDone) {
        UpdateFileValidationView.jclinitDone <<- TRUE
        UpdateFileValidationView.jcell_UPDATEPRODUCT <<- JR.get(CommonStrings.jm_getInstance_0(), "UPDATE")
    }
    invisible(NULL)
}
UpdateFileValidationView.jstatic_UPDATEPRODUCT <- function() { UpdateFileValidationView.jclinit(); UpdateFileValidationView.jcell_UPDATEPRODUCT }
UpdateFileValidationView.jsetstatic_UPDATEPRODUCT <- function(jvalue) { UpdateFileValidationView.jclinit(); UpdateFileValidationView.jcell_UPDATEPRODUCT <<- jvalue; invisible(jvalue) }

UpdateFileValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

UpdateFileValidationView.jinit_1 <- function(this, transformInfoInterface) {
        InventoryItemView.jinit_1(this, transformInfoInterface)
        UpdateFileValidationView.jfields(this)
    invisible(this)
}
UpdateFileValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(UpdateFileValidationView.jclass); UpdateFileValidationView.jinit_1(this, jp1); this }

UpdateFileValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            command <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
            if (is.null(command) || JR.compareTo(command, UpdateFileValidationView.jstatic_UPDATEPRODUCT()) != 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Invalid AdminCommand=", JR.str(command)), this, JR.get(this$commonStrings, "IS_VALID"))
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
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0"))
            fullCategory <- JR.toString(stringBuffer)
            categoryFile <- AbFile.jm_createAbFile_1(fullCategory)
            if (!JR.send(categoryFile, "jm_isDirectory_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Category Does Not Exist: ", JR.str(fullCategory)), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            inventoryEntity <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            if (is.null(JR.send(inventoryEntity, "jm_getItem_1", JR.send(this$itemInterface, "jm_getId_0")))) {
                return(FALSE)
            }
            anyType <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", anyType)) {
                fileItem <- anyType
                size <- JR.send(fileItem, "jm_getSize_0")
                fileName <- JR.send(fileItem, "jm_getName_0")
                HttpFileUploadUtil.jm_log_1(fileItem)
                if (JR.same(JR.send(this, "jm_isValid_2", fileName, size), FALSE)) {
                    return(FALSE)
                }
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_put_4", "Exception in validation", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_isValid_0", UpdateFileValidationView.jvm_isValid_0)

UpdateFileValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_toValidationInfoDoc_0", UpdateFileValidationView.jvm_toValidationInfoDoc_0)

UpdateFileValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_toValidationInfoNode_1", UpdateFileValidationView.jvm_toValidationInfoNode_1)

UpdateFileValidationView.jvm_validationInfo_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        command <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
        if (is.null(command) || JR.compareTo(command, UpdateFileValidationView.jstatic_UPDATEPRODUCT()) != 0) {
            return(JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        }
        JR.send(stringBuffer, "jm_append_1", JR.send(BasicItemValidation.jnew_1(this$itemInterface), "jm_validationInfo_0"))
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        fullCategory <- JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")))), JR.str(JR.send(this$itemInterface, "jm_getCategory_0")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Category: ", JR.str(fullCategory)), this, "validationInfo()")
        }
        jcaught1 <- tryCatch({
            if (is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", JR.send(this$itemInterface, "jm_getId_0")))) {
                JR.send(stringBuffer, "jm_append_1", "Item does not exist.<br>")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, MoneyException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Existing Item With MoneyException", this, "validationInfo()")
            }
            } else JR.throw(jcaught1)
        }
        anyType <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
        if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", anyType)) {
            fileItem <- anyType
            size <- JR.send(fileItem, "jm_getSize_0")
            fileName <- JR.send(fileItem, "jm_getName_0")
            fileItemFieldName <- JR.send(fileItem, "jm_getFieldName_0")
            JR.send(this, "jm_validationInfo_4", stringBuffer, fileName, fileItemFieldName, size)
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_validationInfo_0", UpdateFileValidationView.jvm_validationInfo_0)

UpdateFileValidationView.jvm_isValid_2 <- function(this, fileName, size) {
        fileData <- FileData.jm_getInstance_0()
        if (size > JR.get(fileData, "MINIMAGEFILESIZE")) {
            if (size < JR.get(fileData, "MAXIMAGEFILESIZE")) {
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                    return(FALSE)
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "File Size To Large: ")
                    JR.send(stringBuffer, "jm_appendlong_1", size)
                    JR.send(stringBuffer, "jm_append_1", ">")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXIMAGEFILESIZE"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            JR.send(this, "jm_processImageFiles_0")
        }
        return(TRUE)
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_isValid_2", UpdateFileValidationView.jvm_isValid_2)

UpdateFileValidationView.jvm_validationInfo_4 <- function(this, stringBuffer, fileName, fileItemFieldName, size) {
        fileData <- FileData.jm_getInstance_0()
        if (size > JR.get(fileData, "MINIMAGEFILESIZE")) {
            if (JR.compareTo(fileItemFieldName, JR.get(this$basicItemData, "IMAGE")) == 0) {
                if (size < JR.get(fileData, "MAXIMAGEFILESIZE")) {
                    if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                        JR.send(stringBuffer, "jm_append_1", "FileName must be >")
                        JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINLEN"))
                        JR.send(stringBuffer, "jm_append_1", "and <")
                        JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXLEN"))
                        JR.send(stringBuffer, "jm_append_1", "<br />")
                    }
                } else {
                    JR.send(stringBuffer, "jm_append_1", "Image File Is Not The Right Size. ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINIMAGEFILESIZE"))
                    JR.send(stringBuffer, "jm_append_1", "< > ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXIMAGEFILESIZE"))
                    JR.send(stringBuffer, "jm_append_1", "<br />")
                }
            }
        }
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_validationInfo_4", UpdateFileValidationView.jvm_validationInfo_4)

UpdateFileValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UpdateFileValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UpdateFileValidationView.jclass, "jm_getTransformInfoInterface_0", UpdateFileValidationView.jvm_getTransformInfoInterface_0)



