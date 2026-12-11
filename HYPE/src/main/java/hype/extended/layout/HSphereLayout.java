package hype.extended.layout;

import hype.HDrawable;
import hype.HWarnings;
import hype.interfaces.HLayout;

import processing.core.PConstants;
import processing.core.PVector;

import java.util.ArrayList;

import static processing.core.PApplet.cos;
import static processing.core.PApplet.degrees;
import static processing.core.PApplet.map;
import static processing.core.PApplet.radians;
import static processing.core.PApplet.sin;
import static processing.core.PApplet.sqrt;

public class HSphereLayout implements HLayout {
	private int currentIndex;

	// the center and radius in use / both can grow when the sphere is full, see extendLayout()
	private PVector loc;
	private float radius;

	// the center and radius as they were set / resetIndex() goes back to these
	private PVector startLoc;
	private float startRadius;

	private float radiusMod;
	private boolean radiusModSet;
	private boolean rotateTarget;
	private boolean warned;

	private int whichLayout;     // 0 = UV grid, 1 = spiral, 2 = proportional to sin(phi)
	private int extensionMethod; // see setExtension()

	// UV sphere
	private int numCols;
	private int numRows;
	private boolean avoidPoles;
	private boolean oddRowOffset;

	// fibonacci spiral
	private float phiMod;
	private int spiralPoints;
	private float spiralIncrement;
	private float spiralOffset;

	// proportional sin(phi)
	private int detail;
	private ArrayList<PVector> positions;
	private float phiStart;
	private float phiEnd;
	private float thetaStart;
	private float thetaEnd;

	// the point handed out last, and its rotation once somebody asks for it
	private PVector lastPoint;
	private float[] lastRotations;

	// CONSTRUCTORS //

	public HSphereLayout() {
		loc = new PVector(0, 0, 0);
		startLoc = new PVector(0, 0, 0);
		radius = 100.0f;
		startRadius = 100.0f;
		radiusMod = 100.0f;

		// UV defaults
		numCols = 10;
		numRows = 10;

		// fibonacci defaults
		spiralPoints = 100;
		spiralOffset = 2.0f / spiralPoints;
		phiMod = 6.0f;
		spiralIncrement = PConstants.PI * (3.0f - (float) Math.sqrt(5.0f));

		// proportional sin(phi) defaults
		detail = 6;
		positions = new ArrayList<PVector>();
		phiStart = 0.0f;
		phiEnd = PConstants.PI;
		thetaStart = 0.0f;
		thetaEnd = PConstants.TWO_PI;
	}

	public HSphereLayout(float x, float y, float z) {
		this();
		startLoc(x, y, z);
	}

	// INDEX //
	//
	// The index counts points on the sphere as it is now. When the sphere
	// fills and extends, the index starts again from 0.

	@Override
	public HSphereLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	/**
	 * Starts the layout again from its first point. If the sphere filled up
	 * and moved or grew, it goes back to the center and radius that were set.
	 */
	@Override
	public HSphereLayout resetIndex() {
		currentIndex = 0;
		loc.set(startLoc);
		radius = startRadius;
		return this;
	}

	// START LOCATION, THE CENTER OF THE SPHERE //

	@Override
	public HSphereLayout startX(float x) {
		loc.x = x;
		startLoc.x = x;
		return this;
	}

	/** Returns the center in use; this moves when a full sphere extends along x. */
	@Override
	public float startX() {
		return loc.x;
	}

	@Override
	public HSphereLayout startY(float y) {
		loc.y = y;
		startLoc.y = y;
		return this;
	}

	@Override
	public float startY() {
		return loc.y;
	}

	@Override
	public HSphereLayout startZ(float z) {
		loc.z = z;
		startLoc.z = z;
		return this;
	}

	@Override
	public float startZ() {
		return loc.z;
	}

	@Override
	public HSphereLayout startLoc(float x, float y) {
		return startLoc(x, y, 0);
	}

	@Override
	public HSphereLayout startLoc(float x, float y, float z) {
		loc.set(x, y, z);
		startLoc.set(x, y, z);
		return this;
	}

