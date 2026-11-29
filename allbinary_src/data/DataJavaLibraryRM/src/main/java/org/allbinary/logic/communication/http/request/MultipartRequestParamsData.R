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

MultipartRequestParamsData.jclass <- JR.newClass("MultipartRequestParamsData", function() JObject.jclass, function() list(),
    list(), FALSE)
MultipartRequestParamsData.jcell_HASHMAP <- NULL
MultipartRequestParamsData.jclinitDone <- FALSE
MultipartRequestParamsData.jclinit <- function() {
    if (!MultipartRequestParamsData.jclinitDone) {
        MultipartRequestParamsData.jclinitDone <<- TRUE
        MultipartRequestParamsData.jcell_HASHMAP <<- "MULTIPART_REQUEST_HASHMAP"
    }
    invisible(NULL)
}
MultipartRequestParamsData.jstatic_HASHMAP <- function() { MultipartRequestParamsData.jclinit(); MultipartRequestParamsData.jcell_HASHMAP }
MultipartRequestParamsData.jsetstatic_HASHMAP <- function(jvalue) { MultipartRequestParamsData.jclinit(); MultipartRequestParamsData.jcell_HASHMAP <<- jvalue; invisible(jvalue) }

MultipartRequestParamsData.jfields <- function(this) {
    invisible(NULL)
}

MultipartRequestParamsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MultipartRequestParamsData.jfields(this)
    invisible(this)
}
MultipartRequestParamsData.jnew_0 <- function() { this <- JR.newObject(MultipartRequestParamsData.jclass); MultipartRequestParamsData.jinit_0(this); this }



