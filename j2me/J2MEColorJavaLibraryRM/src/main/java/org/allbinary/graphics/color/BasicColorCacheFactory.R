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
# package org.allbinary.graphics.color

BasicColorCacheFactory.jclass <- JR.newClass("BasicColorCacheFactory", function() JObject.jclass, function() list(),
    list(hashtable = NULL), FALSE)
BasicColorCacheFactory.jcell_instance <- NULL
BasicColorCacheFactory.jclinitDone <- FALSE
BasicColorCacheFactory.jclinit <- function() {
    if (!BasicColorCacheFactory.jclinitDone) {
        BasicColorCacheFactory.jclinitDone <<- TRUE
        BasicColorCacheFactory.jcell_instance <<- BasicColorCacheFactory.jnew_0()
    }
    invisible(NULL)
}
BasicColorCacheFactory.jstatic_instance <- function() { BasicColorCacheFactory.jclinit(); BasicColorCacheFactory.jcell_instance }
BasicColorCacheFactory.jsetstatic_instance <- function(jvalue) { BasicColorCacheFactory.jclinit(); BasicColorCacheFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicColorCacheFactory.jfields <- function(this) {
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}

BasicColorCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicColorCacheFactory.jfields(this)
    invisible(this)
}
BasicColorCacheFactory.jnew_0 <- function() { this <- JR.newObject(BasicColorCacheFactory.jclass); BasicColorCacheFactory.jinit_0(this); this }

BasicColorCacheFactory.jm_getInstance_0 <- function() {
        return(BasicColorCacheFactory.jstatic_instance())
}

BasicColorCacheFactory.jvm_add_1 <- function(this, basicDefaultColor) {
        JR.send(this$hashtable, "jm_put_2", JR.send(basicDefaultColor, "jm_intValue_0"), basicDefaultColor)
}
JR.defineMethod(BasicColorCacheFactory.jclass, "jm_add_1", BasicColorCacheFactory.jvm_add_1)

BasicColorCacheFactory.jvm_getAndOrCreate_1 <- function(this, integer) {
        basicColor <- JR.send(this$hashtable, "jm_get_1", integer)
        if (is.null(basicColor)) {
            basicColor <- JR.send(BasicColorFactory.jm_getInstance_0(), "jm_createInstance_1", JR.send(integer, "jm_intValue_0"))
            JR.send(this$hashtable, "jm_put_2", integer, basicColor)
        }
        return(basicColor)
}
JR.defineMethod(BasicColorCacheFactory.jclass, "jm_getAndOrCreate_1", BasicColorCacheFactory.jvm_getAndOrCreate_1)



