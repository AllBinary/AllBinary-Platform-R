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
# package views.business.context.modules.storefront.customizer.includes.globals

InsertGlobalsValidationView.jclass <- JR.newClass("InsertGlobalsValidationView", function() GlobalsView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
InsertGlobalsValidationView.jclinitDone <- FALSE
InsertGlobalsValidationView.jclinit <- function() {
    if (!InsertGlobalsValidationView.jclinitDone) {
        InsertGlobalsValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertGlobalsValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InsertGlobalsValidationView.jinit_1 <- function(this, transformInfoInterface) {
        GlobalsView.jinit_1(this, transformInfoInterface)
        InsertGlobalsValidationView.jfields(this)
    invisible(this)
}
InsertGlobalsValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertGlobalsValidationView.jclass); InsertGlobalsValidationView.jinit_1(this, jp1); this }

InsertGlobalsValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_toXmlDoc_0", InsertGlobalsValidationView.jvm_toXmlDoc_0)

InsertGlobalsValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this)
            return(isValid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_isValid_0", InsertGlobalsValidationView.jvm_isValid_0)

InsertGlobalsValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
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
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_validationInfo_0", InsertGlobalsValidationView.jvm_validationInfo_0)

InsertGlobalsValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_toValidationInfoDoc_0", InsertGlobalsValidationView.jvm_toValidationInfoDoc_0)

InsertGlobalsValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_toValidationInfoNode_1", InsertGlobalsValidationView.jvm_toValidationInfoNode_1)

InsertGlobalsValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertGlobalsValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertGlobalsValidationView.jclass, "jm_getTransformInfoInterface_0", InsertGlobalsValidationView.jvm_getTransformInfoInterface_0)



