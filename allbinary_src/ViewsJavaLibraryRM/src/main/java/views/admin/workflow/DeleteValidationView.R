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

DeleteValidationView.jclass <- JR.newClass("DeleteValidationView", function() WorkFlowView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, workFlowName = NULL), FALSE)
DeleteValidationView.jclinitDone <- FALSE
DeleteValidationView.jclinit <- function() {
    if (!DeleteValidationView.jclinitDone) {
        DeleteValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DeleteValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DeleteValidationView.jinit_1 <- function(this, transformInfoInterface) {
        WorkFlowView.jinit_1(this, transformInfoInterface)
        DeleteValidationView.jfields(this)
        this$workFlowName <- JR.send(JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0"), "jm_getParameter_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Name: ", JR.str(this$workFlowName)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
DeleteValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(DeleteValidationView.jclass); DeleteValidationView.jinit_1(this, jp1); this }

DeleteValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (is.null(this$workFlowName)) {
                return(FALSE)
            }
            if (is.null(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_2", this$workFlowName, JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "WorkFlow does not exist.", this, JR.get(this$commonStrings, "IS_VALID"))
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
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DeleteValidationView.jclass, "jm_isValid_0", DeleteValidationView.jvm_isValid_0)

DeleteValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(this$workFlowName)) {
                JR.send(stringBuffer, "jm_append_1", "WorkFlow name is invalid<br />")
            }
            if (is.null(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_2", this$workFlowName, JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "WorkFlow does not exist.", this, "validationInfo()")
                }
                JR.send(stringBuffer, "jm_append_1", "WorkFlow does not exist<br />")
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
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DeleteValidationView.jclass, "jm_validationInfo_0", DeleteValidationView.jvm_validationInfo_0)

DeleteValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DeleteValidationView.jclass, "jm_toValidationInfoDoc_0", DeleteValidationView.jvm_toValidationInfoDoc_0)

DeleteValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DeleteValidationView.jclass, "jm_toValidationInfoNode_1", DeleteValidationView.jvm_toValidationInfoNode_1)

DeleteValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(DeleteValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(DeleteValidationView.jclass, "jm_getTransformInfoInterface_0", DeleteValidationView.jvm_getTransformInfoInterface_0)



