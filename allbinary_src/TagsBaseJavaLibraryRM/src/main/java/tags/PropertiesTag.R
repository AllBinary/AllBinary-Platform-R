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
# package tags

PropertiesTag.jclass <- JR.newClass("PropertiesTag", function() CommandTag.jclass, function() list(),
    list(logUtil = NULL, propertiesHashMap = NULL), FALSE)
PropertiesTag.jclinitDone <- FALSE
PropertiesTag.jclinit <- function() {
    if (!PropertiesTag.jclinitDone) {
        PropertiesTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PropertiesTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PropertiesTag.jinit_0 <- function(this) {
    CommandTag.jinit_0(this)
    PropertiesTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(this)
}
PropertiesTag.jnew_0 <- function() { this <- JR.newObject(PropertiesTag.jclass); PropertiesTag.jinit_0(this); this }

PropertiesTag.jvm_getPropertiesHashMap_0 <- function(this) {
        return(this$propertiesHashMap)
}
JR.defineMethod(PropertiesTag.jclass, "jm_getPropertiesHashMap_0", PropertiesTag.jvm_getPropertiesHashMap_0)

PropertiesTag.jvm_doEndTag_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", "Tag Ended", this, "doEndTag")
        }
        this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(CommandTag.jstatic_EVAL_PAGE())
}
JR.defineMethod(PropertiesTag.jclass, "jm_doEndTag_0", PropertiesTag.jvm_doEndTag_0)



