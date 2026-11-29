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
# package org.allbinary.data.tree.dom

AbXslHelper.jclass <- JR.newClass("AbXslHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
AbXslHelper.jcell_instance <- NULL
AbXslHelper.jclinitDone <- FALSE
AbXslHelper.jclinit <- function() {
    if (!AbXslHelper.jclinitDone) {
        AbXslHelper.jclinitDone <<- TRUE
        AbXslHelper.jcell_instance <<- AbXslHelper.jnew_0()
    }
    invisible(NULL)
}
AbXslHelper.jstatic_instance <- function() { AbXslHelper.jclinit(); AbXslHelper.jcell_instance }
AbXslHelper.jsetstatic_instance <- function(jvalue) { AbXslHelper.jclinit(); AbXslHelper.jcell_instance <<- jvalue; invisible(jvalue) }

AbXslHelper.jfields <- function(this) {
    invisible(NULL)
}
AbXslHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbXslHelper.jfields(this)
    invisible(this)
}
AbXslHelper.jnew_0 <- function() { this <- JR.newObject(AbXslHelper.jclass); AbXslHelper.jinit_0(this); this }

AbXslHelper.jm_getInstance_0 <- function() {
        return(AbXslHelper.jstatic_instance())
}

AbXslHelper.jvm_translate_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(AbXslHelper.jclass, "jm_translate_2", AbXslHelper.jvm_translate_2)



