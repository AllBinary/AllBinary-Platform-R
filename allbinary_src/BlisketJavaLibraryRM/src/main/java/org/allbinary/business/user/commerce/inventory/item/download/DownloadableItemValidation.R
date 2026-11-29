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

DownloadableItemValidation.jclass <- JR.newClass("DownloadableItemValidation", function() Validation.jclass, function() list(),
    list(logUtil = NULL, downloadableItem = NULL), FALSE)
DownloadableItemValidation.jclinitDone <- FALSE
DownloadableItemValidation.jclinit <- function() {
    if (!DownloadableItemValidation.jclinitDone) {
        DownloadableItemValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadableItemValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DownloadableItemValidation.jinit_1 <- function(this, downloadableItem) {
    Validation.jinit_0(this)
    DownloadableItemValidation.jfields(this)
        this$downloadableItem <- downloadableItem
    invisible(this)
}
DownloadableItemValidation.jnew_1 <- function(jp1) { this <- JR.newObject(DownloadableItemValidation.jclass); DownloadableItemValidation.jinit_1(this, jp1); this }

DownloadableItemValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (is.null(JR.send(this$downloadableItem, "jm_getId_0")) || JR.send(JR.send(this$downloadableItem, "jm_getId_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getId_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (!is.null(JR.send(this$downloadableItem, "jm_getId_0")) && !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", JR.send(this$downloadableItem, "jm_getId_0"))) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSystem_0")) || JR.send(JR.send(this$downloadableItem, "jm_getSystem_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getSystem_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getPlatform_0")) || JR.send(JR.send(this$downloadableItem, "jm_getPlatform_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getPlatform_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSpecialName_0")) || JR.send(JR.send(this$downloadableItem, "jm_getSpecialName_0"), "jm_length_0") < 0 || JR.send(JR.send(this$downloadableItem, "jm_getSpecialName_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getVersion_0")) || JR.send(JR.send(this$downloadableItem, "jm_getVersion_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getVersion_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getChanges_0")) || JR.send(JR.send(this$downloadableItem, "jm_getChanges_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getChanges_0"), "jm_length_0") > AbSqlData.jstatic_MAXBLOB()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSize_0"))) {
                return(FALSE)
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getSize_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    return(FALSE)
                }
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getValidTime_0"))) {
                return(FALSE)
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getValidTime_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    return(FALSE)
                }
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getRetries_0"))) {
                return(FALSE)
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getRetries_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    return(FALSE)
                }
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadableItemValidation.jclass, "jm_isValid_0", DownloadableItemValidation.jvm_isValid_0)

DownloadableItemValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(JR.send(this$downloadableItem, "jm_getId_0")) || JR.send(JR.send(this$downloadableItem, "jm_getId_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getId_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", "Id is invalid. Must be number < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXNUM())
                JR.send(stringBuffer, "jm_append_1", " and > 0 digits.<br/>")
            }
            if (!is.null(JR.send(this$downloadableItem, "jm_getId_0")) && !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", JR.send(this$downloadableItem, "jm_getId_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Id is invalid. Must be > 0.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSystem_0")) || JR.send(JR.send(this$downloadableItem, "jm_getSystem_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getSystem_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", "System value is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXSTRING())
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters long.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getPlatform_0")) || JR.send(JR.send(this$downloadableItem, "jm_getPlatform_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getPlatform_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", "Platform value is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXSTRING())
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters long.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSpecialName_0")) || JR.send(JR.send(this$downloadableItem, "jm_getSpecialName_0"), "jm_length_0") < 0 || JR.send(JR.send(this$downloadableItem, "jm_getSpecialName_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", "Special Name value is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXSTRING())
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters long.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getVersion_0")) || JR.send(JR.send(this$downloadableItem, "jm_getVersion_0"), "jm_length_0") < 1 || JR.send(JR.send(this$downloadableItem, "jm_getVersion_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", "Version value is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXSTRING())
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters long.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getChanges_0")) || JR.send(JR.send(this$downloadableItem, "jm_getChanges_0"), "jm_length_0") < 0 || JR.send(JR.send(this$downloadableItem, "jm_getChanges_0"), "jm_length_0") > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", "Changes value is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXBLOB())
                JR.send(stringBuffer, "jm_append_1", " and >= 0 characters long.<br/>")
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getSize_0"))) {
                JR.send(stringBuffer, "jm_append_1", "File Size is null")
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getSize_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    JR.send(stringBuffer, "jm_append_1", "File Size is invalid. Must be number < ")
                    JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXNUM())
                    JR.send(stringBuffer, "jm_append_1", " and > 0 digits.<br/>")
                }
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getValidTime_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Valid Time is null")
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getValidTime_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    JR.send(stringBuffer, "jm_append_1", "Valid Time is invalid. Must be number < ")
                    JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXNUM())
                    JR.send(stringBuffer, "jm_append_1", " and > 0 digits.<br/>")
                }
            }
            if (is.null(JR.send(this$downloadableItem, "jm_getRetries_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Retries is null")
            } else {
                size <- JR.toString(JR.send(this$downloadableItem, "jm_getRetries_0"))
                if (JR.length(size) < 1 || JR.length(size) > AbSqlData.jstatic_MAXNUM()) {
                    JR.send(stringBuffer, "jm_append_1", "Retries is invalid. Must be number < ")
                    JR.send(stringBuffer, "jm_appendint_1", AbSqlData.jstatic_MAXNUM())
                    JR.send(stringBuffer, "jm_append_1", " and > 0 digits.<br/>")
                }
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadableItemValidation.jclass, "jm_validationInfo_0", DownloadableItemValidation.jvm_validationInfo_0)

DownloadableItemValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DownloadableItemValidation.jclass, "jm_toValidationInfoDoc_0", DownloadableItemValidation.jvm_toValidationInfoDoc_0)

DownloadableItemValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DownloadableItemValidation.jclass, "jm_toValidationInfoNode_1", DownloadableItemValidation.jvm_toValidationInfoNode_1)



