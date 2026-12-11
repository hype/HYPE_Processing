package hype.extended.behavior;

import hype.HBehavior;
import hype.HDrawable;
import hype.HDrawable3D;
import hype.HCallback;
import hype.interfaces.HConstants;
import hype.interfaces.HValue;
import hype.HMath;
import processing.core.PApplet;
import processing.core.PVector;
import java.util.ArrayList;

/**
 * Moves a value from a start to an end, easing in and optionally springing.
 *
 *     if (!t1.isDone()) t1.run();
 *     d1.loc( t1.cur1(), t1.cur2() ).draw(this.g);
 *
 * `run()` moves the tween on by one frame and needs no target. Read the
 * value with `cur()`, or `cur1()` to `cur3()` when `start()` and `end()`
 * were given two or three values. A tween stops at its end; ask
 * `isDone()`, and start it again with `reset()`. With `points()` it moves
 * on to the next point and never finishes.
 *
 * The old way still works: give it a `target()` and a `property()` and let
 * `H.drawStage()` run it. That way has no `points()`, and it writes its
 * second value to HEIGHT where the other behaviors write the first.
 */
public class HTween extends HBehavior implements HValue {
	private HDrawable target;
	private HCallback callback;
	private float s1, s2, s3;
	private float e1, e2, e3;
	private float curr1, curr2, curr3;
	private float origw, origh, origd;
	private float raw, dRaw, spring, ease;
	private int property;
	private ArrayList<float[]> _waypoints;
	private int _waypointIdx;
	private boolean _done;

	public HTween() {
		ease = 1;
		callback = HConstants.NOP;
		register();
	}

	public HTween target(HDrawable d) {
		target = d;
		if (d != null) {
			origw = d.width();
			origh = d.height();
			origd = 0;
			try {
				HDrawable3D d3d = (HDrawable3D) d;
				origd = d3d.depth();
			} catch (Exception e) { //cannot be cast to 3D
			}
		}
		return this;
	}

	public HDrawable target() {
		return target;
	}

	public HTween callback(HCallback c) {
		callback = (c == null) ? HConstants.NOP : c;
		return this;
	}

	public HCallback callback() {
		return callback;
	}

	public HTween start(float a) {
		return start(a, a);
	}

	public HTween start(float a, float b) {
		return start(a, b, 0);
	}

	public HTween start(float a, float b, float c) {
		s1 = a;
		s2 = b;
		s3 = c;
		return this;
	}

	public float start() {
		return s1;
	}

	public float start1() {
		return s1;
	}

	public float start2() {
		return s2;
	}

	public float start3() {
		return s3;
	}

	public HTween end(float a) {
		return end(a, a);
	}

	public HTween end(float a, float b) {
		return end(a, b, 0);
	}

	public HTween end(float a, float b, float c) {
		e1 = a;
		e2 = b;
		e3 = c;
		return this;
	}

	public float end() {
		return e1;
	}

	public float end1() {
		return e1;
	}

	public float end2() {
		return e2;
	}

	public float end3() {
		return e3;
	}

	public HTween spring(float f) {
		spring = f;
		return this;
	}

	public float spring() {
		return spring;
	}

	public HTween ease(float f) {
		ease = f;
		return this;
	}

	public float ease() {
		return ease;
	}

	public HTween property(int id) {
		property = id;
		return this;
	}

	public int property() {
		return property;
	}

	// OLD NAME / still works / moves the tween one frame and returns how far along it is, 0 to 1
	// run() is the new name; it also stops at the end and handles points()
	public float nextRaw() {
		raw += (dRaw) = (dRaw * spring + (1 - raw) * ease);
		float c = HMath.round512(raw);
		curr1 = HMath.map(c, 0, 1, s1, e1);
		curr2 = HMath.map(c, 0, 1, s2, e2);
		curr3 = HMath.map(c, 0, 1, s3, e3);
		return c;
	}

	// OLD NAMES / still work, same as cur(), cur1(), cur2(), cur3()
	public float curr() {
		return curr1;
	}

	public float curr1() {
		return curr1;
	}

