package hype.extended.behavior;

import hype.HBehavior;
import hype.HDrawable;
import hype.HDrawable3D;
import hype.interfaces.HConstants;
import hype.interfaces.HValue;
import hype.HMath;
import processing.core.PApplet;

import java.util.ArrayList;

/**
 * A wave: a value that swings between two ends of a range.
 *
 *     oscR.run();
 *     d1.rotation( oscR.cur() ).draw(this.g);
 *
 * `run()` moves the wave on by one frame and needs no target. Read the
 * value with `cur()`; with a two- or three-value `range()`, read the others
 * with `cur2()` and `cur3()`.
 *
 * The old way still works: give it a `target()` and a `property()` and let
 * `H.drawStage()` run it. Two things only happen that way:
 *
 * - On a 3D target the third value of the range is set to the second on
 *   every frame, so a six-value `range()` cannot drive a box.
 * - `range(a, b)` fills the third value only when a 3D target was set
 *   before it. With `run()` and no target, use `cur()` and the third value
 *   does not matter.
 */
public class HOscillator extends HBehavior implements HValue {
	private HDrawable target;
	private float min1, min2, min3;
	private float rel1, rel2, rel3;
	private float max1, max2, max3;
	private float cur1, cur2, cur3;
	private float map1, map2, map3;
	private float origw, origh, origd;
	private float step, speed, freq;
	private float clipMin, clipMax;
	private float offset;
	private boolean clip;
	private int property, waveform, tick;
	private float startStep;
	private float lastRaw;

	private ArrayList<HOscillator> amplifiers, reducers;

	public HOscillator() {
		clip = false;
		speed = freq = 1;
		waveform = HConstants.SINE;
		property = HConstants.Y;

		amplifiers = new ArrayList<HOscillator>();
		reducers = new ArrayList<HOscillator>();
		offset = 0;

		tick = 0;
		startStep = 0;

		register();
	}

	public HOscillator addAmplifier(HOscillator wave) {
		amplifiers.add(wave);
		return this;
	}

	public HOscillator addReducer(HOscillator wave) {
		reducers.add(wave);
		return this;
	}

	/** Keeps the value between these two numbers, cutting the wave off flat beyond them. */
	public HOscillator clipping(float clipMin, float clipMax) {
		clip = true;
		this.clipMin = clipMin;
		this.clipMax = clipMax;
		return this;
	}

	/**
	 * Returns a new oscillator with the same settings, at the same point
	 * in its wave. The copy has no target.
	 */
	public HOscillator createCopy() {
		HOscillator copy = new HOscillator();
		copy.clip = clip;
		copy.clipMin = clipMin;
		copy.clipMax = clipMax;
		copy.offset = offset;
		copy.startStep = startStep;
		copy.tick = tick;
		for (HOscillator w : amplifiers) copy.amplifiers.add(w.createCopy());
		for (HOscillator w : reducers) copy.reducers.add(w.createCopy());
		copy.min1 = min1;
		copy.min2 = min2;
		copy.min3 = min3;
		copy.max1 = max1;
		copy.max2 = max2;
		copy.max3 = max3;
		copy.rel1 = rel1;
		copy.rel2 = rel2;
		copy.rel3 = rel3;
		copy.origw = origw;
		copy.origh = origh;
		copy.origd = origd;
		copy.step = step;
		copy.speed = speed;
		copy.freq = freq;
		copy.property = property;
		copy.waveform = waveform;
		return copy;
	}

	public HOscillator target(HDrawable d) {
		target = d;
		if(d != null) {
			origw = d.width();
			origh = d.height();
			origd = 0;
		}
		return this;
	}

	public HOscillator target(HDrawable3D d) {
		target = d;
		if(d != null) {
			origw = d.width();
			origh = d.height();
			origd = d.depth();
		}
		return this;
	}

	public HDrawable target() {
		return target;
	}

	public HOscillator currentStep(float stepDegrees) {
		step = stepDegrees;
		startStep = stepDegrees;
		return this;
	}

	public float currentStep() {
		return step;
	}

	public HOscillator synchStep(float stepDegrees, float tick) {
		currentStep(stepDegrees + tick * speed);
		return this;
	}

	/** True when `clipping()` was set. */
	public boolean clips() {
		return clip;
	}

	public float clippingMin() {
		return clipMin;
	}

	public float clippingMax() {
		return clipMax;
	}

	public float offset() {
		return offset;
	}

	public HOscillator offset(float offset) {
		this.offset = offset;
		return this;
	}

	public HOscillator speed(float f) {
		speed = f;
		return this;
	}

	public float speed() {
		return speed;
	}

	public HOscillator range(float minimum, float maximum) {
		return min(minimum).max(maximum);
	}

	public HOscillator range(
		float minA, float minB,
		float maxA, float maxB
	) {
		return min(minA,minB).max(maxA,maxB);
	}

	public HOscillator range(
		float minA, float minB, float minC,
		float maxA, float maxB, float maxC
	) {
		return min(minA,minB,minC).max(maxA,maxB,maxC);
	}

	public HOscillator min(float a) {
		if (target instanceof HDrawable3D) {
			return min(a,a,a);
		} else {
			return min(a,a,0);
		}
	}

	public HOscillator min(float a, float b) {
		return min(a,b,0);
	}

	public HOscillator min(float a, float b, float c) {
		min1 = a;
		min2 = b;
		min3 = c;
		return this;
	}

