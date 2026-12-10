package com.inject;

/* loaded from: assets/payload.dex */
final class ToolState {
    static volatile int type = 1;
    static volatile int op = 0;
    static volatile long[] results = new long[0];
    static volatile double[] vals = new double[0];
    static volatile String valueText = "";
    static volatile double lastValue = Double.NaN;

    private ToolState() {
    }
}
