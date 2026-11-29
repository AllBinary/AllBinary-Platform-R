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
# package tags.admin.inventory

DownloadItemTag.jclass <- JR.newClass("DownloadItemTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
DownloadItemTag.jclinitDone <- FALSE
DownloadItemTag.jclinit <- function() {
    if (!DownloadItemTag.jclinitDone) {
        DownloadItemTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadItemTag.jfields <- function(this) {
    invisible(NULL)
}

DownloadItemTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    DownloadItemTag.jfields(this)
    invisible(this)
}
DownloadItemTag.jnew_0 <- function() { this <- JR.newObject(DownloadItemTag.jclass); DownloadItemTag.jinit_0(this); this }

DownloadItemTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Add Inventory Item Validation View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.inventory.download.AddFileValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Delete Inventory Item Validation View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.inventory.download.DeleteFileValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Edit Inventory Item Validation View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.inventory.download.EditValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_NEW()) == 0) {
                    JR.send(this, "jm_setName_1", "New Inventory Item Validation View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.inventory.download.NewValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0) {
                    JR.send(this, "jm_setName_1", "Update Inventory Item Validation View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.inventory.download.UpdateFileValidationView")
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(DownloadItemTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(DownloadItemTag.jclass, "jm_doStartTag_0", DownloadItemTag.jvm_doStartTag_0)



