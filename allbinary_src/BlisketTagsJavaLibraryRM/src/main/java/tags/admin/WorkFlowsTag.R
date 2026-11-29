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
# package tags.admin

WorkFlowsTag.jclass <- JR.newClass("WorkFlowsTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
WorkFlowsTag.jclinitDone <- FALSE
WorkFlowsTag.jclinit <- function() {
    if (!WorkFlowsTag.jclinitDone) {
        WorkFlowsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowsTag.jfields <- function(this) {
    invisible(NULL)
}

WorkFlowsTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    WorkFlowsTag.jfields(this)
    invisible(this)
}
WorkFlowsTag.jnew_0 <- function() { this <- JR.newObject(WorkFlowsTag.jclass); WorkFlowsTag.jinit_0(this); this }

WorkFlowsTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_NEW()) == 0) {
                    JR.send(this, "jm_setName_1", "New WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.NewView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Add Validation WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.AddValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.WorkflowsValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.EditValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0) {
                    JR.send(this, "jm_setName_1", "Update Validation WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.UpdateValidationView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Delete Validation WorkFlow View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.workflow.DeleteValidationView")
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
                return(JR.sendSuper(WorkFlowsTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowsTag.jclass, "jm_doStartTag_0", WorkFlowsTag.jvm_doStartTag_0)



