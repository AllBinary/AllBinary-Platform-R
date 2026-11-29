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

DownloadItemsTag.jclass <- JR.newClass("DownloadItemsTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
DownloadItemsTag.jclinitDone <- FALSE
DownloadItemsTag.jclinit <- function() {
    if (!DownloadItemsTag.jclinitDone) {
        DownloadItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadItemsTag.jfields <- function(this) {
    invisible(NULL)
}

DownloadItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    DownloadItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", DownloadItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", DownloadItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
DownloadItemsTag.jnew_0 <- function() { this <- JR.newObject(DownloadItemsTag.jclass); DownloadItemsTag.jinit_0(this); this }

DownloadItemsTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_BACKUP()) != 0 && JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_RESTORE()) != 0 && JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "CREATE")) != 0 && JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DROP")) != 0) {
                        parentTag <- JR.send(this, "jm_getParent_0")
                        JR.send(ParentInventoryTagHelper.jm_getInstance_0(), "jm_isValid_2", this, parentTag)
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", AbTagData.jstatic_PARENT(), parentTag)
                    }
                    return(JR.sendSuper(DownloadItemsTag.jclass, this, "jm_doStartTag_0"))
                }
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DownloadItemsTag.jclass, "jm_doStartTag_0", DownloadItemsTag.jvm_doStartTag_0)



