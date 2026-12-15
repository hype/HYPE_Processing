package hype.extended.colorist;

import hype.H;
import hype.HColors;
import hype.HDrawable;
import hype.HMath;
import hype.interfaces.HColorist;

import processing.core.PVector;

import java.util.ArrayList;

public class HColorField implements HColorist {
	private ArrayList<HColorPoint> colorPoints;
	private float maxDist;
	private boolean maxDistFromStage;
	private boolean fillFlag, strokeFlag, appliesAlpha;

	// CONSTRUCTORS //

	/**
	 * Creates a color field as big as the stage. The stage size is read the
	 * first time a color is asked for.
	 */
	public HColorField() {
		this(0);
		maxDistFromStage = true;
	}

	/**
	 * Creates a color field for an area of the given width and height.
	 */
	public HColorField(float xBound, float yBound) {
		this( (float) Math.sqrt(xBound*xBound + yBound*yBound) );
	}

	/**
	 * Creates a color field from the furthest distance, in pixels, that a
	 * color point can reach. Note this is not the same as
	 * `HColorField(width, height)`.
	 */
	public HColorField(float maximumDistance) {
		colorPoints = new ArrayList<HColorField.HColorPoint>();
		maxDist = maximumDistance;
		fillAndStroke();
	}

	// WHAT TO COLOR //

	@Override
	public HColorField fillOnly() {
		fillFlag = true;
		strokeFlag = false;
		return this;
	}

	@Override
	public HColorField strokeOnly() {
		fillFlag = false;
		strokeFlag = true;
		return this;
	}

	@Override
	public HColorField fillAndStroke() {
		fillFlag = strokeFlag = true;
		return this;
	}

	@Override
	public boolean appliesFill() {
		return fillFlag;
	}

	@Override
	public boolean appliesStroke() {
		return strokeFlag;
	}

	/**
	 * When true, the alpha of each color point is blended in as well.
	 * When false (the default), an object keeps its own alpha.
	 */
	public HColorField appliesAlpha(boolean b) {
		appliesAlpha = b;
		return this;
	}

	public boolean appliesAlpha() {
		return appliesAlpha;
	}

	// FIELD SETTINGS //

	/**
	 * Adds a color point.
	 *
	 * @param radius How far the color reaches, as a part of the field's
	 *               maximum distance: 0.5 is half way across the field,
	 *               1 is all the way. This is not pixels.
	 */
	public HColorField addPoint(float x, float y, int clr, float radius) {
		HColorPoint pt = new HColorPoint();
		pt.x = x;
		pt.y = y;
		pt.radius = radius;
		pt.clr = clr;
		colorPoints.add(pt);
		return this;
	}

	public HColorField addPoint(PVector loc, int clr, float radius) {
		return addPoint(loc.x,loc.y, clr, radius);
	}

	public int numPoints() {
		return colorPoints.size();
	}

	/**
	 * Returns a color point so it can be moved or changed, for example
	 * `field.point(0).loc(mouseX, mouseY);`
	 */
	public HColorPoint point(int index) {
		return colorPoints.get(index);
	}

	public HColorField removePoint(int index) {
		colorPoints.remove(index);
		return this;
	}

	public HColorField clearPoints() {
		colorPoints.clear();
		return this;
	}

	/**
	 * Sets the furthest distance, in pixels, that a color point can reach.
	 */
	public HColorField maxDistance(float f) {
		maxDist = f;
		maxDistFromStage = false;
		return this;
	}

	public float maxDistance() {
		if(maxDistFromStage) {
			float w = H.app().width;
			float h = H.app().height;
			maxDist = (float) Math.sqrt(w*w + h*h);
			maxDistFromStage = false;
		}
		return maxDist;
	}

	// COLORS //

