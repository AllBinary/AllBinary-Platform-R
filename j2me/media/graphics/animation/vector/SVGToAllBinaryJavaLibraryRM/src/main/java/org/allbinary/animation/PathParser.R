# Generated Code Do Not Modify
# package org.allbinary.animation

PathParser.jclass <- JR.newClass("PathParser", function() JObject.jclass, function() list(),
    list(), FALSE)
PathParser.jclinitDone <- FALSE
PathParser.jclinit <- function() {
    if (!PathParser.jclinitDone) {
        PathParser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathParser.jfields <- function(this) {
    invisible(NULL)
}
PathParser.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathParser.jfields(this)
    invisible(this)
}
PathParser.jnew_0 <- function() { this <- JR.newObject(PathParser.jclass); PathParser.jinit_0(this); this }

PathParser.jm_tokenize_1 <- function(d) {
        tokens <- BasicArrayListD.jnew_0()
        sb <- StringBuffer.jnew_0()
        {
            i <- 0
            while (i < JR.length(d)) {
            c <- JR.charAt(d, i)
            if (c == 32 || c == utf8ToInt(",") || c == 9 || c == 10 || c == 13) {
                if (JR.send(sb, "jm_length_0") > 0) {
                    JR.send(tokens, "jm_add_1", JR.toString(sb))
                    JR.send(sb, "jm_setLength_1", 0)
                }
            } else if (c == utf8ToInt("M") || c == utf8ToInt("m") || c == utf8ToInt("L") || c == utf8ToInt("l") || c == utf8ToInt("V") || c == utf8ToInt("v") || c == utf8ToInt("C") || c == utf8ToInt("c") || c == utf8ToInt("Z") || c == utf8ToInt("z")) {
                if (JR.send(sb, "jm_length_0") > 0) {
                    JR.send(tokens, "jm_add_1", JR.toString(sb))
                    JR.send(sb, "jm_setLength_1", 0)
                }
                JR.send(tokens, "jm_add_1", JR.charString(c))
            } else {
                JR.send(sb, "jm_append_1", c)
            }
                i <- JR.i32(i + 1)
            }
        }
        if (JR.send(sb, "jm_length_0") > 0) {
            JR.send(tokens, "jm_add_1", JR.toString(sb))
        }
        res <- JR.newArray(NULL, JR.send(tokens, "jm_size_0"))
        JR.send(tokens, "jm_toArrayType_1", res)
        return(res)
}

PathParser.jm_parsePath_4 <- function(d, outX, outY, maxPoints) {
        tokens <- PathParser.jm_tokenize_1(d)
        count <- JR.arrayOf(numeric(0), 0)
        fixedPoint <- FixedPoint.jm_getInstance_0()
        curX <- 0
        curY <- 0
        startX <- 0
        startY <- 0
        idx <- 0
        while (idx < JR.alength(tokens)) {
            tok <- JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })
            cmd <- JR.charAt(tok, 0)
            if (cmd == utf8ToInt("M") || cmd == utf8ToInt("m")) {
                x <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                y <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                if (cmd == utf8ToInt("m")) {
                    x <- JR.i32(x + (curX))
                    y <- JR.i32(y + (curY))
                }
                curX <- x
                curY <- y
                startX <- x
                startY <- y
                JR.aset(outX, JR.aget(count, 0), curX)
                JR.aset(outY, JR.aget(count, 0), curY)
                JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
            } else if (cmd == utf8ToInt("L") || cmd == utf8ToInt("l")) {
                x <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                y <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                if (cmd == utf8ToInt("l")) {
                    x <- JR.i32(x + (curX))
                    y <- JR.i32(y + (curY))
                }
                curX <- x
                curY <- y
                JR.aset(outX, JR.aget(count, 0), curX)
                JR.aset(outY, JR.aget(count, 0), curY)
                JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
            } else if (cmd == utf8ToInt("V") || cmd == utf8ToInt("v")) {
                y <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                if (cmd == utf8ToInt("v")) {
                    y <- JR.i32(y + (curY))
                }
                curY <- y
                JR.aset(outX, JR.aget(count, 0), curX)
                JR.aset(outY, JR.aget(count, 0), curY)
                JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
            } else if (cmd == utf8ToInt("C") || cmd == utf8ToInt("c")) {
                x1 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                y1 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                x2 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                y2 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                x3 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                y3 <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                if (cmd == utf8ToInt("c")) {
                    x1 <- JR.i32(x1 + (curX))
                    y1 <- JR.i32(y1 + (curY))
                    x2 <- JR.i32(x2 + (curX))
                    y2 <- JR.i32(y2 + (curY))
                    x3 <- JR.i32(x3 + (curX))
                    y3 <- JR.i32(y3 + (curY))
                }
                JR.send(PGUtil.jm_getInstance_0(), "jm_flattenCubicBezier_12", curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX <- x3
                curY <- y3
            } else if (cmd == utf8ToInt("Z") || cmd == utf8ToInt("z")) {
                curX <- startX
                curY <- startY
                JR.aset(outX, JR.aget(count, 0), curX)
                JR.aset(outY, JR.aget(count, 0), curY)
                JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
            }
            while (idx < JR.alength(tokens) && !PathParser.jm_isCommand_1(JR.aget(tokens, idx))) {
                if (cmd == utf8ToInt("M") || cmd == utf8ToInt("m") || cmd == utf8ToInt("L") || cmd == utf8ToInt("l")) {
                    x <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                    y <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                    if (cmd == utf8ToInt("m") || cmd == utf8ToInt("l")) {
                        x <- JR.i32(x + (curX))
                        y <- JR.i32(y + (curY))
                    }
                    curX <- x
                    curY <- y
                    JR.aset(outX, JR.aget(count, 0), curX)
                    JR.aset(outY, JR.aget(count, 0), curY)
                    JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
                } else if (cmd == utf8ToInt("V") || cmd == utf8ToInt("v")) {
                    y <- JR.send(fixedPoint, "jm_toFixed_1", Double.jm_parseDouble_1(JR.aget(tokens, { jvalue <- idx; idx <- JR.i32(jvalue + 1); jvalue })))
                    if (cmd == utf8ToInt("v")) {
                        y <- JR.i32(y + (curY))
                    }
                    curY <- y
                    JR.aset(outX, JR.aget(count, 0), curX)
                    JR.aset(outY, JR.aget(count, 0), curY)
                    JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
                }
            }
        }
        return(JR.aget(count, 0))
}

PathParser.jm_isCommand_1 <- function(tok) {
        c <- JR.charAt(tok, 0)
        return(JR.indexOf("MmLlVvCcZz", c) >= 0)
}



