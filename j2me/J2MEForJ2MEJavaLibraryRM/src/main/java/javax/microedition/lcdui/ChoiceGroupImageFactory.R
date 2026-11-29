# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package javax.microedition.lcdui

ChoiceGroupImageFactory.jclass <- JR.newClass("ChoiceGroupImageFactory", function() JObject.jclass, function() list(),
    list(multiOff = NULL, multiOn = NULL, radioOff = NULL, radioOn = NULL, midpUtil = NULL, imgMultiOffO = NULL, imgMultiOnO = NULL, imgRadioOffO = NULL, imgRadioOnO = NULL, imgMultiOff = NULL, imgMultiOn = NULL, imgRadioOff = NULL, imgRadioOn = NULL, imageArray = NULL), FALSE)
ChoiceGroupImageFactory.jcell_instance <- NULL
ChoiceGroupImageFactory.jclinitDone <- FALSE
ChoiceGroupImageFactory.jclinit <- function() {
    if (!ChoiceGroupImageFactory.jclinitDone) {
        ChoiceGroupImageFactory.jclinitDone <<- TRUE
        ChoiceGroupImageFactory.jcell_instance <<- ChoiceGroupImageFactory.jnew_0()
    }
    invisible(NULL)
}
ChoiceGroupImageFactory.jstatic_instance <- function() { ChoiceGroupImageFactory.jclinit(); ChoiceGroupImageFactory.jcell_instance }
ChoiceGroupImageFactory.jsetstatic_instance <- function(jvalue) { ChoiceGroupImageFactory.jclinit(); ChoiceGroupImageFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ChoiceGroupImageFactory.jfields <- function(this) {
    this$multiOff <- JR.arrayOf(numeric(0), JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-12)), JR.i8(JR.i32(-117)), 0, 0, 0, 6, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-57)), 75, JR.i8(JR.i32(-33)), JR.i8(JR.i32(-8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 96, 96, 96, 12, 101, JR.i8(JR.i32(-8)), JR.i8(JR.i32(-51)), JR.i8(JR.i32(-32)), JR.i8(JR.i32(-64)), 32, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-60)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-128)), 11, 51, JR.i8(JR.i32(-122)), 50, JR.i8(JR.i32(-4)), 6, 0, 63, 116, 3, 1, 53, JR.i8(JR.i32(-108)), 39, JR.i8(JR.i32(-26)), 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)))
    this$multiOn <- JR.arrayOf(numeric(0), JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, JR.i8(JR.i32(-12)), JR.i8(JR.i32(-117)), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-103)), 14, JR.i8(JR.i32(-47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 96, 124, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-16)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-77)), 3, JR.i8(JR.i32(-45)), 65, JR.i8(JR.i32(-111)), 15, 76, 12, 108, 12, 76, 12, JR.i8(JR.i32(-4)), 12, 76, 12, 18, 12, 76, JR.i8(JR.i32(-68)), 127, 24, JR.i8(JR.i32(-104)), 126, 45, 96, 96, JR.i8(JR.i32(-7)), JR.i8(JR.i32(-11)), JR.i8(JR.i32(-109)), JR.i8(JR.i32(-127)), JR.i8(JR.i32(-23)), JR.i8(JR.i32(-65)), 3, 3, JR.i8(JR.i32(-29)), 127, JR.i8(JR.i32(-122)), JR.i8(JR.i32(-113)), 0, 5, 37, 12, JR.i8(JR.i32(-34)), 1, JR.i8(JR.i32(-99)), JR.i8(JR.i32(-83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)))
    this$radioOff <- JR.arrayOf(numeric(0), JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-97)), JR.i8(JR.i32(-75)), 0, 0, 0, 9, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, JR.i8(JR.i32(-44)), 13, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 99, 96, 90, JR.i8(JR.i32(-59)), JR.i8(JR.i32(-64)), 32, JR.i8(JR.i32(-63)), 48, JR.i8(JR.i32(-127)), 65, JR.i8(JR.i32(-127)), 65, JR.i8(JR.i32(-127)), 41, JR.i8(JR.i32(-127)), JR.i8(JR.i32(-31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, JR.i8(JR.i32(-6)), JR.i8(JR.i32(-63)), 80, JR.i8(JR.i32(-64)), JR.i8(JR.i32(-64)), JR.i8(JR.i32(-76)), JR.i8(JR.i32(-118)), 1, 0, 113, 24, 5, 61, 73, JR.i8(JR.i32(-68)), JR.i8(JR.i32(-100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)))
    this$radioOn <- JR.arrayOf(numeric(0), JR.i8(JR.i32(-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-62)), JR.i8(JR.i32(-97)), JR.i8(JR.i32(-75)), 0, 0, 0, 12, 80, 76, 84, 69, JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-1)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), JR.i8(JR.i32(-69)), 106, 106, 106, 2, 2, 2, 106, JR.i8(JR.i32(-103)), 14, JR.i8(JR.i32(-47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, JR.i8(JR.i32(-38)), 5, JR.i8(JR.i32(-63)), 65, 13, 0, 32, 12, 4, JR.i8(JR.i32(-63)), JR.i8(JR.i32(-19)), JR.i8(JR.i32(-11)), JR.i8(JR.i32(-117)), 1, 18, 68, JR.i8(JR.i32(-100)), 10, 52, 19, 94, 72, 64, 17, 101, JR.i8(JR.i32(-122)), 44, JR.i8(JR.i32(-44)), JR.i8(JR.i32(-29)), 98, JR.i8(JR.i32(-52)), 89, 77, JR.i8(JR.i32(-102)), 40, 2, 85, JR.i8(JR.i32(-95)), JR.i8(JR.i32(-73)), JR.i8(JR.i32(-63)), JR.i8(JR.i32(-104)), JR.i8(JR.i32(-63)), 37, JR.i8(JR.i32(-117)), 15, JR.i8(JR.i32(-40)), 119, 10, 41, 78, 26, JR.i8(JR.i32(-79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, JR.i8(JR.i32(-82)), 66, 96, JR.i8(JR.i32(-126)))
    this$midpUtil <- MIDPUtil.jm_getInstance_0()
    this$imgMultiOffO <- JR.send(this$midpUtil, "jm_createImageFromByteArray_3", this$multiOff, 0, JR.alength(this$multiOff))
    this$imgMultiOnO <- JR.send(this$midpUtil, "jm_createImageFromByteArray_3", this$multiOn, 0, JR.alength(this$multiOn))
    this$imgRadioOffO <- JR.send(this$midpUtil, "jm_createImageFromByteArray_3", this$radioOff, 0, JR.alength(this$radioOff))
    this$imgRadioOnO <- JR.send(this$midpUtil, "jm_createImageFromByteArray_3", this$radioOn, 0, JR.alength(this$radioOn))
    this$imgMultiOff <- this$imgMultiOffO
    this$imgMultiOn <- this$imgMultiOnO
    this$imgRadioOff <- this$imgRadioOffO
    this$imgRadioOn <- this$imgRadioOnO
    this$imageArray <- JR.arrayOf(list(), this$imgMultiOff, this$imgMultiOn, this$imgRadioOff, this$imgRadioOn)
    invisible(NULL)
}
ChoiceGroupImageFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ChoiceGroupImageFactory.jfields(this)
    invisible(this)
}
ChoiceGroupImageFactory.jnew_0 <- function() { this <- JR.newObject(ChoiceGroupImageFactory.jclass); ChoiceGroupImageFactory.jinit_0(this); this }

ChoiceGroupImageFactory.jm_getInstance_0 <- function() {
        return(ChoiceGroupImageFactory.jstatic_instance())
}

ChoiceGroupImageFactory.jvm_getImageArray_0 <- function(this) {
        return(this$imageArray)
}
JR.defineMethod(ChoiceGroupImageFactory.jclass, "jm_getImageArray_0", ChoiceGroupImageFactory.jvm_getImageArray_0)

ChoiceGroupImageFactory.jvm_init_1 <- function(this, imageArray) {
        this$imgMultiOff <- JR.aget(imageArray, 0)
        JR.aset(this$imageArray, 0, this$imgMultiOff)
        this$imgMultiOn <- JR.aget(imageArray, 1)
        JR.aset(this$imageArray, 1, this$imgMultiOn)
        this$imgRadioOff <- JR.aget(imageArray, 2)
        JR.aset(this$imageArray, 2, this$imgRadioOff)
        this$imgRadioOn <- JR.aget(imageArray, 3)
        JR.aset(this$imageArray, 3, this$imgRadioOn)
}
JR.defineMethod(ChoiceGroupImageFactory.jclass, "jm_init_1", ChoiceGroupImageFactory.jvm_init_1)



