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
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

HeadingData.jclass <- JR.newClass("HeadingData", function() JObject.jclass, function() list(),
    list(), FALSE)
HeadingData.jcell_NAME <- NULL
HeadingData.jclinitDone <- FALSE
HeadingData.jclinit <- function() {
    if (!HeadingData.jclinitDone) {
        HeadingData.jclinitDone <<- TRUE
        HeadingData.jcell_NAME <<- "HEADER_NAME"
    }
    invisible(NULL)
}
HeadingData.jstatic_NAME <- function() { HeadingData.jclinit(); HeadingData.jcell_NAME }
HeadingData.jsetstatic_NAME <- function(jvalue) { HeadingData.jclinit(); HeadingData.jcell_NAME <<- jvalue; invisible(jvalue) }

HeadingData.jfields <- function(this) {
    invisible(NULL)
}

HeadingData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HeadingData.jfields(this)
    invisible(this)
}
HeadingData.jnew_0 <- function() { this <- JR.newObject(HeadingData.jclass); HeadingData.jinit_0(this); this }



