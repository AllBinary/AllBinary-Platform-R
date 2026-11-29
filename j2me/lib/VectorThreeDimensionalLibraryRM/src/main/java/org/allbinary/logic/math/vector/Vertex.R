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
# package org.allbinary.logic.math.vector

Vertex.jclass <- JR.newClass("Vertex", function() JObject.jclass, function() list(),
    list(x = NULL, y = NULL, z = NULL), FALSE)
Vertex.jclinitDone <- FALSE
Vertex.jclinit <- function() {
    if (!Vertex.jclinitDone) {
        Vertex.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Vertex.jfields <- function(this) {
    this$x <- BasicDecimal.jnew_1(0)
    this$y <- BasicDecimal.jnew_1(0)
    this$z <- BasicDecimal.jnew_1(0)
    invisible(NULL)
}

Vertex.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Vertex.jfields(this)
    invisible(this)
}
Vertex.jnew_0 <- function() { this <- JR.newObject(Vertex.jclass); Vertex.jinit_0(this); this }

Vertex.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$x))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$y))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$z))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Vertex.jclass, "jm_toString_0", Vertex.jvm_toString_0)



