package hype;

import hype.interfaces.HConstants;
import hype.interfaces.HRunnable;
import processing.core.PApplet;
import processing.core.PVector;

/**
 * The base of every behavior. See HRunnable for how a sketch uses one.
 *
 * A behavior has two ways of working:
 *
 * - `run()`: the sketch calls it once a frame and reads the result.
 * - `runBehavior()`: the old way. The behavior is registered, HYPE calls
 *   it from `H.drawStage()`, and it writes the result into its target.
 */
public abstract class HBehavior extends HNode<HBehavior> implements HRunnable {
	protected HBehaviorRegistry registry;

	/**
	 * Registers this behavior, so `H.drawStage()` runs it every frame.
	 *
	 * A behavior created before `H.init(this)` is remembered and registered
	 * when `H.init(this)` runs, in the order created. That is what lets a
	 * behavior be created on a declaration line at the top of a sketch.
	 */
	public HBehavior register() {
		if(H.behaviors() == null) H.registerLater(this);
		else H.behaviors().register(this);
		return this;
	}

	public HBehavior unregister() {
		if(H.behaviors() == null) H.forgetLater(this);
		else H.behaviors().unregister(this);
		return this;
	}

	@Override
	public boolean poppedOut() {
		return registry == null;
	}

	@Override
	public void popOut() {
		super.popOut();
		registry = null;
	}

	@Override
	public void swapLeft() {
		if(prev.prev == null) return;
		super.swapLeft();
	}

	@Override
	public void putAfter(HBehavior dest) {
		if(dest.registry == null) return;
		super.putAfter(dest);
		registry = dest.registry;
	}

	@Override
	public void putBefore(HBehavior dest) {
		if(dest.registry == null) return;
		super.putBefore(dest);
		registry = dest.registry;
	}

	@Override
	public void replaceNode(HBehavior target) {
		super.replaceNode(target);
		registry = target.registry;
		target.registry = null;
	}

	/** The old way: called by `H.drawStage()` for every registered behavior. */
	public abstract void runBehavior(PApplet app);

	/**
	 * The old way's last step, shared by HOscillator, HNoiseLoop and
	 * HColorLightness: writes the values into the property the behavior
	 * was told to drive.
	 *
	 * HTween and HProximity keep their own versions. HTween writes its
	 * second value to HEIGHT, which old sketches depend on. HProximity
	 * does nothing for X, Y, Z or LOCATION; nothing depends on that, it
	 * was simply left as it was.
	 */
	protected static void writeProperty(
		HDrawable target, int property,
		float v1, float v2, float v3,
		float origw, float origh, float origd
	) {
		switch(property) {
		case HConstants.WIDTH:		target.width(v1); break;
		case HConstants.HEIGHT:		target.height(v1); break;
		case HConstants.SCALE:
			v1 *= origw;
			v2 *= origh;
			v3 *= origd;
		case HConstants.SIZE:		target.size(new PVector(v1, v2, v3)); break;
		case HConstants.ALPHA:		target.alpha(Math.round(v1)); break;
		case HConstants.X:			target.x(v1); break;
		case HConstants.Y:			target.y(v1); break;
		case HConstants.Z:			target.z(v1); break;
		case HConstants.LOCATION:	target.loc(v1, v2, v3); break;
		case HConstants.ROTATIONX:	target.rotationX(v1); break;
		case HConstants.ROTATIONY:	target.rotationY(v1); break;
		case HConstants.ROTATIONZ:	target.rotationZ(v1); break;
		case HConstants.DROTATIONX:	target.rotateX(v1); break;
		case HConstants.DROTATIONY:	target.rotateY(v1); break;
		case HConstants.DROTATIONZ:	target.rotateZ(v1); break;
		case HConstants.DX:			target.move(v1, 0); break;
		case HConstants.DY:			target.move(0, v1); break;
		case HConstants.DLOC:		target.move(v1, v1); break;
		default: break;
		}
	}
}
