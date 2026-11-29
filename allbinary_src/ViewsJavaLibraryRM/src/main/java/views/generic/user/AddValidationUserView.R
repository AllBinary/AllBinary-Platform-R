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

AddValidationUserView.jclass <- JR.newClass("AddValidationUserView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, user = NULL), FALSE)
AddValidationUserView.jclinitDone <- FALSE
AddValidationUserView.jclinit <- function() {
    if (!AddValidationUserView.jclinitDone) {
        AddValidationUserView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AddValidationUserView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AddValidationUserView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        AddValidationUserView.jfields(this)
        this$user <- NewUserFactory.jm_getInstance_1(transformInfoInterface)
    invisible(this)
}
AddValidationUserView.jnew_1 <- function(jp1) { this <- JR.newObject(AddValidationUserView.jclass); AddValidationUserView.jinit_1(this, jp1); this }

AddValidationUserView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", JR.send(this$user, "jm_getUserName_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User already in existance.", this, JR.get(this$commonStrings, "IS_VALID"))
                }
                return(FALSE)
            }
            if (JR.same(JR.send(this$user, "jm_isValid_0"), FALSE)) {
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
JR.defineMethod(AddValidationUserView.jclass, "jm_isValid_0", AddValidationUserView.jvm_isValid_0)

AddValidationUserView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (!is.null(JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", JR.send(this$user, "jm_getUserName_0")))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "User already exists", this, "validationInfo()")
                }
                JR.send(stringBuffer, "jm_append_1", "The User Name you selected is already in use.<br/>  Please select another User Name.<br />")
            }
            if (JR.same(JR.send(this$user, "jm_isValid_0"), FALSE)) {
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
JR.defineMethod(AddValidationUserView.jclass, "jm_validationInfo_0", AddValidationUserView.jvm_validationInfo_0)

AddValidationUserView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddValidationUserView.jclass, "jm_toValidationInfoDoc_0", AddValidationUserView.jvm_toValidationInfoDoc_0)

AddValidationUserView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddValidationUserView.jclass, "jm_toValidationInfoNode_1", AddValidationUserView.jvm_toValidationInfoNode_1)

AddValidationUserView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(AddValidationUserView.jclass, "jm_view_0", AddValidationUserView.jvm_view_0)

AddValidationUserView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddValidationUserView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddValidationUserView.jclass, "jm_getTransformInfoInterface_0", AddValidationUserView.jvm_getTransformInfoInterface_0)