	public float curr2() {
		return curr2;
	}

	public float curr3() {
		return curr3;
	}

	// Pass a list of PVectors to cycle through automatically.
	// Pairs with run() + cur1()/cur2() for standalone use.
	public HTween points(PVector... pts) {
		_waypoints = new ArrayList<float[]>();
		for (PVector p : pts) {
			_waypoints.add(new float[]{ p.x, p.y, p.z });
		}
		if (_waypoints.size() >= 2) {
			float[] from = _waypoints.get(0);
			float[] to   = _waypoints.get(1);
			start(from[0], from[1], from[2]);
			end(to[0], to[1], to[2]);
			_waypointIdx = 0;
		}
		return this;
	}

	/**
	 * Moves the tween on by one frame. Call this once a frame, then read
	 * the value with `cur()`.
	 *
	 * With `points()` it cycles through the points for ever. Without, it
	 * stops at the end value; check `isDone()`.
	 */
	@Override
	public void run() {
		if (_done) return;
		float c = nextRaw();
		if (c == 1 && HMath.round512(dRaw) == 0) {
			if (_waypoints != null && _waypoints.size() > 1) {
				raw = dRaw = 0;
				_waypointIdx       = (_waypointIdx + 1) % _waypoints.size();
				int nextIdx        = (_waypointIdx + 1) % _waypoints.size();
				float[] from       = _waypoints.get(_waypointIdx);
				float[] to         = _waypoints.get(nextIdx);
				start(from[0], from[1], from[2]);
				end(to[0], to[1], to[2]);
			} else {
				_done = true;
			}
			callback.run(this);
		}
	}

	public boolean isDone() { return _done; }

	public HTween reset() {
		raw = dRaw = 0;
		_done = false;
		return this;
	}

	@Override
	public float cur()  { return curr1; }
	@Override
	public float cur1() { return curr1; }
	@Override
	public float cur2() { return curr2; }
	@Override
	public float cur3() { return curr3; }

	@Override
	public void runBehavior(PApplet app) {
		if (target == null) return;

		float c = nextRaw();
		float v1 = curr1;
		float v2 = curr2;
		float v3 = curr3;

		switch (property) {
			case HConstants.WIDTH:
				target.width(v1);
				break;
			case HConstants.HEIGHT:
				target.height(v2);
				break;
			case HConstants.SCALE:
				
				v1 *= origw;
				v2 *= origh;
				
				target.width(v1);
				target.height(v2);

				try {
					HDrawable3D d3d = (HDrawable3D) target;
					v3 *= origd;
					d3d.depth(v3);
				} catch (Exception e) { //not 3D
				}
				break;
			case HConstants.SIZE:
				target.size(v1, v2);
				break;
			case HConstants.ALPHA:
				target.alpha(Math.round(v1));
				break;
			case HConstants.X:
				target.x(v1);
				break;
			case HConstants.Y:
				target.y(v1);
				break;
			case HConstants.Z:
				target.z(v1);
				break;
			case HConstants.LOCATION:
				target.loc(v1, v2, v3);
				break;
			case HConstants.ROTATIONX:
				target.rotationX(v1);
				break;
			case HConstants.ROTATIONY:
				target.rotationY(v1);
				break;
			case HConstants.ROTATIONZ:
				target.rotationZ(v1);
				break;
			case HConstants.DROTATIONX:
				target.rotateX(v1);
				break;
			case HConstants.DROTATIONY:
				target.rotateY(v1);
				break;
			case HConstants.DROTATIONZ:
				target.rotateZ(v1);
				break;
			case HConstants.DX:
				target.move(v1, 0);
				break;
			case HConstants.DY:
				target.move(0, v1);
				break;
			case HConstants.DLOC:
				target.move(v1, v1);
				break;
			default:
				break;
		}
		if (c == 1 && HMath.round512(dRaw) == 0) {
			unregister();
			callback.run(this);
		}
	}

	@Override
	public HTween register() {
		return (HTween) super.register();
	}

	@Override
	public HTween unregister() {
		raw = dRaw = 0;
		return (HTween) super.unregister();
	}
}
