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

AddFileValidationView.jclass <- JR.newClass("AddFileValidationView", function() InventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL), FALSE)
AddFileValidationView.jcell_ADDPRODUCT <- NULL
AddFileValidationView.jcell_NEXTSTEP <- NULL
AddFileValidationView.jclinitDone <- FALSE
AddFileValidationView.jclinit <- function() {
    if (!AddFileValidationView.jclinitDone) {
        AddFileValidationView.jclinitDone <<- TRUE
        AddFileValidationView.jcell_ADDPRODUCT <<- "Add Product"
        AddFileValidationView.jcell_NEXTSTEP <<- JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), " Step")
    }
    invisible(NULL)
}
AddFileValidationView.jstatic_ADDPRODUCT <- function() { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDPRODUCT }
AddFileValidationView.jsetstatic_ADDPRODUCT <- function(jvalue) { AddFileValidationView.jclinit(); AddFileValidationView.jcell_ADDPRODUCT <<- jvalue; invisible(jvalue) }
AddFileValidationView.jstatic_NEXTSTEP <- function() { AddFileValidationView.jclinit(); AddFileValidationView.jcell_NEXTSTEP }
AddFileValidationView.jsetstatic_NEXTSTEP <- function(jvalue) { AddFileValidationView.jclinit(); AddFileValidationView.jcell_NEXTSTEP <<- jvalue; invisible(jvalue) }

AddFileValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    invisible(NULL)
}

AddFileValidationView.jinit_1 <- function(this, transformInfoInterface) {
        InventoryItemView.jinit_1(this, transformInfoInterface)
        AddFileValidationView.jfields(this)
    invisible(this)
}
AddFileValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(AddFileValidationView.jclass); AddFileValidationView.jinit_1(this, jp1); this }

AddFileValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            command <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", command) || (JR.compareTo(command, AddFileValidationView.jstatic_ADDPRODUCT()) != 0 && JR.compareTo(command, AddFileValidationView.jstatic_NEXTSTEP()) != 0)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Invalid AdminCommand: ")
                    JR.send(stringBuffer, "jm_append_1", command)
                    JR.send(stringBuffer, "jm_append_1", " must be: ")
                    JR.send(stringBuffer, "jm_append_1", AddFileValidationView.jstatic_ADDPRODUCT())
                    JR.send(stringBuffer, "jm_append_1", " or ")
                    JR.send(stringBuffer, "jm_append_1", AddFileValidationView.jstatic_NEXTSTEP())
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            basicItemValidation <- BasicItemValidation.jnew_1(this$itemInterface)
            if (JR.same(JR.send(basicItemValidation, "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.send(basicItemValidation, "jm_validationInfo_0"), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
            JR.send(this$itemInterface, "jm_setCategory_1", JR.concat(JR.str(JR.send(storeFrontInterface, "jm_getCategoryPath_0")), JR.str(JR.send(this$itemInterface, "jm_getCategory_0"))))
            fullCategory <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", URLGLOBALS.jm_getWebappPath_0()), "jm_append_1", JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")), "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0")))
            categoryFile <- AbFile.jm_createAbFile_1(fullCategory)
            if (!JR.send(categoryFile, "jm_isDirectory_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Category Does Not Exist: ", JR.str(fullCategory)), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (!is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", JR.send(this$itemInterface, "jm_getId_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Item Already Exists", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            imageFileItemObject <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", imageFileItemObject)) {
                fileItem <- imageFileItemObject
                fileName <- JR.send(fileItem, "jm_getName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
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
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", command) || (JR.compareTo(command, AddFileValidationView.jstatic_ADDPRODUCT()) != 0 && JR.compareTo(command, AddFileValidationView.jstatic_NEXTSTEP()) != 0)) {
                return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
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
                JR.send(stringBuffer, "jm_append_1", " does not exist.<br />")
            }
            jcaught2 <- tryCatch({
                if (!is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", JR.send(this$itemInterface, "jm_getId_0")))) {
                    JR.send(stringBuffer, "jm_append_1", "Id is already in use. Refresh the page for a valid id.<br/>")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, MoneyException.jclass)) {
                    e <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Existing Item With MoneyException", this, "validationInfo()")
                }
                } else JR.throw(jcaught2)
            }
            anyType <- JR.send(JR.send(this, "jm_getRequestHashMap_0"), "jm_get_1", JR.get(this$basicItemData, "IMAGE"))
            if (JR.send(HttpFileUploadUtil.jm_getInstance_0(), "jm_isValid_1", anyType)) {
                fileItem <- anyType
                fileName <- JR.send(fileItem, "jm_getName_0")
                fileItemFieldName <- JR.send(fileItem, "jm_getFieldName_0")
                size <- JR.send(fileItem, "jm_getSize_0")
                JR.send(this, "jm_validationInfo_4", stringBuffer, fileName, fileItemFieldName, size)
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
        if (size > JR.get(fileData, "MINIMAGEFILESIZE")) {
            if (size < JR.get(fileData, "MAXIMAGEFILESIZE")) {
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                    return(FALSE)
                } else {
                    pathData <- AbPathData.jm_getInstance_0()
                    extension <- JR.send(pathData, "jm_getExtension_1", fileName)
                    uploadMedia <- UploadMediaSingleton.jm_getInstance_0()
                    if (!JR.send(uploadMedia, "jm_isWriterSupported_1", extension) && !JR.send(uploadMedia, "jm_isReaderSupported_1", extension)) {
                        return(FALSE)
                    }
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
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "File Size To Small: ")
                JR.send(stringBuffer, "jm_appendlong_1", size)
                JR.send(stringBuffer, "jm_append_1", ">")
                JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINIMAGEFILESIZE"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(AddFileValidationView.jclass, "jm_isValid_2", AddFileValidationView.jvm_isValid_2)

AddFileValidationView.jvm_validationInfo_4 <- function(this, stringBuffer, fileName, fileItemFieldName, size) {
        fileData <- FileData.jm_getInstance_0()
        if (size > JR.get(fileData, "MINIMAGEFILESIZE")) {
            if (JR.compareTo(fileItemFieldName, JR.get(this$basicItemData, "IMAGE")) == 0) {
                if (size < JR.get(fileData, "MAXIMAGEFILESIZE")) {
                    if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", fileName, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                        JR.send(stringBuffer, "jm_append_1", "FileName must be >")
                        JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINLEN"))
                        JR.send(stringBuffer, "jm_append_1", " and <")
                        JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXLEN"))
                        JR.send(stringBuffer, "jm_append_1", "<br/>")
                    } else {
                        pathData <- AbPathData.jm_getInstance_0()
                        extension <- JR.send(pathData, "jm_getExtension_1", fileName)
                        uploadMedia <- UploadMediaSingleton.jm_getInstance_0()
                        if (!JR.send(uploadMedia, "jm_isWriterSupported_1", extension) && !JR.send(uploadMedia, "jm_isReaderSupported_1", extension)) {
                            JR.send(stringBuffer, "jm_append_1", "Image type: ")
                            JR.send(stringBuffer, "jm_append_1", extension)
                            JR.send(stringBuffer, "jm_append_1", " not supported.<br />")
                        }
                    }
                } else {
                    JR.send(stringBuffer, "jm_append_1", "Image File Is To Large. ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINIMAGEFILESIZE"))
                    JR.send(stringBuffer, "jm_append_1", " < > ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXIMAGEFILESIZE"))
                    JR.send(stringBuffer, "jm_append_1", "<br/>")
                }
            }
        } else {
            JR.send(stringBuffer, "jm_append_1", "Image File Is To Small. ")
            JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MINIMAGEFILESIZE"))
            JR.send(stringBuffer, "jm_append_1", " < > ")
            JR.send(stringBuffer, "jm_appendint_1", JR.get(fileData, "MAXIMAGEFILESIZE"))
            JR.send(stringBuffer, "jm_append_1", "<br/>")
        }
}
JR.defineMethod(AddFileValidationView.jclass, "jm_validationInfo_4", AddFileValidationView.jvm_validationInfo_4)

AddFileValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddFileValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddFileValidationView.jclass, "jm_getTransformInfoInterface_0", AddFileValidationView.jvm_getTransformInfoInterface_0)



