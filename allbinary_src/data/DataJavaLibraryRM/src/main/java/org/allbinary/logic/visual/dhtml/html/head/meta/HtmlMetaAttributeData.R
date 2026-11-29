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
# package org.allbinary.logic.visual.dhtml.html.head.meta

HtmlMetaAttributeData.jclass <- JR.newClass("HtmlMetaAttributeData", function() JObject.jclass, function() list(),
    list(id = 0, name = NULL), FALSE)
HtmlMetaAttributeData.jclinitDone <- FALSE
HtmlMetaAttributeData.jclinit <- function() {
    if (!HtmlMetaAttributeData.jclinitDone) {
        HtmlMetaAttributeData.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlMetaAttributeData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlMetaAttributeData.jinit_2 <- function(this, id, value) {
    JObject.jinit_0(this)
    HtmlMetaAttributeData.jfields(this)
        this$name <- value
        this$id <- id
    invisible(this)
}
HtmlMetaAttributeData.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HtmlMetaAttributeData.jclass); HtmlMetaAttributeData.jinit_2(this, jp1, jp2); this }

HtmlMetaAttributeData.jvm_equals_1 <- function(this, htmlMetaAttributeData) {
        if (JR.same(JR.get(htmlMetaAttributeData, "id"), this$id)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(HtmlMetaAttributeData.jclass, "jm_equals_1", HtmlMetaAttributeData.jvm_equals_1)

HtmlMetaAttributeData.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(HtmlMetaAttributeData.jclass, "jm_toString_0", HtmlMetaAttributeData.jvm_toString_0)



