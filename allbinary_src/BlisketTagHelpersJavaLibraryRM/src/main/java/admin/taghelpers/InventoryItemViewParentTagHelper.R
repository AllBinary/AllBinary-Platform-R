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
# package admin.taghelpers

InventoryItemViewParentTagHelper.jclass <- JR.newClass("InventoryItemViewParentTagHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
InventoryItemViewParentTagHelper.jcell_instance <- NULL
InventoryItemViewParentTagHelper.jclinitDone <- FALSE
InventoryItemViewParentTagHelper.jclinit <- function() {
    if (!InventoryItemViewParentTagHelper.jclinitDone) {
        InventoryItemViewParentTagHelper.jclinitDone <<- TRUE
        InventoryItemViewParentTagHelper.jcell_instance <<- InventoryItemViewParentTagHelper.jnew_0()
    }
    invisible(NULL)
}
InventoryItemViewParentTagHelper.jstatic_instance <- function() { InventoryItemViewParentTagHelper.jclinit(); InventoryItemViewParentTagHelper.jcell_instance }
InventoryItemViewParentTagHelper.jsetstatic_instance <- function(jvalue) { InventoryItemViewParentTagHelper.jclinit(); InventoryItemViewParentTagHelper.jcell_instance <<- jvalue; invisible(jvalue) }

InventoryItemViewParentTagHelper.jfields <- function(this) {
    invisible(NULL)
}
InventoryItemViewParentTagHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryItemViewParentTagHelper.jfields(this)
    invisible(this)
}
InventoryItemViewParentTagHelper.jnew_0 <- function() { this <- JR.newObject(InventoryItemViewParentTagHelper.jclass); InventoryItemViewParentTagHelper.jinit_0(this); this }

InventoryItemViewParentTagHelper.jm_getInstance_0 <- function() {
        return(InventoryItemViewParentTagHelper.jstatic_instance())
}

InventoryItemViewParentTagHelper.jvm_getInventoryItemView_1 <- function(this, inventoryTag) {
        if (!is.null(inventoryTag)) {
            JR.send(this, "jm_checkForValidationViewHelper_1", JR.send(inventoryTag, "jm_getHelper_0"))
            validationViewHelper <- JR.send(inventoryTag, "jm_getHelper_0")
            viewObject <- JR.send(validationViewHelper, "jm_getViewObject_0")
            if (JR.send(viewObject, "jm_getTypeId_0") != InventoryItemView.jstatic_TYPE_ID()) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Must have ")
                JR.send(stringBuffer, "jm_append_1", "InventoryItemView and not: ")
                JR.send(stringBuffer, "jm_append_1", JR.className(JR.send(inventoryTag, "jm_getHelper_0")))
                JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
            }
            return(viewObject)
        } else {
            JR.throw(Exception.jnew_1("Must have parent tag."))
        }
}
JR.defineMethod(InventoryItemViewParentTagHelper.jclass, "jm_getInventoryItemView_1", InventoryItemViewParentTagHelper.jvm_getInventoryItemView_1)

InventoryItemViewParentTagHelper.jvm_getDownloadableInventoryItemView_1 <- function(this, inventoryTag) {
        if (!is.null(inventoryTag)) {
            JR.send(this, "jm_checkForValidationViewHelper_1", JR.send(inventoryTag, "jm_getHelper_0"))
            validationViewHelper <- JR.send(inventoryTag, "jm_getHelper_0")
            viewObject <- JR.send(validationViewHelper, "jm_getViewObject_0")
            if (JR.send(viewObject, "jm_getTypeId_0") != DownloadableInventoryItemView.jstatic_TYPE_ID()) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Must have ")
                JR.send(stringBuffer, "jm_append_1", "DownloadableInventoryItemView and not: ")
                JR.send(stringBuffer, "jm_append_1", JR.className(JR.send(inventoryTag, "jm_getHelper_0")))
                JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
            }
            return(viewObject)
        } else {
            JR.throw(Exception.jnew_1("Must have parent tag."))
        }
}
JR.defineMethod(InventoryItemViewParentTagHelper.jclass, "jm_getDownloadableInventoryItemView_1", InventoryItemViewParentTagHelper.jvm_getDownloadableInventoryItemView_1)

InventoryItemViewParentTagHelper.jvm_getRequestMapInterface_1 <- function(this, inventoryTag) {
        if (!is.null(inventoryTag)) {
            JR.send(this, "jm_checkForValidationViewHelper_1", JR.send(inventoryTag, "jm_getHelper_0"))
            validationViewHelper <- JR.send(inventoryTag, "jm_getHelper_0")
            viewObject <- JR.send(validationViewHelper, "jm_getViewObject_0")
            if (JR.send(viewObject, "jm_getTypeId_0") != InventoryItemView.jstatic_TYPE_ID() && JR.send(viewObject, "jm_getTypeId_0") != DownloadableInventoryItemView.jstatic_TYPE_ID()) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Must have ")
                JR.send(stringBuffer, "jm_append_1", "specific TYPE_ID and not: ")
                JR.send(stringBuffer, "jm_append_1", JR.className(JR.send(inventoryTag, "jm_getHelper_0")))
                JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
            }
            return(viewObject)
        } else {
            JR.throw(Exception.jnew_1("Must have parent tag."))
        }
}
JR.defineMethod(InventoryItemViewParentTagHelper.jclass, "jm_getRequestMapInterface_1", InventoryItemViewParentTagHelper.jvm_getRequestMapInterface_1)

InventoryItemViewParentTagHelper.jvm_checkForValidationViewHelper_1 <- function(this, helperObject) {
        if (!(JR.instanceOf(helperObject, ValidationViewHelper.jclass))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Must have ")
            JR.send(stringBuffer, "jm_append_1", "ValidationViewHelper")
            JR.send(stringBuffer, "jm_append_1", "and not: ")
            JR.send(stringBuffer, "jm_append_1", JR.className(helperObject))
            JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
        }
}
JR.defineMethod(InventoryItemViewParentTagHelper.jclass, "jm_checkForValidationViewHelper_1", InventoryItemViewParentTagHelper.jvm_checkForValidationViewHelper_1)



