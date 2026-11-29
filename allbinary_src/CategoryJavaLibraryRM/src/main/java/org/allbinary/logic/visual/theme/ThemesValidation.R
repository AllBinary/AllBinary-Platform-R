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
# package org.allbinary.logic.visual.theme

ThemesValidation.jclass <- JR.newClass("ThemesValidation", function() Validation.jclass, function() list(DomNodeInterface.jclass),
    list(themeVector = NULL), FALSE)
ThemesValidation.jclinitDone <- FALSE
ThemesValidation.jclinit <- function() {
    if (!ThemesValidation.jclinitDone) {
        ThemesValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThemesValidation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ThemesValidation.jinit_0 <- function(this) {
    Validation.jinit_0(this)
    ThemesValidation.jfields(this)
        this$themeVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
ThemesValidation.jnew_0 <- function() { this <- JR.newObject(ThemesValidation.jclass); ThemesValidation.jinit_0(this); this }

ThemesValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
ThemesValidation.jnew_1 <- function(jp1) { this <- JR.newObject(ThemesValidation.jclass); ThemesValidation.jinit_1(this, jp1); this }

ThemesValidation.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(ThemesValidation.jclass, "jm_isValid_0", ThemesValidation.jvm_isValid_0)

ThemesValidation.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ThemesValidation.jclass, "jm_validationInfo_0", ThemesValidation.jvm_validationInfo_0)

ThemesValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ThemesValidation.jclass, "jm_toValidationInfoDoc_0", ThemesValidation.jvm_toValidationInfoDoc_0)

ThemesValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(ThemesValidation.jclass, "jm_toValidationInfoNode_1", ThemesValidation.jvm_toValidationInfoNode_1)

ThemesValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(ThemesData.jm_getInstance_0(), "NAME"))
        size <- JR.send(this$themeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            themeDomNodeInterface <- JR.send(this$themeVector, "jm_get_1", i)
            JR.send(node, "jm_appendChild_1", JR.send(themeDomNodeInterface, "jm_toXmlNode_1", document))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(ThemesValidation.jclass, "jm_toXmlNode_1", ThemesValidation.jvm_toXmlNode_1)



