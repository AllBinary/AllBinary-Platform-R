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
# package org.allbinary.input.automation.module.game

GraphicsAnalysisUtil.jclass <- JR.newClass("GraphicsAnalysisUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GraphicsAnalysisUtil.jcell_MAX <- 0
GraphicsAnalysisUtil.jclinitDone <- FALSE
GraphicsAnalysisUtil.jclinit <- function() {
    if (!GraphicsAnalysisUtil.jclinitDone) {
        GraphicsAnalysisUtil.jclinitDone <<- TRUE
        GraphicsAnalysisUtil.jcell_MAX <<- 122
    }
    invisible(NULL)
}
GraphicsAnalysisUtil.jstatic_MAX <- function() { GraphicsAnalysisUtil.jclinit(); GraphicsAnalysisUtil.jcell_MAX }
GraphicsAnalysisUtil.jsetstatic_MAX <- function(jvalue) { GraphicsAnalysisUtil.jclinit(); GraphicsAnalysisUtil.jcell_MAX <<- jvalue; invisible(jvalue) }

GraphicsAnalysisUtil.jfields <- function(this) {
    invisible(NULL)
}

GraphicsAnalysisUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GraphicsAnalysisUtil.jfields(this)
    invisible(this)
}
GraphicsAnalysisUtil.jnew_0 <- function() { this <- JR.newObject(GraphicsAnalysisUtil.jclass); GraphicsAnalysisUtil.jinit_0(this); this }

GraphicsAnalysisUtil.jm_getNominator_4 <- function(bufferedImage, min_x, max_x, y) {
        {
            index <- JR.send(max_x, "jm_intValue_0")
            while (index > JR.send(min_x, "jm_intValue_0")) {
            colorInteger <- Integer.jm_valueOf_1(JR.send(bufferedImage, "jm_getRGB_2", index, JR.send(y, "jm_intValue_0")))
            automaticCacheInterface <- ColorCacheFactory.jm_getInstance_0()
            colorCacheable <- JR.send(automaticCacheInterface, "jm_get_1", colorInteger)
            color <- JR.send(colorCacheable, "jm_getColor_0")
            if (JR.send(color, "jm_getRed_0") < GraphicsAnalysisUtil.jstatic_MAX() && JR.send(color, "jm_getGreen_0") < GraphicsAnalysisUtil.jstatic_MAX() && JR.send(color, "jm_getBlue_0") < GraphicsAnalysisUtil.jstatic_MAX()) {
                invisible(NULL)
            } else {
                return((JR.i32(index - JR.send(min_x, "jm_intValue_0"))))
            }
                index <- JR.i32(index - (1))
            }
        }
        return(0)
}



