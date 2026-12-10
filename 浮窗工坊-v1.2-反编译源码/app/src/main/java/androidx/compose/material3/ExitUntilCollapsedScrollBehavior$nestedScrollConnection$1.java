package androidx.compose.material3;

import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.DecayAnimationSpec;
import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.input.nestedscroll.NestedScrollConnection;
import androidx.compose.p000ui.unit.Velocity;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* compiled from: AppBar.kt */
@Metadata(m216d1 = {"\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u001f\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0016¢\u0006\u0004\b\u0007\u0010\bJ'\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0016¢\u0006\u0004\b\u000b\u0010\fJ \u0010\r\u001a\u00020\u000e2\u0006\u0010\n\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u000eH\u0096@¢\u0006\u0004\b\u000f\u0010\u0010¨\u0006\u0011"}, m217d2 = {"androidx/compose/material3/ExitUntilCollapsedScrollBehavior$nestedScrollConnection$1", "Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;", "onPreScroll", "Landroidx/compose/ui/geometry/Offset;", "available", "source", "Landroidx/compose/ui/input/nestedscroll/NestedScrollSource;", "onPreScroll-OzD1aCk", "(JI)J", "onPostScroll", "consumed", "onPostScroll-DzOQY0M", "(JJI)J", "onPostFling", "Landroidx/compose/ui/unit/Velocity;", "onPostFling-RZ2iAVY", "(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "material3"}, m218k = 1, m219mv = {2, 0, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class ExitUntilCollapsedScrollBehavior$nestedScrollConnection$1 implements NestedScrollConnection {
    final /* synthetic */ ExitUntilCollapsedScrollBehavior this$0;

    ExitUntilCollapsedScrollBehavior$nestedScrollConnection$1(ExitUntilCollapsedScrollBehavior exitUntilCollapsedScrollBehavior) {
        this.this$0 = exitUntilCollapsedScrollBehavior;
    }

    @Override // androidx.compose.p000ui.input.nestedscroll.NestedScrollConnection
    /* renamed from: onPreScroll-OzD1aCk */
    public long mo1176onPreScrollOzD1aCk(long available, int source) {
        if (this.this$0.getCanScroll().invoke().booleanValue()) {
            int i = (int) (4294967295L & available);
            if (Float.intBitsToFloat(i) <= 0.0f) {
                float heightOffset = this.this$0.getState().getHeightOffset();
                this.this$0.getState().setHeightOffset(this.this$0.getState().getHeightOffset() + Float.intBitsToFloat(i));
                if (heightOffset != this.this$0.getState().getHeightOffset()) {
                    return Offset.m4545copydBAh8RU$default(available, 0.0f, 0.0f, 2, null);
                }
                return Offset.INSTANCE.m4567getZeroF1C5BW0();
            }
        }
        return Offset.INSTANCE.m4567getZeroF1C5BW0();
    }

    @Override // androidx.compose.p000ui.input.nestedscroll.NestedScrollConnection
    /* renamed from: onPostScroll-DzOQY0M */
    public long mo870onPostScrollDzOQY0M(long consumed, long available, int source) {
        if (!this.this$0.getCanScroll().invoke().booleanValue()) {
            return Offset.INSTANCE.m4567getZeroF1C5BW0();
        }
        TopAppBarState state = this.this$0.getState();
        int i = (int) (consumed & 4294967295L);
        state.setContentOffset(state.getContentOffset() + Float.intBitsToFloat(i));
        int i2 = (int) (available & 4294967295L);
        if (Float.intBitsToFloat(i2) < 0.0f || Float.intBitsToFloat(i) < 0.0f) {
            float heightOffset = this.this$0.getState().getHeightOffset();
            this.this$0.getState().setHeightOffset(this.this$0.getState().getHeightOffset() + Float.intBitsToFloat(i));
            float heightOffset2 = this.this$0.getState().getHeightOffset() - heightOffset;
            return Offset.m4543constructorimpl((Float.floatToRawIntBits(0.0f) << 32) | (Float.floatToRawIntBits(heightOffset2) & 4294967295L));
        }
        if (Float.intBitsToFloat(i2) > 0.0f) {
            float heightOffset3 = this.this$0.getState().getHeightOffset();
            this.this$0.getState().setHeightOffset(this.this$0.getState().getHeightOffset() + Float.intBitsToFloat(i2));
            float heightOffset4 = this.this$0.getState().getHeightOffset() - heightOffset3;
            return Offset.m4543constructorimpl((Float.floatToRawIntBits(0.0f) << 32) | (Float.floatToRawIntBits(heightOffset4) & 4294967295L));
        }
        return Offset.INSTANCE.m4567getZeroF1C5BW0();
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x005b, code lost:
    
        if (r0 != r1) goto L21;
     */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0084  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x003e  */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0026  */
    @Override // androidx.compose.p000ui.input.nestedscroll.NestedScrollConnection
    /* renamed from: onPostFling-RZ2iAVY */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object mo869onPostFlingRZ2iAVY(long j, long j2, Continuation<? super Velocity> continuation) {
        C0464x78ae0263 c0464x78ae0263;
        Object obj;
        Object coroutine_suspended;
        int i;
        long j3;
        if (continuation instanceof C0464x78ae0263) {
            c0464x78ae0263 = (C0464x78ae0263) continuation;
            if ((c0464x78ae0263.label & Integer.MIN_VALUE) != 0) {
                c0464x78ae0263.label -= Integer.MIN_VALUE;
                C0464x78ae0263 c0464x78ae02632 = c0464x78ae0263;
                obj = c0464x78ae02632.result;
                coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                i = c0464x78ae02632.label;
                if (i != 0) {
                    ResultKt.throwOnFailure(obj);
                    if (Velocity.m7616getYimpl(j2) > 0.0f) {
                        this.this$0.getState().setContentOffset(0.0f);
                    }
                    c0464x78ae02632.J$0 = j2;
                    c0464x78ae02632.label = 1;
                    obj = super.mo869onPostFlingRZ2iAVY(j, j2, c0464x78ae02632);
                } else {
                    if (i != 1) {
                        if (i != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        j3 = c0464x78ae02632.J$0;
                        ResultKt.throwOnFailure(obj);
                        return Velocity.m7606boximpl(Velocity.m7619plusAH228Gc(j3, ((Velocity) obj).getPackedValue()));
                    }
                    j2 = c0464x78ae02632.J$0;
                    ResultKt.throwOnFailure(obj);
                }
                long packedValue = ((Velocity) obj).getPackedValue();
                TopAppBarState state = this.this$0.getState();
                float m7616getYimpl = Velocity.m7616getYimpl(j2);
                DecayAnimationSpec<Float> flingAnimationSpec = this.this$0.getFlingAnimationSpec();
                AnimationSpec<Float> snapAnimationSpec = this.this$0.getSnapAnimationSpec();
                c0464x78ae02632.J$0 = packedValue;
                c0464x78ae02632.label = 2;
                obj = AppBarKt.settleAppBar(state, m7616getYimpl, flingAnimationSpec, snapAnimationSpec, c0464x78ae02632);
                if (obj != coroutine_suspended) {
                    j3 = packedValue;
                    return Velocity.m7606boximpl(Velocity.m7619plusAH228Gc(j3, ((Velocity) obj).getPackedValue()));
                }
                return coroutine_suspended;
            }
        }
        c0464x78ae0263 = new C0464x78ae0263(this, continuation);
        C0464x78ae0263 c0464x78ae026322 = c0464x78ae0263;
        obj = c0464x78ae026322.result;
        coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        i = c0464x78ae026322.label;
        if (i != 0) {
        }
        long packedValue2 = ((Velocity) obj).getPackedValue();
        TopAppBarState state2 = this.this$0.getState();
        float m7616getYimpl2 = Velocity.m7616getYimpl(j2);
        DecayAnimationSpec<Float> flingAnimationSpec2 = this.this$0.getFlingAnimationSpec();
        AnimationSpec<Float> snapAnimationSpec2 = this.this$0.getSnapAnimationSpec();
        c0464x78ae026322.J$0 = packedValue2;
        c0464x78ae026322.label = 2;
        obj = AppBarKt.settleAppBar(state2, m7616getYimpl2, flingAnimationSpec2, snapAnimationSpec2, c0464x78ae026322);
        if (obj != coroutine_suspended) {
        }
        return coroutine_suspended;
    }
}