	@Override
	public PVector startLoc() {
		return loc.copy();
	}

	// OLD NAME / still works, same as startX(x)
	public HSphereLayout x(float x) {
		return startX(x);
	}

	// OLD NAME / still works, same as startX()
	public float x() {
		return startX();
	}

	// OLD NAME / still works, same as startY(y)
	public HSphereLayout y(float y) {
		return startY(y);
	}

	// OLD NAME / still works, same as startY()
	public float y() {
		return startY();
	}

	// OLD NAME / still works, same as startZ(z)
	public HSphereLayout z(float z) {
		return startZ(z);
	}

	// OLD NAME / still works, same as startZ()
	public float z() {
		return startZ();
	}

	// OLD NAME / still works, same as startLoc(x, y, z)
	public HSphereLayout loc(float x, float y, float z) {
		return startLoc(x, y, z);
	}

	// OLD NAME / still works, same as startLoc()
	public PVector loc() {
		return startLoc();
	}

	// SPHERE SETTINGS //

	public HSphereLayout radius(float r) {
		radius = r;
		startRadius = r;
		if (!radiusModSet) radiusMod = r;
		return this;
	}

	/** Returns the radius in use; this grows when a full sphere extends its radius. */
	public float radius() {
		return radius;
	}

	/**
	 * When true, `applyTo()` also rotates each drawable to face away from the
	 * center. Sketches that place their own objects read `getRotationX()`,
	 * `getRotationAxisAngle()` and `getRotationAxis()` instead.
	 */
	public HSphereLayout rotateTarget(boolean b) {
		rotateTarget = b;
		return this;
	}

	public boolean rotateTarget() {
		return rotateTarget;
	}

	// OLD NAME / still works, same as rotateTarget(b)
	public HSphereLayout rotate(boolean b) {
		return rotateTarget(b);
	}

	// OLD NAME / still works, same as rotateTarget()
	public boolean rotate() {
		return rotateTarget();
	}

	// WHICH WAY THE POINTS ARE SPREAD //

	/** Rows and columns, like lines on a globe. This is the default. */
	public HSphereLayout useUV() {
		return setLayout(0);
	}

	/** One spiral running from pole to pole. */
	public HSphereLayout useSpiral() {
		return setLayout(1);
	}

	/** Rings with fewer points towards the poles, so the spacing stays even. */
	public HSphereLayout useProportional() {
		return setLayout(2);
	}

	/** 0 = UV, 1 = spiral, 2 = proportional. `useUV()` and friends are easier to read. */
	public HSphereLayout setLayout(int i) {
		whichLayout = i;
		return this;
	}

	public int layoutMode() {
		return whichLayout;
	}

	/**
	 * Returns how many points fit on the sphere with the current settings.
	 */
	public int numPoints() {
		int points = 0;
		switch (whichLayout) {

			case 1:
				points = spiralPoints;
				break;

			case 2:
				if (positions.size() > 0) {
					points = positions.size();
				} else {
					//same calc as in the getProportionalPoint method, just trimmed to count points
					int tDetail = (int) Math.floor(detail/2);
					float pi_inc = (float) (phiEnd - phiStart)/detail;
					for (int i = 0; i <= detail; i++) {
						float phi = (float) phiStart + (i * pi_inc);
						float theta = 0.0f;
						float theta_inc = (float) 1.0f/(tDetail*sin(phi));
						if (theta_inc > 0.0f && theta_inc < 1.0f) {
							int tSteps = (int) Math.floor((thetaEnd - thetaStart) / theta_inc);
							for (int j = 0; j <= tSteps; j++) {
								points++;
							}

						} else {
							points++;
						}
					}
				}
				break;

			case 0:
			default:
				points = numRows * numCols;
				break;
		}

		return points;
	}

	// WHAT HAPPENS WHEN THE SPHERE IS FULL //
	//
	// A full sphere starts again from its first point, one step further out:
	// either with a bigger radius (the default) or moved along an axis.

