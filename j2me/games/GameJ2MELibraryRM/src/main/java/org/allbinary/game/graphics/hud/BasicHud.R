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
# package org.allbinary.game.graphics.hud

BasicHud.jclass <- JR.newClass("BasicHud", function() JObject.jclass, function() list(UpdateMyFontInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, canvasStrings = NULL, basicSetColorUtil = NULL, displayInfo = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, location = 0, direction = 0, bufferZone = 0, bufferZoneY = 0, hudGraphicsPosition = NULL, x = 0, y = 0, basicColor = NULL, color = 0, updateMaxWidth = 0, updateMaxHeight = 0, offsetY = 0), FALSE)
BasicHud.jclinitDone <- FALSE
BasicHud.jclinit <- function() {
    if (!BasicHud.jclinitDone) {
        BasicHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicHud.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$hudGraphicsPosition <- HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION()
    invisible(NULL)
    invisible(NULL)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicHud.jinit_4 <- function(this, location, direction, bufferZone, basicColor) {
    JObject.jinit_0(this)
    BasicHud.jfields(this)
        JR.send(this, "jm_setLocation_1", location)
        JR.send(this, "jm_setDirection_1", direction)
        JR.send(this, "jm_setBufferZone_1", bufferZone)
        JR.send(this, "jm_onDisplayChangeEvent_1", JR.get(DisplayInfoSingleton.jm_getInstance_0(), "displayChangeEvent"))
        JR.send(this, "jm_setBasicColorP_1", basicColor)
        this$color <- JR.send(basicColor, "jm_intValue_0")
    invisible(this)
}
BasicHud.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasicHud.jclass); BasicHud.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasicHud.jvm_updateMeasurement_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            this$hudGraphicsPosition <- JR.send(this, "jm_getHudGraphicsPositionWH_4", JR.send(this$displayInfo, "jm_getLastWidth_0"), JR.send(this$displayInfo, "jm_getLastHeight_0"), this$updateMaxWidth, this$updateMaxHeight)
            this$x <- JR.send(JR.send(this$hudGraphicsPosition, "jm_getPoint_0"), "jm_getX_0")
            JR.send(this, "jm_setY_1", JR.send(JR.send(this$hudGraphicsPosition, "jm_getPoint_0"), "jm_getY_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"), e)
            } else JR.throw(jcaught1)
        }
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(BasicHud.jclass, "jm_updateMeasurement_1", BasicHud.jvm_updateMeasurement_1)

BasicHud.jvm_getLocation_0 <- function(this) {
        return(this$location)
}
JR.defineMethod(BasicHud.jclass, "jm_getLocation_0", BasicHud.jvm_getLocation_0)

BasicHud.jvm_getDirection_0 <- function(this) {
        return(this$direction)
}
JR.defineMethod(BasicHud.jclass, "jm_getDirection_0", BasicHud.jvm_getDirection_0)

BasicHud.jvm_getHudGraphicsPositionWH_4 <- function(this, width, height, maxWidth, maxHeight) {
        x <- 0
        y <- 0
        anchor <- 0
        basicHudFactory <- BasicHudFactory.jm_getInstance_0()
        if (JR.get(basicHudFactory, "BOTTOMLEFT") == JR.send(this, "jm_getLocation_0")) {
            x <- JR.i32(this$bufferZone + 2)
            y <- JR.i32(JR.i32(height - maxHeight) - this$bufferZone)
            anchor <- JR.band(Graphics.jstatic_BOTTOM(), Graphics.jstatic_LEFT())
        } else if (JR.get(basicHudFactory, "BOTTOMRIGHT") == JR.send(this, "jm_getLocation_0")) {
            x <- JR.i32(width - maxWidth)
            y <- JR.i32(JR.i32(height - maxHeight) - this$bufferZone)
            anchor <- JR.band(Graphics.jstatic_BOTTOM(), Graphics.jstatic_RIGHT())
        } else if (JR.get(basicHudFactory, "TOPLEFT") == JR.send(this, "jm_getLocation_0")) {
            x <- JR.i32(this$bufferZone + 2)
            y <- this$bufferZoneY
            anchor <- Anchor.jstatic_TOP_LEFT()
        } else if (JR.get(basicHudFactory, "TOPRIGHT") == JR.send(this, "jm_getLocation_0")) {
            x <- JR.i32(width - maxWidth)
            y <- this$bufferZoneY
            anchor <- JR.band(Graphics.jstatic_TOP(), Graphics.jstatic_RIGHT())
        } else if (JR.get(basicHudFactory, "TOPCENTER") == JR.send(this, "jm_getLocation_0")) {
            x <- (JR.idiv((JR.i32(width - maxWidth)), 2))
            y <- this$bufferZoneY
            anchor <- JR.band(Graphics.jstatic_TOP(), Graphics.jstatic_HCENTER())
        } else if (JR.get(basicHudFactory, "BOTTOMCENTER") == JR.send(this, "jm_getLocation_0")) {
            x <- (JR.idiv((JR.i32(width - maxWidth)), 2))
            y <- JR.i32(JR.i32(height - maxHeight) - this$bufferZone)
            anchor <- JR.band(Graphics.jstatic_BOTTOM(), Graphics.jstatic_HCENTER())
        } else if (JR.get(basicHudFactory, "ABSOLUTE") == JR.send(this, "jm_getLocation_0")) {
            x <- maxHeight
            y <- maxWidth
            anchor <- 0
        }
        return(HudGraphicsPosition.jnew_2(JR.send(this, "jm_getPoint_2", x, y), anchor))
}
JR.defineMethod(BasicHud.jclass, "jm_getHudGraphicsPositionWH_4", BasicHud.jvm_getHudGraphicsPositionWH_4)

