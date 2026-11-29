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

BasicColorSetUtil.jclass <- JR.newClass("BasicColorSetUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicColorSetUtil.jcell_instance <- NULL
BasicColorSetUtil.jclinitDone <- FALSE
BasicColorSetUtil.jclinit <- function() {
    if (!BasicColorSetUtil.jclinitDone) {
        BasicColorSetUtil.jclinitDone <<- TRUE
        BasicColorSetUtil.jcell_instance <<- BasicColorSetUtil.jnew_0()
    }
    invisible(NULL)
}
BasicColorSetUtil.jstatic_instance <- function() { BasicColorSetUtil.jclinit(); BasicColorSetUtil.jcell_instance }
BasicColorSetUtil.jsetstatic_instance <- function(jvalue) { BasicColorSetUtil.jclinit(); BasicColorSetUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicColorSetUtil.jfields <- function(this) {
    invisible(NULL)
}

BasicColorSetUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicColorSetUtil.jfields(this)
    invisible(this)
}
BasicColorSetUtil.jnew_0 <- function() { this <- JR.newObject(BasicColorSetUtil.jclass); BasicColorSetUtil.jinit_0(this); this }

BasicColorSetUtil.jm_getInstance_0 <- function() {
        return(BasicColorSetUtil.jstatic_instance())
}

BasicColorSetUtil.jvm_setBasicColorP_2 <- function(this, graphics, basicColor) {
        JR.send(graphics, "jm_setColor_1", JR.send(basicColor, "jm_intValue_0"))
}
JR.defineMethod(BasicColorSetUtil.jclass, "jm_setBasicColorP_2", BasicColorSetUtil.jvm_setBasicColorP_2)

BasicColorSetUtil.jvm_setBasicColorP3_3 <- function(this, graphics, basicColor, value) {
        JR.send(graphics, "jm_setColor_1", value)
}
JR.defineMethod(BasicColorSetUtil.jclass, "jm_setBasicColorP3_3", BasicColorSetUtil.jvm_setBasicColorP3_3)