	public HSphereLayout extendX() {
		return setExtension(4);
	}

	public HSphereLayout extendNegativeX() {
		return setExtension(-4);
	}

	public HSphereLayout extendY() {
		return setExtension(5);
	}

	public HSphereLayout extendNegativeY() {
		return setExtension(-5);
	}

	public HSphereLayout extendZ() {
		return setExtension(6);
	}

	public HSphereLayout extendNegativeZ() {
		return setExtension(-6);
	}

	public HSphereLayout extendRadius() {
		return extendRadius(radiusMod);
	}

	/** Grows the radius by `r` each time the sphere fills. */
	public HSphereLayout extendRadius(float r) {
		radiusMod = r;
		radiusModSet = true;
		return setExtension(19);
	}

	/** Shrinks the radius by `r` each time the sphere fills. */
	public HSphereLayout extendNegativeRadius(float r) {
		radiusMod = r;
		radiusModSet = true;
		return setExtension(-19);
	}

	/**
	 * H.X (4), H.Y (5), H.Z (6) or H.RADIUS (19); negative to go the other
	 * way. `extendX()` and friends are easier to read.
	 */
	public HSphereLayout setExtension(int i) {
		extensionMethod = i;
		return this;
	}

	public int extension() {
		return extensionMethod;
	}

	// UV SETTINGS //

	public HSphereLayout cols(int i) {
		numCols = i;
		return this;
	}

	public int cols() {
		return numCols;
	}

	public HSphereLayout rows(int i) {
		numRows = i;
		return this;
	}

	public int rows() {
		return numRows;
	}

	/** Leaves the top and bottom points of the sphere empty. */
	public HSphereLayout ignorePoles() {
		avoidPoles = true;
		positions.clear();
		return this;
	}

	public HSphereLayout includePoles() {
		avoidPoles = false;
		positions.clear();
		return this;
	}

	public boolean ignoresPoles() {
		return avoidPoles;
	}

	/** Shifts every second row sideways, for a diamond pattern. */
	public HSphereLayout offsetRows(boolean b) {
		oddRowOffset = b;
		positions.clear();
		return this;
	}

	public boolean offsetRows() {
		return oddRowOffset;
	}

	// SPIRAL SETTINGS //

	public HSphereLayout phiModifier(float f) {
		phiMod = f;
		return this;
	}

	public float phiModifier() {
		return phiMod;
	}

	/**
	 * Sets how many points the SPIRAL holds. The UV count comes from
	 * `cols()` and `rows()`, the proportional count from `detail()`.
	 */
	public HSphereLayout numPoints(int i) {
		spiralPoints = i;
		spiralOffset = 2.0f / spiralPoints;
		return this;
	}

	// PROPORTIONAL SETTINGS //

	/** Sets the number of rings. Values of 4 or less are ignored. */
	public HSphereLayout detail(int d) {
		if (d > 4) {
			detail = d;
			positions.clear();
		}
		return this;
	}

	public int detail() {
		return detail;
	}

	/** Degrees. 0 is the top of the sphere, 180 the bottom. */
	public HSphereLayout phiStart(float a) {
		phiStart = radians(a);
		positions.clear();
		return this;
	}

	public float phiStart() {
		return degrees(phiStart);
	}

	public HSphereLayout phiEnd(float a) {
		phiEnd = radians(a);
		positions.clear();
		return this;
	}

	public float phiEnd() {
		return degrees(phiEnd);
	}

	/** Degrees around the sphere, 0 to 360. */
	public HSphereLayout thetaStart(float a) {
		thetaStart = radians(a);
		positions.clear();
		return this;
	}

	public float thetaStart() {
		return degrees(thetaStart);
	}

	public HSphereLayout thetaEnd(float a) {
		thetaEnd = radians(a);
		positions.clear();
		return this;
	}

	public float thetaEnd() {
		return degrees(thetaEnd);
	}

	// POINTS //

