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
# package views.business.context.modules.storefront.customizer.includes.style.css

CssCustomizerView.jclass <- JR.newClass("CssCustomizerView", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL, styleValidationInterface = NULL), FALSE)
CssCustomizerView.jclinitDone <- FALSE
CssCustomizerView.jclinit <- function() {
    if (!CssCustomizerView.jclinitDone) {
        CssCustomizerView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssCustomizerView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CssCustomizerView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        CssCustomizerView.jfields(this)
    invisible(this)
}
CssCustomizerView.jnew_1 <- function(jp1) { this <- JR.newObject(CssCustomizerView.jclass); CssCustomizerView.jinit_1(this, jp1); this }

CssCustomizerView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this$styleValidationInterface)
}
JR.defineMethod(CssCustomizerView.jclass, "jm_addDomNodeInterfaces_0", CssCustomizerView.jvm_addDomNodeInterfaces_0)

CssCustomizerView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(CssCustomizerView.jclass, this, "jm_view_0"))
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
JR.defineMethod(CssCustomizerView.jclass, "jm_view_0", CssCustomizerView.jvm_view_0)



