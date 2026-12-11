import hype.*;
import hype.extended.behavior.HAttractor;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 576;
HRect[]     d = new HRect[numAssets];
HGridLayout layout = new HGridLayout().startX(36).startY(36).spacing(36, 36).cols(24);
HAttractor  attractor;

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

	attractor = new HAttractor().debugMode(true);
	attractor.addForce(w - 216, h - 216, 170);
	attractor.addForce(w + 216, h - 216, 170);
	attractor.addForce(w + 216, h + 216, 170);
	attractor.addForce(w - 216, h + 216, 170);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(35);
		d[i].rounding(6).noStroke().fill(#ECECEC).anchorAt(H.CENTER).loc(pt.x, pt.y);

		attractor.addTarget(d[i], 14, 0.14);
	}
}

void draw() {
	background(clrBg);

	attractor.run();

	for (int i = 0; i < numAssets; ++i) {
		d[i].draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#FF3300);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
