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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

LogoValidation.jclass <- JR.newClass("LogoValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, logoFileItem = NULL, logoAbPath = NULL, logoFile = NULL, isFile = FALSE), FALSE)
LogoValidation.jclinitDone <- FALSE
LogoValidation.jclinit <- function() {
    if (!LogoValidation.jclinitDone) {
        LogoValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogoValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LogoValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    LogoValidation.jfields(this)
        this$isFile <- FALSE
        this$logoAbPath <- NULL
        this$logoFile <- NULL
    invisible(this)
}
LogoValidation.jnew_0 <- function() { this <- JR.newObject(LogoValidation.jclass); LogoValidation.jinit_0(this); this }

LogoValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
LogoValidation.jnew_1 <- function(jp1) { this <- JR.newObject(LogoValidation.jclass); LogoValidation.jinit_1(this, jp1); this }

LogoValidation.jvm_getFormData_1 <- function(this, hashMap) {
        this$logoFileItem <- JR.send(hashMap, "jm_get_1", JR.get(LogoData.jm_getInstance_0(), "IMAGE"))
        this$logoAbPath <- AbPath.jnew_2(JR.send(hashMap, "jm_get_1", JR.get(LogoData.jm_getInstance_0(), "IMAGEPATH")), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        if (!is.null(this$logoFileItem)) {
            this$logoFile <- JR.send(HttpRequestUtil.jm_getInstance_0(), "jm_generateFileName_1", JR.send(this$logoFileItem, "jm_getName_0"))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "HashMap: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(hashMap))
            JR.send(stringBuffer, "jm_append_1", "\nLogoFileName: ")
            JR.send(stringBuffer, "jm_append_1", this$logoFile)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "getFormData()")
        }
}
JR.defineMethod(LogoValidation.jclass, "jm_getFormData_1", LogoValidation.jvm_getFormData_1)

LogoValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            fileData <- FileData.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "LogoValidation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", JR.toString(this$logoAbPath), 0, 512)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("logoPath is invalid: ", JR.str(JR.toString(this$logoAbPath))), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$logoFile, JR.get(fileData, "MINLEN"), JR.get(fileData, "MAXLEN"))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("logoFile is invalid: ", JR.str(this$logoFile)), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (this$isFile) {
                if (is.null(this$logoFileItem)) {
                    return(FALSE)
                }
                if (JR.send(this$logoFileItem, "jm_getSize_0") > JR.get(fileData, "MAXIMAGEFILESIZE") || JR.send(this$logoFileItem, "jm_getSize_0") < JR.get(fileData, "MINIMAGEFILESIZE")) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Image File Is Not The Right Size. ", JR.str(JR.get(fileData, "MINIMAGEFILESIZE")))), "< > ")), JR.str(JR.get(fileData, "MAXIMAGEFILESIZE"))), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    return(FALSE)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Logo Validation: ", JR.str(valid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(valid)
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
JR.defineMethod(LogoValidation.jclass, "jm_isValid_0", LogoValidation.jvm_isValid_0)

LogoValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Logo is not valid.")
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
JR.defineMethod(LogoValidation.jclass, "jm_validationInfo_0", LogoValidation.jvm_validationInfo_0)

LogoValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(LogoValidation.jclass, "jm_toValidationInfoDoc_0", LogoValidation.jvm_toValidationInfoDoc_0)

LogoValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(LogoValidation.jclass, "jm_toValidationInfoNode_1", LogoValidation.jvm_toValidationInfoNode_1)

LogoValidation.jvm_toHashMap_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGE"), JR.get(stringUtil, "EMPTY_STRING"))
        if (!is.null(this$logoFile)) {
            JR.send(hashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGEPATH"), JR.toString(this$logoAbPath))
            JR.send(hashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGEFILENAME"), this$logoFile)
        } else {
            JR.send(hashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGEPATH"), NULL)
            JR.send(hashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGEFILENAME"), this$logoFile)
        }
        return(hashMap)
}
JR.defineMethod(LogoValidation.jclass, "jm_toHashMap_0", LogoValidation.jvm_toHashMap_0)

LogoValidation.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        return(ModDomHelper.jm_createNameValueNodes_3(document, JR.get(LogoData.jm_getInstance_0(), "NAME"), hashMap))
}
JR.defineMethod(LogoValidation.jclass, "jm_toXmlNode_1", LogoValidation.jvm_toXmlNode_1)

LogoValidation.jvm_processLogoFile_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Processing logoFile: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(this$logoAbPath))
            JR.send(stringBuffer, "jm_append_1", this$logoFile)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "processLogoFile()")
        }
        JR.send(LogoImageFileUtil.jnew_2(this$logoAbPath, this$logoFile), "jm_saveFiles_1", this$logoFileItem)
}
JR.defineMethod(LogoValidation.jclass, "jm_processLogoFile_0", LogoValidation.jvm_processLogoFile_0)



