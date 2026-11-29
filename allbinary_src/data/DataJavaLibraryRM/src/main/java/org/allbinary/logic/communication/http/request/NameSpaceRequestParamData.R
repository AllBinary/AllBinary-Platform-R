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
# package org.allbinary.logic.communication.http.request

NameSpaceRequestParamData.jclass <- JR.newClass("NameSpaceRequestParamData", function() JObject.jclass, function() list(),
    list(), FALSE)
NameSpaceRequestParamData.jcell_NAME <- NULL
NameSpaceRequestParamData.jcell_VALUE <- NULL
NameSpaceRequestParamData.jcell_PROPERTIES <- NULL
NameSpaceRequestParamData.jcell_SEP <- NULL
NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR <- NULL
NameSpaceRequestParamData.jcell_DOCUMENT <- NULL
NameSpaceRequestParamData.jclinitDone <- FALSE
NameSpaceRequestParamData.jclinit <- function() {
    if (!NameSpaceRequestParamData.jclinitDone) {
        NameSpaceRequestParamData.jclinitDone <<- TRUE
        NameSpaceRequestParamData.jcell_NAME <<- "NAMESPACE_REQUESTDATA_NAME"
        NameSpaceRequestParamData.jcell_VALUE <<- "INPUT_VALUE"
        NameSpaceRequestParamData.jcell_PROPERTIES <<- "_PROPERTIES_"
        NameSpaceRequestParamData.jcell_SEP <<- "_DOT_"
        NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR <<- "_PROPDOT_"
        NameSpaceRequestParamData.jcell_DOCUMENT <<- "NAMESPACE_REQUESTDATA_DOCUMENT"
    }
    invisible(NULL)
}
NameSpaceRequestParamData.jstatic_NAME <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_NAME }
NameSpaceRequestParamData.jsetstatic_NAME <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_NAME <<- jvalue; invisible(jvalue) }
NameSpaceRequestParamData.jstatic_VALUE <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_VALUE }
NameSpaceRequestParamData.jsetstatic_VALUE <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_VALUE <<- jvalue; invisible(jvalue) }
NameSpaceRequestParamData.jstatic_PROPERTIES <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_PROPERTIES }
NameSpaceRequestParamData.jsetstatic_PROPERTIES <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_PROPERTIES <<- jvalue; invisible(jvalue) }
NameSpaceRequestParamData.jstatic_SEP <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_SEP }
NameSpaceRequestParamData.jsetstatic_SEP <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_SEP <<- jvalue; invisible(jvalue) }
NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR }
NameSpaceRequestParamData.jsetstatic_PROPERTIESSEPARATOR <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_PROPERTIESSEPARATOR <<- jvalue; invisible(jvalue) }
NameSpaceRequestParamData.jstatic_DOCUMENT <- function() { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_DOCUMENT }
NameSpaceRequestParamData.jsetstatic_DOCUMENT <- function(jvalue) { NameSpaceRequestParamData.jclinit(); NameSpaceRequestParamData.jcell_DOCUMENT <<- jvalue; invisible(jvalue) }

NameSpaceRequestParamData.jfields <- function(this) {
    invisible(NULL)
}

NameSpaceRequestParamData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NameSpaceRequestParamData.jfields(this)
    invisible(this)
}
NameSpaceRequestParamData.jnew_0 <- function() { this <- JR.newObject(NameSpaceRequestParamData.jclass); NameSpaceRequestParamData.jinit_0(this); this }



