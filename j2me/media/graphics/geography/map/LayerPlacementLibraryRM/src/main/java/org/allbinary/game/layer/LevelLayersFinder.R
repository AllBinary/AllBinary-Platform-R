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
# package org.allbinary.game.layer

LevelLayersFinder.jclass <- JR.newClass("LevelLayersFinder", function() JObject.jclass, function() list(),
    list(enumerationUtil = NULL), FALSE)
LevelLayersFinder.jcell_instance <- NULL
LevelLayersFinder.jclinitDone <- FALSE
LevelLayersFinder.jclinit <- function() {
    if (!LevelLayersFinder.jclinitDone) {
        LevelLayersFinder.jclinitDone <<- TRUE
        LevelLayersFinder.jcell_instance <<- LevelLayersFinder.jnew_0()
    }
    invisible(NULL)
}
LevelLayersFinder.jstatic_instance <- function() { LevelLayersFinder.jclinit(); LevelLayersFinder.jcell_instance }
LevelLayersFinder.jsetstatic_instance <- function(jvalue) { LevelLayersFinder.jclinit(); LevelLayersFinder.jcell_instance <<- jvalue; invisible(jvalue) }

LevelLayersFinder.jfields <- function(this) {
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    invisible(NULL)
}
LevelLayersFinder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LevelLayersFinder.jfields(this)
    invisible(this)
}
LevelLayersFinder.jnew_0 <- function() { this <- JR.newObject(LevelLayersFinder.jclass); LevelLayersFinder.jinit_0(this); this }

LevelLayersFinder.jm_getInstance_0 <- function() {
        return(LevelLayersFinder.jstatic_instance())
}

LevelLayersFinder.jvm_get_1 <- function(this, hashtable) {
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        list <- BasicArrayListD.jnew_0()
        enumeration <- JR.send(hashtable, "jm_keys_0")
        layerHashtableCanBeNull <- NULL
        integerCanBeNull <- NULL
        cachedIntegerCanBeNull <- NULL
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            layerHashtableCanBeNull <- JR.send(hashtable, "jm_get_1", JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration))
            integerCanBeNull <- JR.send(layerHashtableCanBeNull, "jm_get_1", Layer.jstatic_ID())
            cachedIntegerCanBeNull <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.send(integerCanBeNull, "jm_intValue_0"))
            if (!JR.send(list, "jm_contains_1", cachedIntegerCanBeNull)) {
                JR.send(list, "jm_add_1", cachedIntegerCanBeNull)
            }
        }
        return(list)
}
JR.defineMethod(LevelLayersFinder.jclass, "jm_get_1", LevelLayersFinder.jvm_get_1)



