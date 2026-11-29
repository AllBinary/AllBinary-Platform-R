# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

AllBinaryCustomCustomItem.jclass <- JR.newClass("AllBinaryCustomCustomItem", function() ABCustomItem.jclass, function() list(UpdateMyFontInterface.jclass),
    list(updateMyFontProcessor = NULL, myFontProcessor = NULL), FALSE)
AllBinaryCustomCustomItem.jclinitDone <- FALSE
AllBinaryCustomCustomItem.jclinit <- function() {
    if (!AllBinaryCustomCustomItem.jclinitDone) {
        AllBinaryCustomCustomItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryCustomCustomItem.jfields <- function(this) {
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    invisible(NULL)
}

AllBinaryCustomCustomItem.jinit_3 <- function(this, label, backgroundBasicColor, foregroundBasicColor) {
        ABCustomItem.jinit_3(this, label, backgroundBasicColor, foregroundBasicColor)
        AllBinaryCustomCustomItem.jfields(this)
    invisible(this)
}
AllBinaryCustomCustomItem.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AllBinaryCustomCustomItem.jclass); AllBinaryCustomCustomItem.jinit_3(this, jp1, jp2, jp3); this }

AllBinaryCustomCustomItem.jvm_updateMeasurement_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryCustomCustomItem.jclass, "jm_updateMeasurement_1", AllBinaryCustomCustomItem.jvm_updateMeasurement_1)



