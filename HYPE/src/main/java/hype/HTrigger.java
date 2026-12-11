package hype;

import hype.interfaces.HConstants;

/**
 * The base of the behaviors that say "now" at certain moments.
 *
 *     timer.run();
 *     if (timer.fired()) { ... }
 *
 * The old way still works: give it a callback and let `H.drawStage()` run it.
 */
public abstract class HTrigger extends HBehavior {
	protected HCallback callback;
	protected boolean fired;

	public HTrigger() {
		register();
		callback = HConstants.NOP;
	}

	public HTrigger callback(HCallback cb) {
		callback = (cb==null)? HConstants.NOP : cb;
		return this;
	}

	public HCallback callback() {
		return callback;
	}

	/** True when the trigger went off the last time it ran. */
	public boolean fired() {
		return fired;
	}
}
