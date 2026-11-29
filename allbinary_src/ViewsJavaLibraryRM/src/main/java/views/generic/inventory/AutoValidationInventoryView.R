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

AutoValidationInventoryView.jclass <- JR.newClass("AutoValidationInventoryView", function() InventoryView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
AutoValidationInventoryView.jclinitDone <- FALSE
AutoValidationInventoryView.jclinit <- function() {
    if (!AutoValidationInventoryView.jclinitDone) {
        AutoValidationInventoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AutoValidationInventoryView.jfields <- function(this) {
    invisible(NULL)
}

AutoValidationInventoryView.jinit_1 <- function(this, transformInfoInterface) {
        InventoryView.jinit_1(this, transformInfoInterface)
        AutoValidationInventoryView.jfields(this)
    invisible(this)
}
AutoValidationInventoryView.jnew_1 <- function(jp1) { this <- JR.newObject(AutoValidationInventoryView.jclass); AutoValidationInventoryView.jinit_1(this, jp1); this }

AutoValidationInventoryView.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(AutoValidationInventoryView.jclass, "jm_isValid_0", AutoValidationInventoryView.jvm_isValid_0)

AutoValidationInventoryView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AutoValidationInventoryView.jclass, "jm_toValidationInfoDoc_0", AutoValidationInventoryView.jvm_toValidationInfoDoc_0)

AutoValidationInventoryView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AutoValidationInventoryView.jclass, "jm_toValidationInfoNode_1", AutoValidationInventoryView.jvm_toValidationInfoNode_1)

AutoValidationInventoryView.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AutoValidationInventoryView.jclass, "jm_validationInfo_0", AutoValidationInventoryView.jvm_validationInfo_0)

AutoValidationInventoryView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AutoValidationInventoryView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AutoValidationInventoryView.jclass, "jm_getTransformInfoInterface_0", AutoValidationInventoryView.jvm_getTransformInfoInterface_0)



