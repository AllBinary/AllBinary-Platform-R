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

HtmlTags.jclass <- JR.newClass("HtmlTags", function() JObject.jclass, function() list(),
    list(htmlTagVector = NULL), FALSE)
HtmlTags.jclinitDone <- FALSE
HtmlTags.jclinit <- function() {
    if (!HtmlTags.jclinitDone) {
        HtmlTags.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlTags.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HtmlTags.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlTags.jfields(this)
        this$htmlTagVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
HtmlTags.jnew_0 <- function() { this <- JR.newObject(HtmlTags.jclass); HtmlTags.jinit_0(this); this }

HtmlTags.jvm_get_1 <- function(this, index) {
        return(JR.send(this$htmlTagVector, "jm_get_1", index))
}
JR.defineMethod(HtmlTags.jclass, "jm_get_1", HtmlTags.jvm_get_1)

HtmlTags.jvm_add_1 <- function(this, htmlTag) {
        JR.send(this$htmlTagVector, "jm_add_1", htmlTag)
}
JR.defineMethod(HtmlTags.jclass, "jm_add_1", HtmlTags.jvm_add_1)

HtmlTags.jvm_size_0 <- function(this) {
        return(JR.send(this$htmlTagVector, "jm_size_0"))
}
JR.defineMethod(HtmlTags.jclass, "jm_size_0", HtmlTags.jvm_size_0)



