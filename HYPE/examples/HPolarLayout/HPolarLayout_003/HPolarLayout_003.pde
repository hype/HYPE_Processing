import hype.*;
import hype.extended.layout.HPolarLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 300;
HRect[]      d = new HRect[numAssets];
int          dSize = 14;
HPolarLayout layout = new HPolarLayout().length(1.4).angleStepDeg(11.459).startLoc(stageW/2, stageH/2).scale(0.005);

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

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(dSize);
		// getScale() = the scale that goes with the point we just got / it grows with the distance from the center
		d[i].rounding(4).noStroke().fill(#ECECEC).anchorAt(H.CENTER).size( dSize * layout.getScale() ).loc(pt.x, pt.y);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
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
