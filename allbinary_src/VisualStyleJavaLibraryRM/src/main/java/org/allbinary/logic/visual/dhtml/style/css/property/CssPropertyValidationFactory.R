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
# package org.allbinary.logic.visual.dhtml.style.css.property

CssPropertyValidationFactory.jclass <- JR.newClass("CssPropertyValidationFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CssPropertyValidationFactory.jclinitDone <- FALSE
CssPropertyValidationFactory.jclinit <- function() {
    if (!CssPropertyValidationFactory.jclinitDone) {
        CssPropertyValidationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssPropertyValidationFactory.jfields <- function(this) {
    invisible(NULL)
}

CssPropertyValidationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssPropertyValidationFactory.jfields(this)
    invisible(this)
}
CssPropertyValidationFactory.jnew_0 <- function() { this <- JR.newObject(CssPropertyValidationFactory.jclass); CssPropertyValidationFactory.jinit_0(this); this }

CssPropertyValidationFactory.jm_getInstance_1 <- function(node) {
        return(FontFamilyValidation.jnew_1(node))
}



