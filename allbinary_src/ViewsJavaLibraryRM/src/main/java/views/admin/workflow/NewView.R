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
# package views.admin.workflow

NewView.jclass <- JR.newClass("NewView", function() WorkFlowView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, abeClientInformation = NULL), FALSE)
NewView.jclinitDone <- FALSE
NewView.jclinit <- function() {
    if (!NewView.jclinitDone) {
        NewView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
}

NewView.jinit_1 <- function(this, transformInfoInterface) {
        WorkFlowView.jinit_1(this, transformInfoInterface)
        NewView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        this$workFlowInterface <- JR.send(NewWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", DynamicObjectData.jstatic_NAME()))
    invisible(this)
}
NewView.jnew_1 <- function(jp1) { this <- JR.newObject(NewView.jclass); NewView.jinit_1(this, jp1); this }

NewView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(TRUE)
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
JR.defineMethod(NewView.jclass, "jm_isValid_0", NewView.jvm_isValid_0)

NewView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Please Contact Administrator")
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
JR.defineMethod(NewView.jclass, "jm_validationInfo_0", NewView.jvm_validationInfo_0)

NewView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewView.jclass, "jm_toValidationInfoDoc_0", NewView.jvm_toValidationInfoDoc_0)

NewView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewView.jclass, "jm_toValidationInfoNode_1", NewView.jvm_toValidationInfoNode_1)

NewView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewView.jclass, "jm_getTransformInfoInterface_0", NewView.jvm_getTransformInfoInterface_0)



