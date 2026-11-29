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
# package views.admin.customizers

CustomizersValidationView.jclass <- JR.newClass("CustomizersValidationView", function() CustomizersView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
CustomizersValidationView.jclinitDone <- FALSE
CustomizersValidationView.jclinit <- function() {
    if (!CustomizersValidationView.jclinitDone) {
        CustomizersValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomizersValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CustomizersValidationView.jinit_1 <- function(this, transformInfoInterface) {
        CustomizersView.jinit_1(this, transformInfoInterface)
        CustomizersValidationView.jfields(this)
    invisible(this)
}
CustomizersValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(CustomizersValidationView.jclass); CustomizersValidationView.jinit_1(this, jp1); this }

CustomizersValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this$customizersVector, "jm_size_0") > 0) {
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
JR.defineMethod(CustomizersValidationView.jclass, "jm_isValid_0", CustomizersValidationView.jvm_isValid_0)

CustomizersValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            return("No Customizers")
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
JR.defineMethod(CustomizersValidationView.jclass, "jm_validationInfo_0", CustomizersValidationView.jvm_validationInfo_0)

CustomizersValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CustomizersValidationView.jclass, "jm_toValidationInfoDoc_0", CustomizersValidationView.jvm_toValidationInfoDoc_0)

CustomizersValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(CustomizersValidationView.jclass, "jm_toValidationInfoNode_1", CustomizersValidationView.jvm_toValidationInfoNode_1)

CustomizersValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(CustomizersValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(CustomizersValidationView.jclass, "jm_getTransformInfoInterface_0", CustomizersValidationView.jvm_getTransformInfoInterface_0)



