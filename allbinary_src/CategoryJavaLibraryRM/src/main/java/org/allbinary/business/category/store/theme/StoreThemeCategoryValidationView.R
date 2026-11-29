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

StoreThemeCategoryValidationView.jclass <- JR.newClass("StoreThemeCategoryValidationView", function() StoreThemeCategoryView.jclass, function() list(ValidationInterface.jclass),
    list(), FALSE)
StoreThemeCategoryValidationView.jclinitDone <- FALSE
StoreThemeCategoryValidationView.jclinit <- function() {
    if (!StoreThemeCategoryValidationView.jclinitDone) {
        StoreThemeCategoryValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoryValidationView.jfields <- function(this) {
    invisible(NULL)
}

StoreThemeCategoryValidationView.jinit_1 <- function(this, categoryInterface) {
        StoreThemeCategoryView.jinit_1(this, categoryInterface)
        StoreThemeCategoryValidationView.jfields(this)
    invisible(this)
}
StoreThemeCategoryValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoryValidationView.jclass); StoreThemeCategoryValidationView.jinit_1(this, jp1); this }

StoreThemeCategoryValidationView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(StoreThemeCategoryValidationView.jclass, "jm_isValid_0", StoreThemeCategoryValidationView.jvm_isValid_0)

StoreThemeCategoryValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreThemeCategoryValidationView.jclass, "jm_toValidationInfoDoc_0", StoreThemeCategoryValidationView.jvm_toValidationInfoDoc_0)

StoreThemeCategoryValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(StoreThemeCategoryValidationView.jclass, "jm_toValidationInfoNode_1", StoreThemeCategoryValidationView.jvm_toValidationInfoNode_1)

StoreThemeCategoryValidationView.jvm_validationInfo_0 <- function(this) {
        return("Error")
}
JR.defineMethod(StoreThemeCategoryValidationView.jclass, "jm_validationInfo_0", StoreThemeCategoryValidationView.jvm_validationInfo_0)



