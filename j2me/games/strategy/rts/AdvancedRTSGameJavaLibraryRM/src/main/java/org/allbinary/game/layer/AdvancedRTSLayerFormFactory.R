# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

AdvancedRTSLayerFormFactory.jclass <- JR.newClass("AdvancedRTSLayerFormFactory", function() RTSLayerFormFactory.jclass, function() list(),
    list(logUtil = NULL, scrollSelectionForm = NULL), FALSE)
AdvancedRTSLayerFormFactory.jclinitDone <- FALSE
AdvancedRTSLayerFormFactory.jclinit <- function() {
    if (!AdvancedRTSLayerFormFactory.jclinitDone) {
        AdvancedRTSLayerFormFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvancedRTSLayerFormFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AdvancedRTSLayerFormFactory.jinit_2 <- function(this, label, itemArrayFactoryInterface) {
    RTSLayerFormFactory.jinit_0(this)
    AdvancedRTSLayerFormFactory.jfields(this)
        scrollSelectionForm <- ScrollSelectionForm.jm_getNullScrollSelectionForm_0()
        jcaught1 <- tryCatch({
            items <- JR.send(itemArrayFactoryInterface, "jm_getItems_0")
            scrollSelectionForm <- RTSScrollSelectionFormFactory.jm_getInstance_2(label, items)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
        this$scrollSelectionForm <- scrollSelectionForm
    invisible(this)
}
AdvancedRTSLayerFormFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AdvancedRTSLayerFormFactory.jclass); AdvancedRTSLayerFormFactory.jinit_2(this, jp1, jp2); this }

AdvancedRTSLayerFormFactory.jvm_getInstance_1 <- function(this, rtsLayer) {
        return(this$scrollSelectionForm)
}
JR.defineMethod(AdvancedRTSLayerFormFactory.jclass, "jm_getInstance_1", AdvancedRTSLayerFormFactory.jvm_getInstance_1)



