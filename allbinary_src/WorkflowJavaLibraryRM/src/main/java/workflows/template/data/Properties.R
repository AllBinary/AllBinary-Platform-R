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
# package workflows.template.data

Properties.jclass <- JR.newClass("Properties", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, propertiesHashMap = NULL), FALSE)
Properties.jclinitDone <- FALSE
Properties.jclinit <- function() {
    if (!Properties.jclinitDone) {
        Properties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Properties.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

Properties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Properties.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", "Start/Tag", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(this)
}
Properties.jnew_0 <- function() { this <- JR.newObject(Properties.jclass); Properties.jinit_0(this); this }

Properties.jvm_getPropertiesHashMap_0 <- function(this) {
        return(this$propertiesHashMap)
}
JR.defineMethod(Properties.jclass, "jm_getPropertiesHashMap_0", Properties.jvm_getPropertiesHashMap_0)

Properties.jvm_doEndTag_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", "Tag Ended", this, "doEndTag")
        }
        this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(TagSupport.jstatic_EVAL_PAGE())
}
JR.defineMethod(Properties.jclass, "jm_doEndTag_0", Properties.jvm_doEndTag_0)



