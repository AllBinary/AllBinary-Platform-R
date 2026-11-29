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
# package org.allbinary.game.configuration.feature

InGameFeatureChoiceGroups.jclass <- JR.newClass("InGameFeatureChoiceGroups", function() JObject.jclass, function() list(),
    list(hashtable = NULL), FALSE)
InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <- NULL
InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <- NULL
InGameFeatureChoiceGroups.jclinitDone <- FALSE
InGameFeatureChoiceGroups.jclinit <- function() {
    if (!InGameFeatureChoiceGroups.jclinitDone) {
        InGameFeatureChoiceGroups.jclinitDone <<- TRUE
        InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <<- InGameFeatureChoiceGroups.jnew_0()
        InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <<- InGameFeatureChoiceGroups.jnew_0()
    }
    invisible(NULL)
}
InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive <- function() { InGameFeatureChoiceGroups.jclinit(); InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive }
InGameFeatureChoiceGroups.jsetstatic_gameFeatureChoiceGroupsExclusive <- function(jvalue) { InGameFeatureChoiceGroups.jclinit(); InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsExclusive <<- jvalue; invisible(jvalue) }
InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple <- function() { InGameFeatureChoiceGroups.jclinit(); InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple }
InGameFeatureChoiceGroups.jsetstatic_gameFeatureChoiceGroupsMultiple <- function(jvalue) { InGameFeatureChoiceGroups.jclinit(); InGameFeatureChoiceGroups.jcell_gameFeatureChoiceGroupsMultiple <<- jvalue; invisible(jvalue) }

InGameFeatureChoiceGroups.jfields <- function(this) {
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}

InGameFeatureChoiceGroups.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InGameFeatureChoiceGroups.jfields(this)
    invisible(this)
}
InGameFeatureChoiceGroups.jnew_0 <- function() { this <- JR.newObject(InGameFeatureChoiceGroups.jclass); InGameFeatureChoiceGroups.jinit_0(this); this }

InGameFeatureChoiceGroups.jm_getExclusiveInstance_0 <- function() {
        return(InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsExclusive())
}

InGameFeatureChoiceGroups.jm_getMultipleInstance_0 <- function() {
        return(InGameFeatureChoiceGroups.jstatic_gameFeatureChoiceGroupsMultiple())
}

InGameFeatureChoiceGroups.jvm_get_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(InGameFeatureChoiceGroups.jclass, "jm_get_0", InGameFeatureChoiceGroups.jvm_get_0)

InGameFeatureChoiceGroups.jvm_add_2 <- function(this, name, list) {
        JR.send(this$hashtable, "jm_put_2", name, list)
}
JR.defineMethod(InGameFeatureChoiceGroups.jclass, "jm_add_2", InGameFeatureChoiceGroups.jvm_add_2)



