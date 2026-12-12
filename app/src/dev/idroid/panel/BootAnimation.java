// SPDX-License-Identifier: GPL-3.0-or-later

package dev.idroid.panel;

import android.graphics.Canvas;
import android.graphics.Paint;

final class BootAnimation {
    static final float INTRO = 0.6f;
    static final float WIDTH = 160, TOP = -80, BOTTOM = 80;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    void draw(Canvas canvas, float cx, float cy, float unit, float elapsed) {
        canvas.save();
        canvas.translate(cx, cy);
        canvas.scale(unit, unit);
        paint.setColor(0xFF17384F);
        canvas.drawRoundRect(-80, TOP, 80, BOTTOM, 24, 24, paint);
        paint.setColor(0xFF73E0EE);
        paint.setAlpha(Math.round(255 * Math.max(0, Math.min(1, elapsed / INTRO))));
        paint.setStrokeWidth(18);
        paint.setStrokeCap(Paint.Cap.ROUND);
        canvas.drawLine(-32, -32, 32, 32, paint);
        canvas.drawLine(-32, 32, 32, -32, paint);
        canvas.restore();
    }
}
