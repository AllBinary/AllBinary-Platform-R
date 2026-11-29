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
# package admin.tags

AbTagData.jclass <- JR.newClass("AbTagData", function() JObject.jclass, function() list(),
    list(), FALSE)
AbTagData.jcell_PARENT <- NULL
AbTagData.jclinitDone <- FALSE
AbTagData.jclinit <- function() {
    if (!AbTagData.jclinitDone) {
        AbTagData.jclinitDone <<- TRUE
        AbTagData.jcell_PARENT <<- "TAG_PARENT"
    }
    invisible(NULL)
}
AbTagData.jstatic_PARENT <- function() { AbTagData.jclinit(); AbTagData.jcell_PARENT }
AbTagData.jsetstatic_PARENT <- function(jvalue) { AbTagData.jclinit(); AbTagData.jcell_PARENT <<- jvalue; invisible(jvalue) }

AbTagData.jfields <- function(this) {
    invisible(NULL)
}

AbTagData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbTagData.jfields(this)
    invisible(this)
}
AbTagData.jnew_0 <- function() { this <- JR.newObject(AbTagData.jclass); AbTagData.jinit_0(this); this }



