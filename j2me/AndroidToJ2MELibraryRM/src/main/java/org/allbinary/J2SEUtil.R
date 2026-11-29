# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary

#AndroidToJ2ME
J2SEUtil.jclass <- JR.newClass("J2SEUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
J2SEUtil.jcell_instance <- NULL
J2SEUtil.jclinitDone <- FALSE
J2SEUtil.jclinit <- function() {
    if (!J2SEUtil.jclinitDone) {
        J2SEUtil.jclinitDone <<- TRUE
        J2SEUtil.jcell_instance <<- J2SEUtil.jnew_0()
    }
    invisible(NULL)
}
J2SEUtil.jstatic_instance <- function() { J2SEUtil.jclinit(); J2SEUtil.jcell_instance }
J2SEUtil.jsetstatic_instance <- function(jvalue) { J2SEUtil.jclinit(); J2SEUtil.jcell_instance <<- jvalue; invisible(jvalue) }

J2SEUtil.jfields <- function(this) {
    invisible(NULL)
}
J2SEUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    J2SEUtil.jfields(this)
    invisible(this)
}
J2SEUtil.jnew_0 <- function() { this <- JR.newObject(J2SEUtil.jclass); J2SEUtil.jinit_0(this); this }

J2SEUtil.jm_getInstance_0 <- function() {
        return(J2SEUtil.jstatic_instance())
}

J2SEUtil.jvm_getHashMapAsArray_1 <- function(this, hashMap) {
        objectArray <- JR.send(JR.send(hashMap, "jm_keySet_0"), "jm_toArray_0")
        return(objectArray)
}
JR.defineMethod(J2SEUtil.jclass, "jm_getHashMapAsArray_1", J2SEUtil.jvm_getHashMapAsArray_1)

J2SEUtil.jvm_getMapAsArray_1 <- function(this, map) {
        objectArray <- JR.send(JR.send(map, "jm_keySet_0"), "jm_toArray_0")
        return(objectArray)
}
JR.defineMethod(J2SEUtil.jclass, "jm_getMapAsArray_1", J2SEUtil.jvm_getMapAsArray_1)

J2SEUtil.jvm_getSetAsArray_1 <- function(this, set) {
        objectArray <- JR.send(set, "jm_toArray_0")
        return(objectArray)
}
JR.defineMethod(J2SEUtil.jclass, "jm_getSetAsArray_1", J2SEUtil.jvm_getSetAsArray_1)



