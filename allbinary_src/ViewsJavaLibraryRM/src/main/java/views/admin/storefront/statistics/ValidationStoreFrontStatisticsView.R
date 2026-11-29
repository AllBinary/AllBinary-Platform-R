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
# package views.admin.storefront.statistics

#extends StoreFrontComponent
ValidationStoreFrontStatisticsView.jclass <- JR.newClass("ValidationStoreFrontStatisticsView", function() StoreFrontStatisticsComponent.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, newStoreFrontInterface = NULL), FALSE)
ValidationStoreFrontStatisticsView.jclinitDone <- FALSE
ValidationStoreFrontStatisticsView.jclinit <- function() {
    if (!ValidationStoreFrontStatisticsView.jclinitDone) {
        ValidationStoreFrontStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ValidationStoreFrontStatisticsView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ValidationStoreFrontStatisticsView.jinit_1 <- function(this, transformInfoInterface) {
        StoreFrontStatisticsComponent.jinit_1(this, transformInfoInterface)
        ValidationStoreFrontStatisticsView.jfields(this)
    invisible(this)
}
ValidationStoreFrontStatisticsView.jnew_1 <- function(jp1) { this <- JR.newObject(ValidationStoreFrontStatisticsView.jclass); ValidationStoreFrontStatisticsView.jinit_1(this, jp1); this }

ValidationStoreFrontStatisticsView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationStoreFrontStatisticsView.jclass, "jm_isValid_0", ValidationStoreFrontStatisticsView.jvm_isValid_0)

ValidationStoreFrontStatisticsView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Never")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ValidationStoreFrontStatisticsView.jclass, "jm_validationInfo_0", ValidationStoreFrontStatisticsView.jvm_validationInfo_0)

ValidationStoreFrontStatisticsView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ValidationStoreFrontStatisticsView.jclass, "jm_toValidationInfoDoc_0", ValidationStoreFrontStatisticsView.jvm_toValidationInfoDoc_0)

ValidationStoreFrontStatisticsView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(ValidationStoreFrontStatisticsView.jclass, "jm_toValidationInfoNode_1", ValidationStoreFrontStatisticsView.jvm_toValidationInfoNode_1)

ValidationStoreFrontStatisticsView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(ValidationStoreFrontStatisticsView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(ValidationStoreFrontStatisticsView.jclass, "jm_getTransformInfoInterface_0", ValidationStoreFrontStatisticsView.jvm_getTransformInfoInterface_0)



