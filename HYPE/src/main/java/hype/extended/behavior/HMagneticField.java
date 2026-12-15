package hype.extended.behavior;

import hype.HBehavior;
import hype.HLinkedHashSet;
import hype.HDrawable;
import hype.interfaces.HConstants;
import processing.core.PApplet;
import processing.core.PVector;

import java.util.ArrayList;

import static processing.core.PApplet.abs;
import static processing.core.PApplet.atan2;

/**
 * A magnetic field: poles that every object turns to line up with.
 *
 *     d.rotation( field.getRotationDeg(d.x(), d.y()) );
 *
 * `getRotationDeg(x, y)` answers "which way does the field point at this
 * spot"; it needs no target and no `run()`. `getRotation(x, y)` gives the
 * same answer in radians. `getForce(x, y)` gives the direction and the
 * strength together, as a vector: use it to push things around.
 *
 * Or hand it the objects with `addTarget(d)` and call `run()` once a
 * frame: it turns every one of them. That is also the old way:
 * `H.drawStage()` then runs it.
 *
 * A pole with a positive polarity pushes, a negative one pulls; the
 * bigger the number, the stronger the pole.
 */
public class HMagneticField extends HBehavior {
	private ArrayList<HPole> poles;
	private HLinkedHashSet<HDrawable> targets;

	// reused by getRotation(), so thousands of calls a frame make no new objects
	private PVector v1 = new PVector(), v2 = new PVector(), distance = new PVector(), force = new PVector();

	// CONSTRUCTORS //

	public HMagneticField() {
		poles = new ArrayList<HMagneticField.HPole>();
		targets = new HLinkedHashSet<HDrawable>();
	}

	// POLES //

	/** Adds two poles: a north (pushing) at `nx`, `ny` and a south (pulling) at `sx`, `sy`. */
	public HMagneticField addMagnet(float nx, float ny, float sx, float sy) {
		addPole(nx, ny, 1);
		addPole(sx, sy, -1);
		return this;
	}

	public HMagneticField addPole(float x, float y, float polarity) {
		HPole p = new HPole(x, y, polarity);
		poles.add(p);
		return this;
	}

	public HPole pole(int index) {
		return poles.get(index);
	}

	public int numPoles() {
		return poles.size();
	}

	public HMagneticField removePole(int index) {
		poles.remove(index);
		return this;
	}

	public HMagneticField clearPoles() {
		poles.clear();
		return this;
	}

	// TARGETS //

	public HMagneticField addTarget(HDrawable d) {
		if(targets.size() <= 0) register();
		targets.add(d);
		return this;
	}

	public HMagneticField removeTarget(HDrawable d) {
		targets.remove(d);
		if(targets.size() <= 0) unregister();
		return this;
	}

	// READ //

	/** Returns the direction of the field at `x`, `y`, in radians. */
	public float getRotation(float x, float y) {
		sumForce(x, y);
		return atan2(force.y, force.x);
	}

	/** Returns the direction of the field at `x`, `y`, in degrees, ready for `rotation()`. */
	public float getRotationDeg(float x, float y) {
		return getRotation(x, y) * HConstants.R2D;
	}

	/**
	 * Returns the pull of the field at `x`, `y` as a vector: it points the
	 * way the field points, and it is longer where the field is stronger.
	 *
	 * One pole of polarity 1 gives a length of 5 divided by the distance to
	 * it, in pixels: 1 at 5 px, 0.05 at 100 px. It points away from a
	 * pushing pole and towards a pulling one. Several poles add up. Multiply
	 * it to taste, and `limit()` it, since it grows without end close to a pole.
	 */
	public PVector getForce(float x, float y) {
		sumForce(x, y);
		return new PVector(force.x, force.y);
	}

	// adds up the pull of every pole at x, y into `force`
	private void sumForce(float x, float y) {
		int poleCount = poles.size();

		v1.set(0, 0, 0);
		v2.set(x, y, 0);
		force.set(0, 0, 0);

		float d = 0;

		for(int i=0; i<poleCount; i++) {
			HPole p = poles.get(i);
			v1.x = p.x;
			v1.y = p.y;

			if (p.polarity < 0) {
				PVector.sub(v1, v2, distance);
			} else {
				PVector.sub(v2, v1, distance);
			}

			d = distance.mag() / 5;
			// At the pole there is no direction. Keep the other poles' forces.
			if(d == 0) continue;

			distance.normalize();
			distance.mult(abs(p.polarity));
			distance.div(d);

			force.add(distance);
		}
	}

	// RUN //

	/** Turns every target to the direction of the field where it sits. */
	@Override
	public void run() {
		for(HDrawable d : targets) d.rotationRad( getRotation(d.x(), d.y()) );
	}

	// THE OLD WAY //

	@Override
	public void runBehavior(PApplet app) {
		run();
	}

	@Override
	public HMagneticField register() {
		return (HMagneticField) super.register();
	}

	@Override
	public HMagneticField unregister() {
		return (HMagneticField) super.unregister();
	}

	// THE POLE //

	public static class HPole {
		public float x, y, polarity;

		public HPole(float x, float y, float polarity) {
			this.x = x;
			this.y = y;
			this.polarity = polarity;
		}

		public HPole loc(float x, float y) {
			this.x = x;
			this.y = y;
			return this;
		}

		public HPole x(float f) {
			x = f;
			return this;
		}

		public float x() {
			return x;
		}

		public HPole y(float f) {
			y = f;
			return this;
		}

		public float y() {
			return y;
		}

		public HPole polarity(float f) {
			polarity = f;
			return this;
		}

		public float polarity() {
			return polarity;
		}
	}
}
