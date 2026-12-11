import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HRect          d1;
HOrbiter3D     orb1, orb2;
HCanvas        canvas;

HImage         clrSRC;
HPixelColorist clrHPC;
int            clrMin = 0;
int            clrMax = 200;
color[]        clr = new color[clrMax];
HRect          clrMarker;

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

	clrSRC = new HImage(pathToData + "color.png");
	clrSRC.size(stageW, 18).loc(0, 0);
	clrHPC = new HPixelColorist(clrSRC);

	clrMarker = new HRect(3, 14);
	clrMarker.noStroke().fill(#CCCCCC).loc(0, 20);

	for (int i = 0; i < clrMax; ++i) {
		float tempPos = (clrSRC.image().width / (float)clrMax) * i;
		clr[i] = clrHPC.getColor(tempPos, 0);
	}

	canvas = new HCanvas(P3D).autoClear(false).fade(1).clearDepth(true);

	d1 = new HRect(70);
	d1.rounding(6).noStroke().fill(#242424).anchorAt(H.CENTER).rotation(45);
	canvas.add(d1);

	orb1 = new HOrbiter3D(w, h, 0).zSpeed(-1.5).ySpeed(-0.2).radius(280);
	orb2 = new HOrbiter3D(w, h, 0).zSpeed(5).ySpeed(2).radius(105).parent(orb1);
}

void draw() {
	background(clrBg);

	clrSRC.draw(this.g);
	clrMarker.draw(this.g);

	orb2.run();
	d1.loc( orb2.x(), orb2.y(), orb2.z() );

	canvas.draw(this.g);

	d1.fill( clr[clrMin] );

	// update color position

	clrMin++;
	if (clrMin == clrMax) clrMin = 0;
	float tempPos = (clrSRC.width() / clrMax) * clrMin;
	clrMarker.loc(tempPos, 20);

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
