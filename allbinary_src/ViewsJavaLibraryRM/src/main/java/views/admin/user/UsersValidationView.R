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

UsersValidationView.jclass <- JR.newClass("UsersValidationView", function() UsersView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
UsersValidationView.jclinitDone <- FALSE
UsersValidationView.jclinit <- function() {
    if (!UsersValidationView.jclinitDone) {
        UsersValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UsersValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

UsersValidationView.jinit_1 <- function(this, transformInfoInterface) {
        UsersView.jinit_1(this, transformInfoInterface)
        UsersValidationView.jfields(this)
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        role <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.toString(UserRoleData.jstatic_NAME()))
        userRole <- UserRoleB.jm_getRole_1(role)
        this$userVector <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUsersWithRole_1", userRole)
    invisible(this)
}
UsersValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(UsersValidationView.jclass); UsersValidationView.jinit_1(this, jp1); this }

UsersValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this$userVector, "jm_size_0") > 0) {
                return(TRUE)
            } else {
                return(FALSE)
            }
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
JR.defineMethod(UsersValidationView.jclass, "jm_isValid_0", UsersValidationView.jvm_isValid_0)

UsersValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            return("No Users")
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
JR.defineMethod(UsersValidationView.jclass, "jm_validationInfo_0", UsersValidationView.jvm_validationInfo_0)

UsersValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UsersValidationView.jclass, "jm_toValidationInfoDoc_0", UsersValidationView.jvm_toValidationInfoDoc_0)

UsersValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UsersValidationView.jclass, "jm_toValidationInfoNode_1", UsersValidationView.jvm_toValidationInfoNode_1)

UsersValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UsersValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UsersValidationView.jclass, "jm_getTransformInfoInterface_0", UsersValidationView.jvm_getTransformInfoInterface_0)