BasicHud.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(BasicHud.jclass, "jm_onEvent_1", BasicHud.jvm_onEvent_1)

BasicHud.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(BasicHud.jclass, "jm_onDisplayChangeEvent_1", BasicHud.jvm_onDisplayChangeEvent_1)

BasicHud.jvm_getPoint_2 <- function(this, x, y) {
        return(JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", x, y))
}
JR.defineMethod(BasicHud.jclass, "jm_getPoint_2", BasicHud.jvm_getPoint_2)

BasicHud.jvm_getBufferZone_0 <- function(this) {
        return(this$bufferZone)
}
JR.defineMethod(BasicHud.jclass, "jm_getBufferZone_0", BasicHud.jvm_getBufferZone_0)

BasicHud.jvm_setBufferZone_1 <- function(this, bufferZone) {
        this$bufferZone <- bufferZone
        if (J2MEUtil.jm_isHTML_0()) {
            this$bufferZoneY <- this$bufferZone
        } else {
            this$bufferZoneY <- JR.i32(this$bufferZone + 5)
        }
}
JR.defineMethod(BasicHud.jclass, "jm_setBufferZone_1", BasicHud.jvm_setBufferZone_1)

BasicHud.jvm_setLocation_1 <- function(this, location) {
        this$location <- location
}
JR.defineMethod(BasicHud.jclass, "jm_setLocation_1", BasicHud.jvm_setLocation_1)

BasicHud.jvm_setDirection_1 <- function(this, direction) {
        this$direction <- direction
}
JR.defineMethod(BasicHud.jclass, "jm_setDirection_1", BasicHud.jvm_setDirection_1)

BasicHud.jvm_getHudGraphicsPosition_0 <- function(this) {
        return(this$hudGraphicsPosition)
}
JR.defineMethod(BasicHud.jclass, "jm_getHudGraphicsPosition_0", BasicHud.jvm_getHudGraphicsPosition_0)

BasicHud.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(BasicHud.jclass, "jm_getColor_0", BasicHud.jvm_getColor_0)

BasicHud.jvm_getX_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(BasicHud.jclass, "jm_getX_0", BasicHud.jvm_getX_0)

BasicHud.jvm_setX_1 <- function(this, x) {
        this$x <- x
}
JR.defineMethod(BasicHud.jclass, "jm_setX_1", BasicHud.jvm_setX_1)

BasicHud.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(BasicHud.jclass, "jm_setBasicColorP_1", BasicHud.jvm_setBasicColorP_1)

BasicHud.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(BasicHud.jclass, "jm_getBasicColorP_0", BasicHud.jvm_getBasicColorP_0)

BasicHud.jvm_setY_1 <- function(this, y) {
        this$y <- y
}
JR.defineMethod(BasicHud.jclass, "jm_setY_1", BasicHud.jvm_setY_1)

BasicHud.jvm_getY_0 <- function(this) {
        return(this$y)
}
JR.defineMethod(BasicHud.jclass, "jm_getY_0", BasicHud.jvm_getY_0)

BasicHud.jvm_paintSSO_4 <- function(this, graphics, string, string2, offset) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        JR.send(graphics, "jm_drawString_4", string, this$x, JR.send(this, "jm_getY_0"), JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
        JR.send(graphics, "jm_drawString_4", string2, JR.i32(this$x + offset), JR.send(this, "jm_getY_0"), JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintSSO_4", BasicHud.jvm_paintSSO_4)

BasicHud.jvm_paintSSOO_5 <- function(this, graphics, string, string2, offset, offset2) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_setColor_1", JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawString_4", string, JR.i32(this$x + offset), JR.send(this, "jm_getY_0"), JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
        JR.send(graphics, "jm_drawString_4", string2, JR.i32(this$x + offset2), JR.send(this, "jm_getY_0"), JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintSSOO_5", BasicHud.jvm_paintSSOO_5)

BasicHud.jvm_paintDXY_9 <- function(this, graphics, charArray, offset, len, charArray2, offset2, len2, xOffset, xOffset2) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        y <- JR.send(this, "jm_getY_0")
        JR.send(graphics, "jm_drawChars_6", charArray, offset, len, JR.i32(this$x + xOffset), y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
        JR.send(graphics, "jm_drawChars_6", charArray2, offset2, len2, JR.i32(this$x + xOffset2), y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintDXY_9", BasicHud.jvm_paintDXY_9)

BasicHud.jvm_paintDX_8 <- function(this, graphics, charArray, offset, len, charArray2, offset2, len2, xOffset) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        y <- JR.send(this, "jm_getY_0")
        JR.send(graphics, "jm_drawChars_6", charArray, offset, len, this$x, y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
        JR.send(graphics, "jm_drawChars_6", charArray2, offset2, len2, JR.i32(this$x + xOffset), y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintDX_8", BasicHud.jvm_paintDX_8)

BasicHud.jvm_paintOffsetAndLength_4 <- function(this, graphics, charArray, offset, len) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        y <- JR.send(this, "jm_getY_0")
        JR.send(graphics, "jm_drawChars_6", charArray, offset, len, this$x, y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintOffsetAndLength_4", BasicHud.jvm_paintOffsetAndLength_4)

BasicHud.jvm_paintString_2 <- function(this, graphics, string) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        y <- JR.i32(JR.send(this, "jm_getY_0") + this$offsetY)
        JR.send(graphics, "jm_drawString_4", string, this$x, y, JR.send(this$hudGraphicsPosition, "jm_getAnchor_0"))
}
JR.defineMethod(BasicHud.jclass, "jm_paintString_2", BasicHud.jvm_paintString_2)