	/**
	 * Returns `baseColor` blended towards every color point that reaches
	 * `x`, `y`. The closer a point is, the stronger its color.
	 */
	@Override
	public int getColor(float x, float y, int baseColor) {
		float maxDist = maxDistance();

		int[] baseClrs = HColors.explode(baseColor);
		int[] maxClrs = new int[4];

		int initJ;
		if(appliesAlpha) {
			initJ = 0;
		} else { // make the loop skip alpha and use baseClrs' alpha instead
			initJ = 1;
			maxClrs[0] = baseClrs[0];
		}

		for(int i=0; i< colorPoints.size(); ++i) {
			HColorPoint pt = colorPoints.get(i);

			int[] ptClrs = HColors.explode(pt.clr);

			// Get the adjusted distance between the two points.
			float distLimit = maxDist * pt.radius;
			float dist = HMath.dist(x,y, pt.x,pt.y);
			if(dist > distLimit)
				dist = distLimit;

			// Compute the color based on the distance from the color point.
			for(int j=initJ; j<4; ++j) {
				int newClrVal = Math.round(
					HMath.map(dist, 0,distLimit, ptClrs[j], baseClrs[j]));

				if(newClrVal > maxClrs[j])
					maxClrs[j] = newClrVal;
			}
		}
		return HColors.merge(maxClrs[0],maxClrs[1],maxClrs[2],maxClrs[3]);
	}

	/** Blends overlapping points by distance. The base color fills any
	 * remaining weight and supplies alpha unless appliesAlpha is enabled.
	 */
	public int getWeightedColor(float x, float y, int baseColor) {
		float reach = maxDistance();
		float total = 0, a = 0, r = 0, g = 0, b = 0;
		for(int i=0; i<colorPoints.size(); i++) {
			HColorPoint pt = colorPoints.get(i);
			float limit = reach * pt.radius;
			if(limit <= 0) continue;
			float t = 1 - HMath.dist(x, y, pt.x, pt.y)/limit;
			if(t <= 0) continue;
			float weight = t*t*(3-2*t);
			total += weight;
			if(appliesAlpha) a += weight * HColors.getAlpha(pt.clr);
			r += weight * HColors.getRed(pt.clr);
			g += weight * HColors.getGreen(pt.clr);
			b += weight * HColors.getBlue(pt.clr);
		}
		if(total == 0) return baseColor;
		float base = Math.max(0, 1-total);
		float scale = 1 / (total+base);
		int alpha = HColors.getAlpha(baseColor);
		return HColors.merge(appliesAlpha ? Math.round((a+base*alpha)*scale) : alpha,
			Math.round((r+base*HColors.getRed(baseColor))*scale),
			Math.round((g+base*HColors.getGreen(baseColor))*scale),
			Math.round((b+base*HColors.getBlue(baseColor))*scale));
	}

	// APPLY //

	/**
	 * Colors the drawable from its location, starting from the fill and
	 * stroke it already has.
	 */
	@Override
	public HDrawable applyColor(HDrawable drawable) {
		float x = drawable.x();
		float y = drawable.y();

		if(fillFlag) {
			int baseFill = drawable.fill();
			drawable.fill( getColor(x,y, baseFill) );
		}
		if(strokeFlag) {
			int baseStroke = drawable.stroke();
			drawable.stroke( getColor(x,y, baseStroke) );
		}
		return drawable;
	}

	// COPY //

	@Override
	public HColorField createCopy() {
		HColorField copy = new HColorField(maxDist);
		copy.maxDistFromStage = maxDistFromStage;
		copy.fillFlag = fillFlag;
		copy.strokeFlag = strokeFlag;
		copy.appliesAlpha = appliesAlpha;

		for(int i=0; i< colorPoints.size(); ++i) {
			HColorPoint pt = colorPoints.get(i);
			copy.addPoint(pt.x, pt.y, pt.clr, pt.radius);
		}
		return copy;
	}

	// ONE COLOR POINT //

	public static class HColorPoint {
		public float x, y, radius;
		public int clr;

		public HColorPoint loc(float x, float y) {
			this.x = x;
			this.y = y;
			return this;
		}

		public HColorPoint x(float f) {
			x = f;
			return this;
		}

		public float x() {
			return x;
		}

		public HColorPoint y(float f) {
			y = f;
			return this;
		}

		public float y() {
			return y;
		}

		public HColorPoint clr(int c) {
			clr = c;
			return this;
		}

		public int clr() {
			return clr;
		}

		/** See `HColorField.addPoint()` for what radius means. */
		public HColorPoint radius(float f) {
			radius = f;
			return this;
		}

		public float radius() {
			return radius;
		}
	}
}
