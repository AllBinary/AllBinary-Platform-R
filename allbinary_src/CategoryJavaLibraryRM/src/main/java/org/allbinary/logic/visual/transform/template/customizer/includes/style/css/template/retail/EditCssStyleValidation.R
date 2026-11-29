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
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

EditCssStyleValidation.jclass <- JR.newClass("EditCssStyleValidation", function() CssStyleValidation.jclass, function() list(ValidationInterface.jclass, DomNodeInterface.jclass),
    list(), FALSE)
EditCssStyleValidation.jclinitDone <- FALSE
EditCssStyleValidation.jclinit <- function() {
    if (!EditCssStyleValidation.jclinitDone) {
        EditCssStyleValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditCssStyleValidation.jfields <- function(this) {
    invisible(NULL)
}

EditCssStyleValidation.jinit_0 <- function(this) {
    CssStyleValidation.jinit_0(this)
    EditCssStyleValidation.jfields(this)
    invisible(this)
}
EditCssStyleValidation.jnew_0 <- function() { this <- JR.newObject(EditCssStyleValidation.jclass); EditCssStyleValidation.jinit_0(this); this }

EditCssStyleValidation.jinit_1 <- function(this, jp1) {
    invisible(this)
}
EditCssStyleValidation.jnew_1 <- function(jp1) { this <- JR.newObject(EditCssStyleValidation.jclass); EditCssStyleValidation.jinit_1(this, jp1); this }

EditCssStyleValidation.jvm_isValid_0 <- function(this) {
        return(JR.sendSuper(EditCssStyleValidation.jclass, this, "jm_isValid_0"))
}
JR.defineMethod(EditCssStyleValidation.jclass, "jm_isValid_0", EditCssStyleValidation.jvm_isValid_0)

EditCssStyleValidation.jvm_validationInfo_0 <- function(this) {
        return(JR.sendSuper(EditCssStyleValidation.jclass, this, "jm_validationInfo_0"))
}
JR.defineMethod(EditCssStyleValidation.jclass, "jm_validationInfo_0", EditCssStyleValidation.jvm_validationInfo_0)

EditCssStyleValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditCssStyleValidation.jclass, "jm_toValidationInfoDoc_0", EditCssStyleValidation.jvm_toValidationInfoDoc_0)

EditCssStyleValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditCssStyleValidation.jclass, "jm_toValidationInfoNode_1", EditCssStyleValidation.jvm_toValidationInfoNode_1)

EditCssStyleValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(StylesData.jm_getInstance_0(), "NAME"))
        styleNode <- JR.send(document, "jm_createElement_1", JR.get(StyleData.jm_getInstance_0(), "NAME"))
        JR.send(node, "jm_appendChild_1", styleNode)
        JR.send(styleNode, "jm_appendChild_1", JR.send(ColorsView.jnew_0(), "jm_toXmlNode_1", document))
        size <- JR.send(this$cssStyleElementVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            styleDomNodeInterface <- JR.send(this$cssStyleElementVector, "jm_get_1", i)
            JR.send(styleNode, "jm_appendChild_1", JR.send(styleDomNodeInterface, "jm_toXmlNode_1", document))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(EditCssStyleValidation.jclass, "jm_toXmlNode_1", EditCssStyleValidation.jvm_toXmlNode_1)



