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
# package tags.admin.storefront

StoreFrontTag.jclass <- JR.newClass("StoreFrontTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
StoreFrontTag.jclinitDone <- FALSE
StoreFrontTag.jclinit <- function() {
    if (!StoreFrontTag.jclinitDone) {
        StoreFrontTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontTag.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    StoreFrontTag.jfields(this)
    invisible(this)
}
StoreFrontTag.jnew_0 <- function() { this <- JR.newObject(StoreFrontTag.jclass); StoreFrontTag.jinit_0(this); this }

StoreFrontTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Add Validation StoreFront View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.storefront.AddValidationStoreFrontView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Edit Validation StoreFront View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.storefront.EditValidationStoreFrontView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0) {
                    JR.send(this, "jm_setName_1", "Update Validation StoreFront View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.storefront.UpdateValidationStoreFrontView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Delete Validation StoreFront View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.storefront.DeleteValidationStoreFrontView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_BACKUP()) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_RESTORE()) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DROP")) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "CREATE")) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(StoreFrontTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontTag.jclass, "jm_doStartTag_0", StoreFrontTag.jvm_doStartTag_0)



