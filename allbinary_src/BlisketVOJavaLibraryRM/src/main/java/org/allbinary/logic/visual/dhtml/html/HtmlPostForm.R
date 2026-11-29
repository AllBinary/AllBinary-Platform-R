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

HtmlPostForm.jclass <- JR.newClass("HtmlPostForm", function() HtmlForm.jclass, function() list(),
    list(), FALSE)
HtmlPostForm.jclinitDone <- FALSE
HtmlPostForm.jclinit <- function() {
    if (!HtmlPostForm.jclinitDone) {
        HtmlPostForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlPostForm.jfields <- function(this) {
    invisible(NULL)
}

HtmlPostForm.jinit_1 <- function(this, action) {
        HtmlForm.jinit_1(this, action)
        HtmlPostForm.jfields(this)
        JR.send(this, "jm_setPost_0")
    invisible(this)
}
HtmlPostForm.jnew_1 <- function(jp1) { this <- JR.newObject(HtmlPostForm.jclass); HtmlPostForm.jinit_1(this, jp1); this }



