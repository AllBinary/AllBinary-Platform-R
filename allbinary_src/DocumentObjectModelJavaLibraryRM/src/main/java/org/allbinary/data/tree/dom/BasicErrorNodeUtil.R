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
# package org.allbinary.data.tree.dom

BasicErrorNodeUtil.jclass <- JR.newClass("BasicErrorNodeUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicErrorNodeUtil.jclinitDone <- FALSE
BasicErrorNodeUtil.jclinit <- function() {
    if (!BasicErrorNodeUtil.jclinitDone) {
        BasicErrorNodeUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicErrorNodeUtil.jfields <- function(this) {
    invisible(NULL)
}

BasicErrorNodeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicErrorNodeUtil.jfields(this)
    invisible(this)
}
BasicErrorNodeUtil.jnew_0 <- function() { this <- JR.newObject(BasicErrorNodeUtil.jclass); BasicErrorNodeUtil.jinit_0(this); this }

BasicErrorNodeUtil.jm_get_2 <- function(document, errorText) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", JR.get(ErrorData.jm_getInstance_0(), "NAME"))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ErrorData.jm_getInstance_0(), "TEXT"), errorText))
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(Exception.jnew_1("Error Node Creation Failure"))
            } else JR.throw(jcaught1)
        }
}



