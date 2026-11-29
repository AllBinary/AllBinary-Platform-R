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
# package org.allbinary.game.combat.damage

PtsDamageFloaters.jclass <- JR.newClass("PtsDamageFloaters", function() DamageFloaters.jclass, function() list(),
    list(basicSetColorUtil = NULL, layerInterface = NULL, lastDamage = NULL, lastDamageString = NULL, lastDamageStringSizeArray = NULL, circularIndexUtil = NULL, primitiveLongUtil = NULL, myRandomFactory = NULL), FALSE)
PtsDamageFloaters.jcell_basicColorArrayIndexer <- NULL
PtsDamageFloaters.jclinitDone <- FALSE
PtsDamageFloaters.jclinit <- function() {
    if (!PtsDamageFloaters.jclinitDone) {
        PtsDamageFloaters.jclinitDone <<- TRUE
        PtsDamageFloaters.jcell_basicColorArrayIndexer <<- BasicColorArrayIndexer.jnew_1(JR.arrayOf(list(), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), JR.get(BasicColorFactory.jm_getInstance_0(), "YELLOW"), JR.get(BasicColorFactory.jm_getInstance_0(), "BLUE")))
    }
    invisible(NULL)
}
PtsDamageFloaters.jstatic_basicColorArrayIndexer <- function() { PtsDamageFloaters.jclinit(); PtsDamageFloaters.jcell_basicColorArrayIndexer }
PtsDamageFloaters.jsetstatic_basicColorArrayIndexer <- function(jvalue) { PtsDamageFloaters.jclinit(); PtsDamageFloaters.jcell_basicColorArrayIndexer <<- jvalue; invisible(jvalue) }

PtsDamageFloaters.jfields <- function(this) {
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    invisible(NULL)
    this$lastDamage <- JR.newArray(0, 5)
    this$lastDamageString <- JR.newArray(0, 5, 0)
    this$lastDamageStringSizeArray <- JR.newArray(0, 5)
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(5)
    invisible(NULL)
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    invisible(NULL)
}

PtsDamageFloaters.jinit_1 <- function(this, layerInterface) {
    DamageFloaters.jinit_0(this)
    PtsDamageFloaters.jfields(this)
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(100000)
        this$layerInterface <- layerInterface
        CHAR_ARRAY <- JR.send(CharArrayFactory.jm_getInstance_0(), "jm_getZeroCharArray_0")
        {
            index <- JR.i32(JR.alength(this$lastDamageString) - 1)
            while (index >= 0) {
            JR.aset(this$lastDamageString, index, CHAR_ARRAY)
                index <- JR.i32(index - 1)
            }
        }
    invisible(this)
}
PtsDamageFloaters.jnew_1 <- function(jp1) { this <- JR.newObject(PtsDamageFloaters.jclass); PtsDamageFloaters.jinit_1(this, jp1); this }

PtsDamageFloaters.jvm_add_1 <- function(this, damage) {
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.aset(this$lastDamage, index, damage)
        JR.aset(this$lastDamageString, index, JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.aget(this$lastDamage, index)))
        JR.aset(this$lastDamageStringSizeArray, index, JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0"))
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(PtsDamageFloaters.jclass, "jm_add_1", PtsDamageFloaters.jvm_add_1)

PtsDamageFloaters.jvm_paint_1 <- function(this, graphics) {
        viewPosition <- JR.send(this$layerInterface, "jm_getViewPosition_0")
        x <- JR.send(viewPosition, "jm_getX_0")
        y <- JR.send(viewPosition, "jm_getY_0")
        {
            index <- JR.i32(JR.alength(this$lastDamage) - 1)
            while (index >= 0) {
            if (JR.aget(this$lastDamage, index) != 0) {
                delta <- JR.imul(10, (JR.i32(index + 2)))
                JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(PtsDamageFloaters.jstatic_basicColorArrayIndexer(), "jm_get_0"))
                JR.send(graphics, "jm_drawChars_6", JR.aget(this$lastDamageString, index), 0, JR.aget(this$lastDamageStringSizeArray, index), JR.i32(x - JR.send(this$myRandomFactory, "jm_getNextInt_1", delta)), JR.i32(y - delta), 0)
                JR.send(PtsDamageFloaters.jstatic_basicColorArrayIndexer(), "jm_next_0")
            }
            JR.aset(this$lastDamage, index, 0)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PtsDamageFloaters.jclass, "jm_paint_1", PtsDamageFloaters.jvm_paint_1)



