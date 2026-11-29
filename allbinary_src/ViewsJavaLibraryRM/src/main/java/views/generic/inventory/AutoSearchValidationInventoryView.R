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
# package views.generic.inventory

AutoSearchValidationInventoryView.jclass <- JR.newClass("AutoSearchValidationInventoryView", function() InventorySearch.jclass, function() list(),
    list(), FALSE)
AutoSearchValidationInventoryView.jclinitDone <- FALSE
AutoSearchValidationInventoryView.jclinit <- function() {
    if (!AutoSearchValidationInventoryView.jclinitDone) {
        AutoSearchValidationInventoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AutoSearchValidationInventoryView.jfields <- function(this) {
    invisible(NULL)
}

AutoSearchValidationInventoryView.jinit_1 <- function(this, searchRequest) {
        InventorySearch.jinit_1(this, searchRequest)
        AutoSearchValidationInventoryView.jfields(this)
    invisible(this)
}
AutoSearchValidationInventoryView.jnew_1 <- function(jp1) { this <- JR.newObject(AutoSearchValidationInventoryView.jclass); AutoSearchValidationInventoryView.jinit_1(this, jp1); this }

AutoSearchValidationInventoryView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(AutoSearchValidationInventoryView.jclass, "jm_isValid_0", AutoSearchValidationInventoryView.jvm_isValid_0)

AutoSearchValidationInventoryView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AutoSearchValidationInventoryView.jclass, "jm_toValidationInfoDoc_0", AutoSearchValidationInventoryView.jvm_toValidationInfoDoc_0)

AutoSearchValidationInventoryView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AutoSearchValidationInventoryView.jclass, "jm_toValidationInfoNode_1", AutoSearchValidationInventoryView.jvm_toValidationInfoNode_1)

AutoSearchValidationInventoryView.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AutoSearchValidationInventoryView.jclass, "jm_validationInfo_0", AutoSearchValidationInventoryView.jvm_validationInfo_0)



