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

AddValidationView.jclass <- JR.newClass("AddValidationView", function() WorkFlowView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, abeClientInformation = NULL), FALSE)
AddValidationView.jclinitDone <- FALSE
AddValidationView.jclinit <- function() {
    if (!AddValidationView.jclinitDone) {
        AddValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AddValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
}

AddValidationView.jinit_1 <- function(this, transformInfoInterface) {
        WorkFlowView.jinit_1(this, transformInfoInterface)
        AddValidationView.jfields(this)
        this$workFlowInterface <- JR.send(NewWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, JR.send(this, "jm_getPropertiesHashMap_0"), JR.send(this, "jm_getPageContext_0"))
    invisible(this)
}
AddValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(AddValidationView.jclass); AddValidationView.jinit_1(this, jp1); this }

AddValidationView.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(AddValidationView.jclass, "jm_isValid_0", AddValidationView.jvm_isValid_0)

AddValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (!is.null(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_2", JR.send(this$workFlowInterface, "jm_getName_0"), JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Workflow already exist", this, "validationInfo()")
                }
                JR.send(stringBuffer, "jm_append_1", "The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")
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
JR.defineMethod(AddValidationView.jclass, "jm_validationInfo_0", AddValidationView.jvm_validationInfo_0)

AddValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddValidationView.jclass, "jm_toValidationInfoDoc_0", AddValidationView.jvm_toValidationInfoDoc_0)

AddValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddValidationView.jclass, "jm_toValidationInfoNode_1", AddValidationView.jvm_toValidationInfoNode_1)

AddValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddValidationView.jclass, "jm_getTransformInfoInterface_0", AddValidationView.jvm_getTransformInfoInterface_0)



