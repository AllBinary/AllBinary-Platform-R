# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

LayerUtil.jclass <- JR.newClass("LayerUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LayerUtil.jcell_HASHTABLE <- NULL
LayerUtil.jclinitDone <- FALSE
LayerUtil.jclinit <- function() {
    if (!LayerUtil.jclinitDone) {
        LayerUtil.jclinitDone <<- TRUE
        LayerUtil.jcell_HASHTABLE <<- "Hashtable: "
    }
    invisible(NULL)
}
LayerUtil.jstatic_HASHTABLE <- function() { LayerUtil.jclinit(); LayerUtil.jcell_HASHTABLE }
LayerUtil.jsetstatic_HASHTABLE <- function(jvalue) { LayerUtil.jclinit(); LayerUtil.jcell_HASHTABLE <<- jvalue; invisible(jvalue) }

LayerUtil.jfields <- function(this) {
    invisible(NULL)
}
LayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerUtil.jfields(this)
    invisible(this)
}
LayerUtil.jnew_0 <- function() { this <- JR.newObject(LayerUtil.jclass); LayerUtil.jinit_0(this); this }

LayerUtil.jm_toString_4 <- function(hashtable, x, y, z) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", LayerUtil.jstatic_HASHTABLE())
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", x)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", y)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", z)
        return(JR.toString(stringBuffer))
}



