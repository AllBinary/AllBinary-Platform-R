# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic

PropertyInitUtil.jclass <- JR.newClass("PropertyInitUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PropertyInitUtil.jcell_instance <- NULL
PropertyInitUtil.jclinitDone <- FALSE
PropertyInitUtil.jclinit <- function() {
    if (!PropertyInitUtil.jclinitDone) {
        PropertyInitUtil.jclinitDone <<- TRUE
        PropertyInitUtil.jcell_instance <<- PropertyInitUtil.jnew_0()
    }
    invisible(NULL)
}
PropertyInitUtil.jstatic_instance <- function() { PropertyInitUtil.jclinit(); PropertyInitUtil.jcell_instance }
PropertyInitUtil.jsetstatic_instance <- function(jvalue) { PropertyInitUtil.jclinit(); PropertyInitUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PropertyInitUtil.jfields <- function(this) {
    invisible(NULL)
}
PropertyInitUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PropertyInitUtil.jfields(this)
    invisible(this)
}
PropertyInitUtil.jnew_0 <- function() { this <- JR.newObject(PropertyInitUtil.jclass); PropertyInitUtil.jinit_0(this); this }

PropertyInitUtil.jm_getInstance_1 <- function(value) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        logUtil <- LogUtil.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "PropertyInitUtil: "), "jm_appendint_1", value)), logUtil, JR.get(commonStrings, "CONSTRUCTOR"))
        return(PropertyInitUtil.jstatic_instance())
}



