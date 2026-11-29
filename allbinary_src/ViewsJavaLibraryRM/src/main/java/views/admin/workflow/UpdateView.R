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

UpdateView.jclass <- JR.newClass("UpdateView", function() WorkFlowView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
UpdateView.jclinitDone <- FALSE
UpdateView.jclinit <- function() {
    if (!UpdateView.jclinitDone) {
        UpdateView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

UpdateView.jinit_1 <- function(this, transformInfoInterface) {
        WorkFlowView.jinit_1(this, transformInfoInterface)
        UpdateView.jfields(this)
    invisible(this)
}
UpdateView.jnew_1 <- function(jp1) { this <- JR.newObject(UpdateView.jclass); UpdateView.jinit_1(this, jp1); this }

UpdateView.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(UpdateView.jclass, "jm_isValid_0", UpdateView.jvm_isValid_0)

UpdateView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(UpdateView.jclass, "jm_validationInfo_0", UpdateView.jvm_validationInfo_0)

UpdateView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UpdateView.jclass, "jm_toValidationInfoDoc_0", UpdateView.jvm_toValidationInfoDoc_0)

UpdateView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UpdateView.jclass, "jm_toValidationInfoNode_1", UpdateView.jvm_toValidationInfoNode_1)

UpdateView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UpdateView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UpdateView.jclass, "jm_getTransformInfoInterface_0", UpdateView.jvm_getTransformInfoInterface_0)