	public float min() {
		return min1;
	}

	public float min1() {
		return min1;
	}

	public float min2() {
		return min2;
	}

	public float min3() {
		return min3;
	}

	public HOscillator relativeVal(float a) {
		return relativeVal(a,a);
	}

	public HOscillator relativeVal(float a, float b) {
		return relativeVal(a,b,0);
	}

	public HOscillator relativeVal(float a, float b, float c) {
		rel1 = a;
		rel2 = b;
		rel3 = c;
		return this;
	}

	public float relativeVal() {
		return rel1;
	}

	public float relativeVal1() {
		return rel1;
	}

	public float relativeVal2() {
		return rel2;
	}

	public float relativeVal3() {
		return rel3;
	}

	public HOscillator max(float a) {
		if (target instanceof HDrawable3D) {
			return max(a,a,a);
		} else {
			return max(a,a,0);
		}
	}

	public HOscillator max(float a, float b) {
		return max(a,b,0);
	}

	public HOscillator max(float a, float b, float c) {
		max1 = a;
		max2 = b;
		max3 = c;
		return this;
	}

	public float max() {
		return max1;
	}

	public float max1() {
		return max1;
	}

	public float max2() {
		return max2;
	}

	public float max3() {
		return max3;
	}

	public HOscillator freq(float f) {
		freq = f;
		return this;
	}

	public float freq() {
		return freq;
	}

	public HOscillator property(int id) {
		property = id;
		return this;
	}

	public int property() {
		return property;
	}

	public HOscillator waveform(int waveformId) {
		waveform = waveformId;
		return this;
	}

	public int waveform() {
		return waveform;
	}

	// OLD NAME / still works, same as run() / returns the raw wave, between -1 and 1
	public float nextRaw() {
		run();
		return lastRaw;
	}

	/**
	 * Moves the wave on by one frame. Call this once a frame, then read the
	 * value with `cur()`.
	 */
	@Override
	public void run() {
		float deg = (step * freq) % 360;
		float rawVal;
		switch(waveform) {
		case HConstants.SINE:		rawVal = HMath.sineWave(deg); break;
		case HConstants.TRIANGLE:	rawVal = HMath.triangleWave(deg); break;
		case HConstants.SAW:		rawVal = HMath.sawWave(deg); break;
		case HConstants.SQUARE:		rawVal = HMath.squareWave(deg); break;
		case HConstants.EASE:       rawVal = HMath.easeWave(deg); break;

			default: rawVal = 0; break;
		}

		map1 = HMath.map(rawVal, -1,1, min1, max1);
		map2 = HMath.map(rawVal, -1,1, min2, max2);
		map3 = HMath.map(rawVal, -1,1, min3, max3);

		//deal with amplifier waves
		if (amplifiers.size() > 0) {
			for (int i = amplifiers.size()-1; i >= 0; i--) {
				HOscillator amplifier = amplifiers.get(i);
				amplifier.synchStep(startStep, tick);
				amplifier.run();

				map1 += amplifier.map1();
				map2 += amplifier.map2();
				map3 += amplifier.map3();
			}
		}

		//deal with reducer waves
		if (reducers.size() > 0) {
			for (int i = reducers.size()-1; i >= 0; i--) {
				HOscillator reducer = reducers.get(i);
				reducer.synchStep(startStep, tick);
				reducer.run();

				map1 -= reducer.map1();
				map2 -= reducer.map2();
				map3 -= reducer.map3();
			}
		}

		//handle clipping
		if (clip) {
			if (map1 > clipMax) {
				map1 = clipMax;
			}
			if (map2 > clipMax) {
				map2 = clipMax;
			}
			if (map3 > clipMax) {
				map3 = clipMax;
			}

			if (map1 < clipMin) {
				map1 = clipMin;
			}
			if (map2 < clipMin) {
				map2 = clipMin;
			}
			if (map3 < clipMin) {
				map3 = clipMin;
			}
		}

		map1 += offset;
		map2 += offset;
		map3 += offset;

		cur1 = map1 + rel1;
		cur2 = map2 + rel2;
		cur3 = map3 + rel3;

		step += speed;
		tick++;

		lastRaw = rawVal;
	}

	/** The value for the current frame: the wave mapped onto `range()`, plus `relativeVal()`. */
	@Override
	public float cur()  { return cur1; }
	@Override
	public float cur1() { return cur1; }
	@Override
	public float cur2() { return cur2; }
	@Override
	public float cur3() { return cur3; }

	public float map1() { return map1;}
	public float map2() { return map2;}
	public float map3() { return map3;}

	// OLD NAMES / still work, same as cur(), cur1(), cur2(), cur3()
	public float curr()  { return cur();  }
	public float curr1() { return cur1(); }
	public float curr2() { return cur2(); }
	public float curr3() { return cur3(); }

	@Override
	public void runBehavior(PApplet app) {
		if(target ==null) return;

		//FIX FOR H.SCALE AND METHOD CHAINING ON HBOX
		if (target instanceof HDrawable3D) {
			if (max2 != max3) {
				max3=max2;
			}
			if (min2 != min3) {
				min3=min2;
			}
		}

		run();
		writeProperty(target, property, cur1, cur2, cur3, origw, origh, origd);
	}

	@Override
	public HOscillator register() {
		return (HOscillator) super.register();
	}

	@Override
	public HOscillator unregister() {
		return (HOscillator) super.unregister();
	}
}
