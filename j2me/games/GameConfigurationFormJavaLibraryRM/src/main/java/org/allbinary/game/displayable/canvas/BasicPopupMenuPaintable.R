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

BasicPopupMenuPaintable.jclass <- JR.newClass("BasicPopupMenuPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(basicSetColorUtil = NULL, drawStringUtil = NULL, label = NULL, foregroundBasicColor = NULL, myFontProcessor = NULL, rectangle = NULL, BORDER = 0, heightOffset = 0, offset = 0, animationInterface = NULL), FALSE)
BasicPopupMenuPaintable.jcell_NAME <- NULL
BasicPopupMenuPaintable.jclinitDone <- FALSE
BasicPopupMenuPaintable.jclinit <- function() {
    if (!BasicPopupMenuPaintable.jclinitDone) {
        BasicPopupMenuPaintable.jclinitDone <<- TRUE
        BasicPopupMenuPaintable.jcell_NAME <<- "MENU"
    }
    invisible(NULL)
}
BasicPopupMenuPaintable.jstatic_NAME <- function() { BasicPopupMenuPaintable.jclinit(); BasicPopupMenuPaintable.jcell_NAME }
BasicPopupMenuPaintable.jsetstatic_NAME <- function(jvalue) { BasicPopupMenuPaintable.jclinit(); BasicPopupMenuPaintable.jcell_NAME <<- jvalue; invisible(jvalue) }

BasicPopupMenuPaintable.jfields <- function(this) {
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$drawStringUtil <- DrawVerticalStringUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicPopupMenuPaintable.jinit_3 <- function(this, rectangle, backgroundBasicColor, foregroundBasicColor) {
    Paintable.jinit_0(this)
    BasicPopupMenuPaintable.jfields(this)
        this$foregroundBasicColor <- foregroundBasicColor
        this$label <- BasicPopupMenuPaintable.jstatic_NAME()
        this$rectangle <- rectangle
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        } else {
            this$animationInterface <- RectangleFilledAnimation.jnew_3(JR.send(this$rectangle, "jm_getWidth_0"), JR.send(this$rectangle, "jm_getHeight_0"), JR.get(BasicColorFactory.jm_getInstance_0(), "TRANSPARENT_GREY"))
        }
        JR.send(this, "jm_init_1", rectangle)
    invisible(this)
}
BasicPopupMenuPaintable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicPopupMenuPaintable.jclass); BasicPopupMenuPaintable.jinit_3(this, jp1, jp2, jp3); this }

BasicPopupMenuPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        features <- Features.jm_getInstance_0()
        isOpenGL <- JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))
        JR.send(this$drawStringUtil, "jm_updateMeasurement_2", graphics, this$label)
        BORDER <- 0
        if (J2MEUtil.jm_isHTML_0() || isOpenGL) {
            BORDER <- JR.idiv(MyFontProcessor.jm_defaultCharWidth_1(font), 2)
        } else if (AndroidUtil.jm_isAndroid_0() || J2MEUtil.jm_isJ2SE_0() || SWTUtil.jstatic_isSWT()) {
            BORDER <- MyFontProcessor.jm_defaultCharWidth_1(font)
        } else {
            BORDER <- JR.imul(MyFontProcessor.jm_defaultCharWidth_1(font), 2)
        }
        this$BORDER <- BORDER
        this$heightOffset <- JR.i32(JR.send(this$rectangle, "jm_getHeight_0") - (JR.imul(JR.send(font, "jm_getHeight_0"), JR.send(BasicPopupMenuPaintable.jstatic_NAME(), "jm_length_0"))))
        if (JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0")) {
            this$heightOffset <- JR.i32(this$heightOffset - (JR.i32(JR.send(font, "jm_getHeight_0") + 2)))
            if (AndroidUtil.jm_isAndroid_0()) {
                this$heightOffset <- JR.send(font, "jm_getHeight_0")
            } else {
                this$heightOffset <- JR.i32(this$heightOffset - (JR.i32(JR.send(font, "jm_getHeight_0") + 2)))
            }
        }
        this$offset <- JR.i32((JR.shr(this$heightOffset, 1)) + ((if (JR.send(SWTJOGLProcessor.jm_getInstance_0(), "jm_isJOGL_0")) 4 else 0)))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(BasicPopupMenuPaintable.jclass, "jm_updateMeasurement_1", BasicPopupMenuPaintable.jvm_updateMeasurement_1)

BasicPopupMenuPaintable.jvm_init_1 <- function(this, rectangle) {
        this$rectangle <- rectangle
        width <- JR.send(this$rectangle, "jm_getWidth_0")
        height <- JR.send(this$rectangle, "jm_getHeight_0")
        if (J2MEUtil.jm_isJ2ME_0() || J2MEUtil.jm_isHTML_0()) {
            invisible(NULL)
        } else {
            rectangleFilledAnimation <- this$animationInterface
            JR.send(rectangleFilledAnimation, "jm_setWidth_1", width)
            JR.send(rectangleFilledAnimation, "jm_setHeight_1", height)
        }
}
JR.defineMethod(BasicPopupMenuPaintable.jclass, "jm_init_1", BasicPopupMenuPaintable.jvm_init_1)

BasicPopupMenuPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        point <- JR.send(this$rectangle, "jm_getPoint_0")
        x <- JR.send(point, "jm_getX_0")
        y <- JR.send(point, "jm_getY_0")
        width <- JR.send(this$rectangle, "jm_getWidth_0")
        height <- JR.send(this$rectangle, "jm_getHeight_0")
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, x, y)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, this$foregroundBasicColor)
        JR.send(this$drawStringUtil, "jm_paintVerticle_5", graphics, this$label, JR.i32(x + this$BORDER), JR.i32(y + this$offset), 0)
        JR.send(graphics, "jm_drawRect_4", x, y, width, height)
}
JR.defineMethod(BasicPopupMenuPaintable.jclass, "jm_paint_1", BasicPopupMenuPaintable.jvm_paint_1)



