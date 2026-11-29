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
# package org.allbinary.business.category.store.theme

StoreThemeCategoryPathValidationView.jclass <- JR.newClass("StoreThemeCategoryPathValidationView", function() StoreThemeCategoryPathView.jclass, function() list(ValidationInterface.jclass),
    list(), FALSE)
StoreThemeCategoryPathValidationView.jclinitDone <- FALSE
StoreThemeCategoryPathValidationView.jclinit <- function() {
    if (!StoreThemeCategoryPathValidationView.jclinitDone) {
        StoreThemeCategoryPathValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoryPathValidationView.jfields <- function(this) {
    invisible(NULL)
}

StoreThemeCategoryPathValidationView.jinit_1 <- function(this, categoryInterface) {
        StoreThemeCategoryPathView.jinit_1(this, categoryInterface)
        StoreThemeCategoryPathValidationView.jfields(this)
    invisible(this)
}
StoreThemeCategoryPathValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoryPathValidationView.jclass); StoreThemeCategoryPathValidationView.jinit_1(this, jp1); this }

StoreThemeCategoryPathValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(StoreThemeCategoryPathValidationView.jclass, "jm_isValid_0", StoreThemeCategoryPathValidationView.jvm_isValid_0)

StoreThemeCategoryPathValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreThemeCategoryPathValidationView.jclass, "jm_toValidationInfoDoc_0", StoreThemeCategoryPathValidationView.jvm_toValidationInfoDoc_0)

StoreThemeCategoryPathValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(StoreThemeCategoryPathValidationView.jclass, "jm_toValidationInfoNode_1", StoreThemeCategoryPathValidationView.jvm_toValidationInfoNode_1)

StoreThemeCategoryPathValidationView.jvm_validationInfo_0 <- function(this) {
        return("Error")
}
JR.defineMethod(StoreThemeCategoryPathValidationView.jclass, "jm_validationInfo_0", StoreThemeCategoryPathValidationView.jvm_validationInfo_0)



