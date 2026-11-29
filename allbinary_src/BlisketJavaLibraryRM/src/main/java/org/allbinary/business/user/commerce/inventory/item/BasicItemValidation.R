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

BasicItemValidation.jclass <- JR.newClass("BasicItemValidation", function() Validation.jclass, function() list(),
    list(logUtil = NULL, MAXWEIGHT = 0, MAXPRICE = 0, itemInterface = NULL), FALSE)
BasicItemValidation.jclinitDone <- FALSE
BasicItemValidation.jclinit <- function() {
    if (!BasicItemValidation.jclinitDone) {
        BasicItemValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicItemValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$MAXWEIGHT <- 14
    this$MAXPRICE <- 14
    invisible(NULL)
    invisible(NULL)
}

BasicItemValidation.jinit_1 <- function(this, itemInterface) {
    Validation.jinit_0(this)
    BasicItemValidation.jfields(this)
        this$itemInterface <- itemInterface
    invisible(this)
}
BasicItemValidation.jnew_1 <- function(jp1) { this <- JR.newObject(BasicItemValidation.jclass); BasicItemValidation.jinit_1(this, jp1); this }

BasicItemValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (is.null(JR.send(this$itemInterface, "jm_getId_0")) || JR.send(JR.send(this$itemInterface, "jm_getId_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getId_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (!is.null(JR.send(this$itemInterface, "jm_getId_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getId_0"))) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getNumber_0")) || JR.send(JR.send(this$itemInterface, "jm_getNumber_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getNumber_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getNumber_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getNumber_0"))) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getInBaskets_0")) || JR.send(JR.send(this$itemInterface, "jm_getInBaskets_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getInBaskets_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getInBaskets_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getInBaskets_0"))) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getWeight_0")) || JR.send(JR.send(this$itemInterface, "jm_getWeight_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getWeight_0"), "jm_length_0") > this$MAXWEIGHT) {
                return(FALSE)
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getWeight_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getWeight_0"))) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getEnabled_0")) || JR.send(JR.send(this$itemInterface, "jm_getEnabled_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getEnabled_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getNewOrUsed_0")) || JR.send(JR.send(this$itemInterface, "jm_getNewOrUsed_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getNewOrUsed_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getSummary_0")) || JR.send(JR.send(this$itemInterface, "jm_getSummary_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getSummary_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getDescription_0")) || JR.send(JR.send(this$itemInterface, "jm_getDescription_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getDescription_0"), "jm_length_0") > AbSqlData.jstatic_MAXBLOB()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getKeywords_0")) || JR.send(JR.send(this$itemInterface, "jm_getKeywords_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getKeywords_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getCategory_0")) || JR.send(JR.send(this$itemInterface, "jm_getCategory_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getCategory_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getType_0")) || JR.send(JR.send(this$itemInterface, "jm_getType_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getType_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getPrice_0")) || !JR.send(JR.send(this$itemInterface, "jm_getPrice_0"), "jm_isValid_0")) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getCustoms_0")) || JR.send(JR.send(this$itemInterface, "jm_getCustoms_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getCustoms_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getDownloads_0")) || JR.send(JR.send(this$itemInterface, "jm_getDownloads_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getDownloads_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getGroups_0")) || JR.send(JR.send(this$itemInterface, "jm_getGroups_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getGroups_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getOptions_0")) || JR.send(JR.send(this$itemInterface, "jm_getOptions_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getOptions_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getPermissions_0")) || JR.send(JR.send(this$itemInterface, "jm_getPermissions_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getPermissions_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
            }
            if (is.null(JR.send(this$itemInterface, "jm_getSpecials_0")) || JR.send(JR.send(this$itemInterface, "jm_getSpecials_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getSpecials_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                return(FALSE)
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
JR.defineMethod(BasicItemValidation.jclass, "jm_isValid_0", BasicItemValidation.jvm_isValid_0)

BasicItemValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(JR.send(this$itemInterface, "jm_getId_0")) || JR.send(JR.send(this$itemInterface, "jm_getId_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getId_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Id is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (!is.null(JR.send(this$itemInterface, "jm_getId_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getId_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Id is invalid. Must be > 0.<br />")
            }
            if (is.null(JR.send(this$itemInterface, "jm_getNumber_0")) || JR.send(JR.send(this$itemInterface, "jm_getNumber_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getNumber_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Number of items is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getNumber_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getNumber_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Number of items value is not a valid number.<br />")
            }
            if (is.null(JR.send(this$itemInterface, "jm_getInBaskets_0")) || JR.send(JR.send(this$itemInterface, "jm_getInBaskets_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getInBaskets_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Number in baskets is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getInBaskets_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getInBaskets_0"))) {
                JR.send(stringBuffer, "jm_append_1", "In Baskets value is not a valid number.<br />")
            }
            if (is.null(JR.send(this$itemInterface, "jm_getWeight_0")) || JR.send(JR.send(this$itemInterface, "jm_getWeight_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getWeight_0"), "jm_length_0") > this$MAXWEIGHT) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Weight value is invalid. Must be < ", JR.str(this$MAXWEIGHT))), " and > 0 digits.<br />"))
            }
            if (!is.null(JR.send(this$itemInterface, "jm_getWeight_0")) && !JR.send(stringValidationUtil, "jm_isNumber_1", JR.send(this$itemInterface, "jm_getWeight_0"))) {
                JR.send(stringBuffer, "jm_append_1", "Weight value is not a valid number.<br />")
            }
            if (is.null(JR.send(this$itemInterface, "jm_getEnabled_0")) || JR.send(JR.send(this$itemInterface, "jm_getEnabled_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getEnabled_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("For Sale value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getNewOrUsed_0")) || JR.send(JR.send(this$itemInterface, "jm_getNewOrUsed_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getNewOrUsed_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("New Or Used value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getSummary_0")) || JR.send(JR.send(this$itemInterface, "jm_getSummary_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getSummary_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Summary value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getDescription_0")) || JR.send(JR.send(this$itemInterface, "jm_getDescription_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getDescription_0"), "jm_length_0") > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Description value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getKeywords_0")) || JR.send(JR.send(this$itemInterface, "jm_getKeywords_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getKeywords_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Keywords value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getCategory_0")) || JR.send(JR.send(this$itemInterface, "jm_getCategory_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getCategory_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Category value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getType_0")) || JR.send(JR.send(this$itemInterface, "jm_getType_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getType_0"), "jm_length_0") > AbSqlData.jstatic_MAXSTRING()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Type value is invalid. Must be < ", JR.str(AbSqlData.jstatic_MAXSTRING()))), " and > 0 characters long.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getPrice_0")) || !JR.send(JR.send(this$itemInterface, "jm_getPrice_0"), "jm_isValid_0")) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Price value is invalid. Must be < ", JR.str(this$MAXPRICE))), " and > 0 in length.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getCustoms_0")) || JR.send(JR.send(this$itemInterface, "jm_getCustoms_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getCustoms_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Custom items value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getDownloads_0")) || JR.send(JR.send(this$itemInterface, "jm_getDownloads_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getDownloads_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Downloadable item value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getGroups_0")) || JR.send(JR.send(this$itemInterface, "jm_getGroups_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getGroups_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Group item value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getOptions_0")) || JR.send(JR.send(this$itemInterface, "jm_getOptions_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getOptions_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Option item value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getPermissions_0")) || JR.send(JR.send(this$itemInterface, "jm_getPermissions_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getPermissions_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Permission item value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
            }
            if (is.null(JR.send(this$itemInterface, "jm_getSpecials_0")) || JR.send(JR.send(this$itemInterface, "jm_getSpecials_0"), "jm_length_0") < 1 || JR.send(JR.send(this$itemInterface, "jm_getSpecials_0"), "jm_length_0") > AbSqlData.jstatic_MAXNUM()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Special item value is invalid. Must be number < ", JR.str(AbSqlData.jstatic_MAXNUM()))), " and > 0 digits.<br />"))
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
JR.defineMethod(BasicItemValidation.jclass, "jm_validationInfo_0", BasicItemValidation.jvm_validationInfo_0)

BasicItemValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(BasicItemValidation.jclass, "jm_toValidationInfoDoc_0", BasicItemValidation.jvm_toValidationInfoDoc_0)

BasicItemValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(BasicItemValidation.jclass, "jm_toValidationInfoNode_1", BasicItemValidation.jvm_toValidationInfoNode_1)



