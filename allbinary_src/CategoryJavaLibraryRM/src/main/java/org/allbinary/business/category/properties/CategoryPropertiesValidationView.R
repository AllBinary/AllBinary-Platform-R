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
# package org.allbinary.business.category.properties

CategoryPropertiesValidationView.jclass <- JR.newClass("CategoryPropertiesValidationView", function() CategoryPropertiesView.jclass, function() list(ValidationInterface.jclass),
    list(logUtil = NULL), FALSE)
CategoryPropertiesValidationView.jclinitDone <- FALSE
CategoryPropertiesValidationView.jclinit <- function() {
    if (!CategoryPropertiesValidationView.jclinitDone) {
        CategoryPropertiesValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryPropertiesValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CategoryPropertiesValidationView.jinit_1 <- function(this, categoryPropertiesInterface) {
        CategoryPropertiesView.jinit_1(this, categoryPropertiesInterface)
        CategoryPropertiesValidationView.jfields(this)
    invisible(this)
}
CategoryPropertiesValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryPropertiesValidationView.jclass); CategoryPropertiesValidationView.jinit_1(this, jp1); this }

CategoryPropertiesValidationView.jvm_isValid_0 <- function(this) {
        return(JR.send(this$categoryPropertiesInterface, "jm_isValid_0"))
}
JR.defineMethod(CategoryPropertiesValidationView.jclass, "jm_isValid_0", CategoryPropertiesValidationView.jvm_isValid_0)

CategoryPropertiesValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$categoryPropertiesInterface, "jm_validationInfo_0"))
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation info error", this, "validationInfo()", e)
            }
            return("Error Validating Data")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryPropertiesValidationView.jclass, "jm_validationInfo_0", CategoryPropertiesValidationView.jvm_validationInfo_0)

CategoryPropertiesValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryPropertiesValidationView.jclass, "jm_toValidationInfoDoc_0", CategoryPropertiesValidationView.jvm_toValidationInfoDoc_0)

CategoryPropertiesValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(CategoryPropertiesValidationView.jclass, "jm_toValidationInfoNode_1", CategoryPropertiesValidationView.jvm_toValidationInfoNode_1)



