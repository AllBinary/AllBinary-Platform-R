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

DomNodeListHelper.jclass <- JR.newClass("DomNodeListHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
DomNodeListHelper.jclinitDone <- FALSE
DomNodeListHelper.jclinit <- function() {
    if (!DomNodeListHelper.jclinitDone) {
        DomNodeListHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DomNodeListHelper.jfields <- function(this) {
    invisible(NULL)
}
DomNodeListHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomNodeListHelper.jfields(this)
    invisible(this)
}
DomNodeListHelper.jnew_0 <- function() { this <- JR.newObject(DomNodeListHelper.jclass); DomNodeListHelper.jinit_0(this); this }

DomNodeListHelper.jm_getVector_1 <- function(nodeList) {
        vector <- BasicArrayListD.jnew_0()
        size <- JR.send(nodeList, "jm_getLength_0")
        {
            index <- 0
            while (index < size) {
            JR.send(vector, "jm_add_1", DomNodeHelper.jm_getTextNodeValue_1(JR.send(nodeList, "jm_item_1", index)))
                index <- JR.i32(index + 1)
            }
        }
        return(vector)
}



