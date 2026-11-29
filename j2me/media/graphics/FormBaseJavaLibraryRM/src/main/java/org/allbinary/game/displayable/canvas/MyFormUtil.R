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
# package org.allbinary.game.displayable.canvas

MyFormUtil.jclass <- JR.newClass("MyFormUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, popupMenuRectangle = NULL), FALSE)
MyFormUtil.jcell_instance <- NULL
MyFormUtil.jclinitDone <- FALSE
MyFormUtil.jclinit <- function() {
    if (!MyFormUtil.jclinitDone) {
        MyFormUtil.jclinitDone <<- TRUE
        MyFormUtil.jcell_instance <<- MyFormUtil.jnew_0()
    }
    invisible(NULL)
}
MyFormUtil.jstatic_instance <- function() { MyFormUtil.jclinit(); MyFormUtil.jcell_instance }
MyFormUtil.jsetstatic_instance <- function(jvalue) { MyFormUtil.jclinit(); MyFormUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MyFormUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$popupMenuRectangle <- RectangleFactory.jstatic_SINGLETON()
    invisible(NULL)
}
MyFormUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyFormUtil.jfields(this)
    invisible(this)
}
MyFormUtil.jnew_0 <- function() { this <- JR.newObject(MyFormUtil.jclass); MyFormUtil.jinit_0(this); this }

MyFormUtil.jm_getInstance_0 <- function() {
        return(MyFormUtil.jstatic_instance())
}

MyFormUtil.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        isOpenGL <- JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))
        TOTAL_CHAR_WIDTH <- (if (JR.send(SWTJOGLProcessor.jm_getInstance_0(), "jm_isJOGL_0") && isOpenGL) 2 else 3)
        width <- MyFontProcessor.jm_defaultStringWidth_2(font, TOTAL_CHAR_WIDTH)
        pointFactory <- PointFactory.jm_getInstance_0()
        if (JR.send(displayInfo, "jm_getLastHeight_0") < 320) {
            this$popupMenuRectangle <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", 0, 25), width, JR.i32((JR.imul(JR.send(font, "jm_getHeight_0"), 4)) + 2))
        } else {
            this$popupMenuRectangle <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", 0, JR.i32(JR.send(displayInfo, "jm_getLastHalfHeight_0") - 70)), width, (JR.imul(JR.send(font, "jm_getHeight_0"), 5)))
        }
}
JR.defineMethod(MyFormUtil.jclass, "jm_updateMeasurement_1", MyFormUtil.jvm_updateMeasurement_1)

MyFormUtil.jvm_getPopupMenuRectangle_0 <- function(this) {
        return(this$popupMenuRectangle)
}
JR.defineMethod(MyFormUtil.jclass, "jm_getPopupMenuRectangle_0", MyFormUtil.jvm_getPopupMenuRectangle_0)



