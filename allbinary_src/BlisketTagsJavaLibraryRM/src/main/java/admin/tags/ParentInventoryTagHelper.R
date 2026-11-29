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

ParentInventoryTagHelper.jclass <- JR.newClass("ParentInventoryTagHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
ParentInventoryTagHelper.jcell_instance <- NULL
ParentInventoryTagHelper.jclinitDone <- FALSE
ParentInventoryTagHelper.jclinit <- function() {
    if (!ParentInventoryTagHelper.jclinitDone) {
        ParentInventoryTagHelper.jclinitDone <<- TRUE
        ParentInventoryTagHelper.jcell_instance <<- ParentInventoryTagHelper.jnew_0()
    }
    invisible(NULL)
}
ParentInventoryTagHelper.jstatic_instance <- function() { ParentInventoryTagHelper.jclinit(); ParentInventoryTagHelper.jcell_instance }
ParentInventoryTagHelper.jsetstatic_instance <- function(jvalue) { ParentInventoryTagHelper.jclinit(); ParentInventoryTagHelper.jcell_instance <<- jvalue; invisible(jvalue) }

ParentInventoryTagHelper.jfields <- function(this) {
    invisible(NULL)
}
ParentInventoryTagHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ParentInventoryTagHelper.jfields(this)
    invisible(this)
}
ParentInventoryTagHelper.jnew_0 <- function() { this <- JR.newObject(ParentInventoryTagHelper.jclass); ParentInventoryTagHelper.jinit_0(this); this }

ParentInventoryTagHelper.jm_getInstance_0 <- function() {
        return(ParentInventoryTagHelper.jstatic_instance())
}

ParentInventoryTagHelper.jvm_isValid_2 <- function(this, tagClass, parentTag) {
        if (is.null(parentTag)) {
            JR.throw(Exception.jnew_1("Must have parent tag."))
        } else if (!(JR.instanceOf(parentTag, HelperTag.jclass))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Must have at least a ")
            JR.send(stringBuffer, "jm_append_1", "tags.HelperTag")
            JR.send(stringBuffer, "jm_append_1", " as parent")
            JR.send(stringBuffer, "jm_append_1", "and not: ")
            JR.send(stringBuffer, "jm_append_1", JR.className(parentTag))
            JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
        }
}
JR.defineMethod(ParentInventoryTagHelper.jclass, "jm_isValid_2", ParentInventoryTagHelper.jvm_isValid_2)