	@Override
	public PVector getNextPoint() {

		PVector point;

		switch (whichLayout) {

			case 0 :
				point = getUVPoint();
				break;

			case 1:
				point = getFibPoint();
				break;

			case 2:
				point = getProportionalPoint();
				break;

			default:
				point = getUVPoint();
				break;
		}

		//add center location of layout
		point.add(loc);

		++currentIndex;

		lastPoint = point.copy();
		lastRotations = null;

		return point;
	}

	@Override
	public boolean hasPoint() {
		return true;
	}

	// EXTRAS //
	//
	// Turning an object to face away from the center takes two steps:
	//
	//     d.rotationX( layout.getRotationX() );
	//     PVector ax = layout.getRotationAxis();
	//     d.rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z );

	/** Always 0; see `getRotationX()`, `getRotationAxisAngle()`, `getRotationAxis()`. */
	@Override
	public float getRotation() {
		return 0;
	}

	/** Step one: the rotation around the x axis, in degrees. */
	@Override
	public float getRotationX() {
		return degrees(lastRotations()[0]);
	}

	/** Always 0; the second rotation is around `getRotationAxis()`, not the y axis. */
	@Override
	public float getRotationY() {
		return 0;
	}

	/** Step two: the angle to turn around `getRotationAxis()`, in degrees. */
	public float getRotationAxisAngle() {
		return degrees(lastRotations()[1]);
	}

	/** Step two: the axis to turn around. */
	public PVector getRotationAxis() {
		float[] r = lastRotations();
		return new PVector(r[2], r[3], r[4]);
	}

	@Override
	public float getScale() {
		return 1;
	}

	@Override
	public float getSize() {
		return 0;
	}

	/**
	 * Returns the rotation for any point as five numbers, in RADIANS:
	 * x rotation, angle around the axis, then the axis x, y, z.
	 */
	public float[] getRotations(PVector p) {

		float xR;
		float yR;

		PVector force = PVector.sub(p, loc);
		force.normalize();

		PVector p1 = new PVector();
		PVector p2 = new PVector();
		PVector d = new PVector();
		p1.x = 0;
		p1.y = 0;
		p2.x = sqrt(1 - (force.y * force.y));
		p2.y = force.y;
		d = PVector.sub(p2, p1);
		d.normalize();

		xR = PVector.angleBetween(d, new PVector(1, 0, 0));
		if (p1.y < p2.y) {
			xR *= -1;
		}

		PVector yAxisAdjust = new PVector(0, sin(xR + radians(90)), cos(xR + radians(90)));

		p1.x = 0;
		p1.y = 0;
		p2.x = force.x;
		p2.y = force.z;
		d = PVector.sub(p2, p1);
		d.normalize();

		yR = PVector.angleBetween(d, new PVector(0, 1, 0));
		if (p2.x < p1.x) {
			yR = -yR;
		}

		return new float[] { xR, yR, yAxisAdjust.x, yAxisAdjust.y, yAxisAdjust.z};
	}

	// POOL PATTERN //

	@Override
	public void applyTo(HDrawable target) {
		PVector pos = getNextPoint();
		target.loc(pos);

		if (rotateTarget) {
			float[] r = lastRotations();
			target.rotationXRad(r[0]);
			target.rotationOnAxisRad(r[1], r[2], r[3], r[4]);
		}
	}

	// HELPERS //

	// the rotation for the point handed out last / worked out once, when first asked for
	private float[] lastRotations() {
		if (lastRotations == null) {
			lastRotations = (lastPoint == null)
				? new float[] { 0, 0, 0, 1, 0 }
				: getRotations(lastPoint);
		}
		return lastRotations;
	}

