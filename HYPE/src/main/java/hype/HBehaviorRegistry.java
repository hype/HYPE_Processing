package hype;

import processing.core.PApplet;

public class HBehaviorRegistry {
	private HBehaviorSentinel firstSentinel;

	public HBehaviorRegistry() {
		firstSentinel = new HBehaviorSentinel(this);
	}

	public boolean isRegistered(HBehavior b) {
		return (b.registry != null && b.registry.equals(this));
	}

	public void register(HBehavior b) {
		if(b.poppedOut()) b.putAfter(firstSentinel);
	}

	public void unregister(HBehavior b) {
		if(isRegistered(b)) b.popOut();
	}

	/**
	 * Runs every registered behavior once, newest first.
	 *
	 * A behavior may remove itself while it runs (a tween that has
	 * finished, a timer on its last cycle). The one after it is looked up
	 * before it runs, so the rest of the list still gets its turn.
	 */
	public void runAll(PApplet app) {
		HBehavior n = firstSentinel.next();
		while(n != null) {
			HBehavior after = n.next();
			n.runBehavior(app);

			if(!n.poppedOut()) {
				// still in the list: carry on from wherever it is now
				n = n.next();
			} else {
				// it removed itself: carry on with the one that came after it,
				// unless that one was removed during the same run
				n = (after != null && !after.poppedOut()) ? after : null;
			}
		}
	}

	public static class HBehaviorSentinel extends HBehavior {
		public HBehaviorSentinel(HBehaviorRegistry r) {
			registry = r;
		}

		@Override
		public void run() {}

		@Override
		public void runBehavior(PApplet app) {}
	}
}