import hype.*;
import hype.extended.behavior.HAttractor;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int gridX = 33;
int gridY = gridX;

int gridSpacing = 25;

int gridStartX = -(gridSpacing * (gridX-1))/2;
int gridStartY = -(gridSpacing * (gridY-1))/2;

int numAssets = gridX * gridY;

HRect[] d = new HRect[numAssets];

HGridLayout layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacing, gridSpacing).cols(gridX);

// **************************************************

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

	attractor.repelMode();
	attractor.addForce(w - (8 * gridSpacing), h, 210);

	attractor.attractMode();
	attractor.addForce(w + (8 * gridSpacing), h, 210);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(gridSpacing-1);
		d[i].rounding(6).noStroke().fill(#ECECEC).anchorAt(H.CENTER).loc(w-pt.x, h-pt.y);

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
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
