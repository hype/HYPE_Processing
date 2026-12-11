import hype.*;
import hype.extended.behavior.HOrbiter;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numRings = 8;
int        numAssets = 216;                     // 6 + 12 + 18 ... + 48 / each ring holds 6 more than the ring inside it
HRect[]    d = new HRect[numAssets];
HOrbiter[] orb = new HOrbiter[numAssets];
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	int i = 0;                                  // counts the objects as the rings fill up

	for (int r = 0; r < numRings; ++r) {
		int   ringCount = 6 * (r+1);            // how many objects on this ring
		float ringSpeed = 1.6 / (r+1);          // the further out, the slower
		color ringColor = colors.getColor();    // one color for the whole ring

		if (r % 2 == 1) ringSpeed = -ringSpeed; // every second ring travels the other way round

		for (int j = 0; j < ringCount; ++j) {
			d[i] = new HRect(26, 8);
			d[i].rounding(4).noStroke().fill(ringColor).anchorAt(H.CENTER);

			orb[i] = new HOrbiter(w, h).radius( 50 * (r+1) ).speed(ringSpeed).startAngle( j * (360.0/ringCount) );

			++i;
		}
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		orb[i].run();

		// currentAngle() = where on the circle the point is, in degrees
		// + 90 turns each bar to lie along its ring / without it, the bars point at the center

		d[i].loc( orb[i].x(), orb[i].y() ).rotation( orb[i].currentAngle() + 90 ).draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