	// called when the sphere is full
	private HSphereLayout extendLayout(int newIndex) {
		currentIndex = newIndex;

		if (warned == false) {
			warned = true;
			HWarnings.warn("Drawable index out of bounds", "HSphereLayout", "This layout supports a maximum of " + numPoints() +" drawable objects on the sphere surface. Consider reducing the number of drawables applied to this layout.");
		}

		switch(extensionMethod) {
			case 4:
				loc.x += radius * 2;
				break;
			case -4:
				loc.x -= radius * 2;
				break;
			case 5:
				loc.y += radius * 2;
				break;
			case -5:
				loc.y -= radius * 2;
				break;
			case 6:
				loc.z += radius * 2;
				break;
			case -6:
				loc.z -= radius * 2;
				break;
			case -19:
				radius -= radiusMod;
				break;
			case 19:
			default:
				radius += radiusMod;
				break;
		}
		return this;
	}

	private PVector getUVPoint() {
		//handle infinite layout
		if (currentIndex >= (numCols * numRows)) {
			extendLayout(0);
		}

		int col = currentIndex % numCols;
		int row = (int) Math.floor(currentIndex / numCols) % numRows;

		float lon;

		if (avoidPoles == true || numRows == 1) {
			lon = map(row, -1, numRows, -PConstants.HALF_PI, PConstants.HALF_PI);
		} else {
			lon = map(row, 0, numRows-1, -PConstants.HALF_PI, PConstants.HALF_PI);
		}

		float lat = map(col, 0, numCols, 0, PConstants.TWO_PI);

		if (oddRowOffset == true && row % 2 > 0) {
			//adds an offset to give a diamond pattern
			lat += radians((360.0f / numCols) / 2);
		}

		float x = (float)(radius * cos(lon)*cos(lat));
		float y = (float)(radius * sin(lon));
		float z = (float)(radius * cos(lon) * sin(lat));

		return new PVector(x, y, z);
	}

	private PVector getFibPoint() {
		//handle infinite layout
		if (currentIndex >= spiralPoints) {
			extendLayout(0);
		}

		float y = currentIndex * spiralOffset - 1 + (spiralOffset / 3);
		float r = sqrt(1 - y*y);
		float phi = currentIndex * spiralIncrement * phiMod;

		PVector p = new PVector(cos(phi)*r, y, sin(phi)*r);
		p.normalize();
		p.mult(radius);

		return p;
	}

	private PVector getProportionalPoint() {
		if (positions.size()==0) {
			//set up the angles....
			int tDetail = (int) Math.floor(detail/2);

			float pi_inc = (float) (phiEnd - phiStart)/detail;

			for (int i = 0; i <= detail; i++) {

				float phi = (float) phiStart + (i * pi_inc);
				float theta = 0.0f;
				float theta_inc = (float) 1.0f/(tDetail*sin(phi));

				if (theta_inc > 0.0f && theta_inc < 1.0f) {
					//not a pole...
					int tSteps = (int) Math.floor((thetaEnd - thetaStart) / theta_inc);

					//only do things if we have 1+ steps, avoids division by zero issues on the theta_inc
					if (tSteps > 0) {

						//mod to even out the weird spacing that sometimes happens
						theta_inc = (float) (thetaEnd - thetaStart) / tSteps;

						for (int j = 0; j <= tSteps; j++) {
							theta = (float) thetaStart + (j * theta_inc);

							if (oddRowOffset == true && i % 2 > 0) {
								//adds an offset to give a diamond pattern
								theta += theta_inc/2;
							}

							positions.add(new PVector(phi, theta));
						}
					}

				} else {
					//is a pole... should we draw it?
					if (avoidPoles == false) {
						if (theta_inc < 0.0f) {
							theta = 0.0f;
						} else {
							theta = PConstants.HALF_PI;
						}
						positions.add(new PVector(phi, theta));
					}
				}
			}
		}// end angle set up

		//handle infinite layout
		if (currentIndex >= positions.size()) {
			extendLayout(0);
		}

		PVector p = new PVector();

		PVector angle = positions.get(currentIndex);

		//draws from the top of the sphere, not the bottom
		p.x = radius * cos(angle.x - PConstants.HALF_PI) * cos(angle.y);
		p.y = radius * sin(angle.x - PConstants.HALF_PI);
		p.z = radius * cos(angle.x - PConstants.HALF_PI) * sin(angle.y);

		return p;
	}
}
