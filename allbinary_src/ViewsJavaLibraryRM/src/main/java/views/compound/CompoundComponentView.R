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
# package views.compound

CompoundComponentView.jclass <- JR.newClass("CompoundComponentView", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CompoundComponentView.jclinitDone <- FALSE
CompoundComponentView.jclinit <- function() {
    if (!CompoundComponentView.jclinitDone) {
        CompoundComponentView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundComponentView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CompoundComponentView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        CompoundComponentView.jfields(this)
    invisible(this)
}
CompoundComponentView.jnew_1 <- function(jp1) { this <- JR.newObject(CompoundComponentView.jclass); CompoundComponentView.jinit_1(this, jp1); this }

CompoundComponentView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_getDoc_0"))
            result <- JR.send(CompoundTransform.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0")), "jm_translate_1", success)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CompoundComponentView.jclass, "jm_view_0", CompoundComponentView.jvm_view_0)



