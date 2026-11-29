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

NewUserView.jclass <- JR.newClass("NewUserView", function() UserView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
NewUserView.jclinitDone <- FALSE
NewUserView.jclinit <- function() {
    if (!NewUserView.jclinitDone) {
        NewUserView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewUserView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NewUserView.jinit_1 <- function(this, transformInfoInterface) {
        UserView.jinit_1(this, transformInfoInterface)
        NewUserView.jfields(this)
        this$user <- NewUserFactory.jm_getInstance_0()
    invisible(this)
}
NewUserView.jnew_1 <- function(jp1) { this <- JR.newObject(NewUserView.jclass); NewUserView.jinit_1(this, jp1); this }

NewUserView.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(NewUserView.jclass, "jm_isValid_0", NewUserView.jvm_isValid_0)

NewUserView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(NewUserView.jclass, "jm_validationInfo_0", NewUserView.jvm_validationInfo_0)

NewUserView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewUserView.jclass, "jm_toValidationInfoDoc_0", NewUserView.jvm_toValidationInfoDoc_0)

NewUserView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewUserView.jclass, "jm_toValidationInfoNode_1", NewUserView.jvm_toValidationInfoNode_1)

NewUserView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewUserView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewUserView.jclass, "jm_getTransformInfoInterface_0", NewUserView.jvm_getTransformInfoInterface_0)



