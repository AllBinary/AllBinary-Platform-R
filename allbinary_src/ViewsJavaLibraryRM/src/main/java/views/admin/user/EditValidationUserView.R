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
# package views.admin.user

EditValidationUserView.jclass <- JR.newClass("EditValidationUserView", function() UserView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, userName = NULL), FALSE)
EditValidationUserView.jclinitDone <- FALSE
EditValidationUserView.jclinit <- function() {
    if (!EditValidationUserView.jclinitDone) {
        EditValidationUserView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditValidationUserView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

EditValidationUserView.jinit_1 <- function(this, transformInfoInterface) {
        UserView.jinit_1(this, transformInfoInterface)
        EditValidationUserView.jfields(this)
        httpServletRequest <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        hashMap <- JR.send(RequestParams.jnew_1(httpServletRequest), "jm_toHashMap_0")
        this$userName <- JR.send(UserName.jnew_1(hashMap), "jm_get_0")
    invisible(this)
}
EditValidationUserView.jnew_1 <- function(jp1) { this <- JR.newObject(EditValidationUserView.jclass); EditValidationUserView.jinit_1(this, jp1); this }

EditValidationUserView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", this$userName), TRUE)) {
                this$user <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", this$userName)
                if (is.null(this$user)) {
                    return(FALSE)
                }
            } else {
                return(FALSE)
            }
            return(JR.send(this$user, "jm_isValid_0"))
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
JR.defineMethod(EditValidationUserView.jclass, "jm_isValid_0", EditValidationUserView.jvm_isValid_0)

EditValidationUserView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", this$userName), TRUE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User Name is valid", this, "validationInfo()")
                }
                this$user <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", this$userName)
                if (is.null(this$user)) {
                    JR.send(stringBuffer, "jm_append_1", "User does not exist.<br />")
                    return(JR.toString(stringBuffer))
                }
            } else {
                JR.send(stringBuffer, "jm_append_1", "User Name is not valid.<br />")
                return(JR.toString(stringBuffer))
            }
            if (JR.same(JR.send(this$user, "jm_isValid_0"), FALSE)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User exists but is invalid - Probably manually modified", this, "validationInfo()")
                }
                JR.send(stringBuffer, "jm_append_1", "User data is not valid - Please call administrator.<br />")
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
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditValidationUserView.jclass, "jm_validationInfo_0", EditValidationUserView.jvm_validationInfo_0)

EditValidationUserView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditValidationUserView.jclass, "jm_toValidationInfoDoc_0", EditValidationUserView.jvm_toValidationInfoDoc_0)

EditValidationUserView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditValidationUserView.jclass, "jm_toValidationInfoNode_1", EditValidationUserView.jvm_toValidationInfoNode_1)

EditValidationUserView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditValidationUserView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditValidationUserView.jclass, "jm_getTransformInfoInterface_0", EditValidationUserView.jvm_getTransformInfoInterface_0)



