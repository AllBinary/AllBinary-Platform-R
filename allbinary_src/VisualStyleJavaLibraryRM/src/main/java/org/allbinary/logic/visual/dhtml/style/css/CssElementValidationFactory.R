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
# package org.allbinary.logic.visual.dhtml.style.css

CssElementValidationFactory.jclass <- JR.newClass("CssElementValidationFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CssElementValidationFactory.jclinitDone <- FALSE
CssElementValidationFactory.jclinit <- function() {
    if (!CssElementValidationFactory.jclinitDone) {
        CssElementValidationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssElementValidationFactory.jfields <- function(this) {
    invisible(NULL)
}

CssElementValidationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssElementValidationFactory.jfields(this)
    invisible(this)
}
CssElementValidationFactory.jnew_0 <- function() { this <- JR.newObject(CssElementValidationFactory.jclass); CssElementValidationFactory.jinit_0(this); this }

CssElementValidationFactory.jm_getInstance_1 <- function(node) {
        return(CssElementValidation.jnew_1(node))
}



