#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.graphics.displayable.screen

AboutPaintableFactory.jclass <- JR.newClass("AboutPaintableFactory", function() JObject.jclass, function() list(),
    list(paintableArray = NULL), FALSE)
AboutPaintableFactory.jcell_instance <- NULL
AboutPaintableFactory.jclinitDone <- FALSE
AboutPaintableFactory.jclinit <- function() {
    if (!AboutPaintableFactory.jclinitDone) {
        AboutPaintableFactory.jclinitDone <<- TRUE
        AboutPaintableFactory.jcell_instance <<- AboutPaintableFactory.jnew_0()
    }
    invisible(NULL)
}
AboutPaintableFactory.jstatic_instance <- function() { AboutPaintableFactory.jclinit(); AboutPaintableFactory.jcell_instance }
AboutPaintableFactory.jsetstatic_instance <- function(jvalue) { AboutPaintableFactory.jclinit(); AboutPaintableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AboutPaintableFactory.jfields <- function(this) {
    this$paintableArray <- JR.arrayOf(list(), NullPaintable.jm_getInstance_0())
    invisible(NULL)
}

AboutPaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AboutPaintableFactory.jfields(this)
        INFO <- JR.arrayOf(list(), "Built with the", "AllBinary Platform", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), "Comments or Questions:", "support@allbinary.com")
        DEVELOPERS <- JR.arrayOf(list(), "Developed By:", "Travis Berthelot")
        this$paintableArray <- JR.send(AboutPaintable.jm_getInstance_2(INFO, DEVELOPERS), "jm_getPaintableArrayInstance_0")
    invisible(this)
}
AboutPaintableFactory.jnew_0 <- function() { this <- JR.newObject(AboutPaintableFactory.jclass); AboutPaintableFactory.jinit_0(this); this }

AboutPaintableFactory.jm_getInstance_0 <- function() {
        return(AboutPaintableFactory.jstatic_instance())
}



