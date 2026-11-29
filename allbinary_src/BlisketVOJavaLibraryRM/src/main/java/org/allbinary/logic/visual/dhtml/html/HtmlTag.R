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
# package org.allbinary.logic.visual.dhtml.html

HtmlTag.jclass <- JR.newClass("HtmlTag", function() JObject.jclass, function() list(),
    list(otherAttributes = NULL), FALSE)
HtmlTag.jclinitDone <- FALSE
HtmlTag.jclinit <- function() {
    if (!HtmlTag.jclinitDone) {
        HtmlTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HtmlTag.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlTag.jfields(this)
        this$otherAttributes <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(this)
}
HtmlTag.jnew_0 <- function() { this <- JR.newObject(HtmlTag.jclass); HtmlTag.jinit_0(this); this }

HtmlTag.jvm_addAttribute_2 <- function(this, key, value) {
        JR.send(this$otherAttributes, "jm_put_2", key, value)
}
JR.defineMethod(HtmlTag.jclass, "jm_addAttribute_2", HtmlTag.jvm_addAttribute_2)



