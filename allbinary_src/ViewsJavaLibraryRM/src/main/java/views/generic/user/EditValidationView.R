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
# package views.generic.user

EditValidationView.jclass <- JR.newClass("EditValidationView", function() UserView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
EditValidationView.jclinitDone <- FALSE
EditValidationView.jclinit <- function() {
    if (!EditValidationView.jclinitDone) {
        EditValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EditValidationView.jinit_1 <- function(this, transformInfoInterface) {
        UserView.jinit_1(this, transformInfoInterface)
        EditValidationView.jfields(this)
    invisible(this)
}
EditValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditValidationView.jclass); EditValidationView.jinit_1(this, jp1); this }

EditValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0")), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Failed to validate username", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            this$user <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
            if (is.null(this$user)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User does not exist", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (JR.same(JR.send(this$user, "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User exists but is invalid - Probably manually modified", this, JR.get(this$commonStrings, "IS_VALID"))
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
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditValidationView.jclass, "jm_isValid_0", EditValidationView.jvm_isValid_0)

EditValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0")), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Failed to validate username", this, "validationInfo()")
                }
                JR.send(stringBuffer, "jm_append_1", "Session User Name is not valid - Your session data has been logged!")
            }
            if (is.null(this$user)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User does not exist", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                JR.send(stringBuffer, "jm_append_1", "User profile does not exist - Your session data has been logged!")
            }
            if (JR.same(JR.send(this$user, "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User exists but is invalid - Probably manually modified", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                JR.send(stringBuffer, "jm_append_1", JR.send(this$user, "jm_validationInfo_0"))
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
JR.defineMethod(EditValidationView.jclass, "jm_validationInfo_0", EditValidationView.jvm_validationInfo_0)

EditValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoDoc_0", EditValidationView.jvm_toValidationInfoDoc_0)

EditValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoNode_1", EditValidationView.jvm_toValidationInfoNode_1)

EditValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditValidationView.jclass, "jm_getTransformInfoInterface_0", EditValidationView.jvm_getTransformInfoInterface_0)



