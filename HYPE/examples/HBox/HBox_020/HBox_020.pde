import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int            numAssets = 50;
HBox[]         d     = new HBox[numAssets];
HOscillator[]  oscRX = new HOscillator[numAssets];
HOscillator[]  oscRY = new HOscillator[numAssets];
HOscillator[]  oscRZ = new HOscillator[numAssets];
HOscillator[]  oscC  = new HOscillator[numAssets];
PImage[]       tex   = new PImage[6];

// COLOR

HImage         clrSRC;
HPixelColorist clrHPC;
int            clrMax = 200;
color[]        clr = new color[clrMax];
HRect[]        clrMarker = new HRect[numAssets];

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

	for (int i = 0; i < tex.length; ++i) {
		tex[i] = loadImage(pathToData + "tex_0" + (i+1) + ".png");
	}

	// a strip of colors stretched across the top of the stage / the colorist reads its pixels

	clrSRC = new HImage(pathToData + "color.png");
	clrSRC.size(stageW, 18).loc(0, 0);
	clrHPC = new HPixelColorist(clrSRC);

	// read 200 colors from the strip once, left to right / the boxes pick from this list

	for (int i = 0; i < clrMax; ++i) {
		float tempPos = (clrSRC.image().width / (float)clrMax) * i;
		clr[i] = clrHPC.getColor(tempPos, 0);
	}

	for (int i = 0; i < numAssets; ++i) {
		oscRX[i] = new HOscillator().range(-360, 360).speed(0.1).freq(1).currentStep(i);
		oscRY[i] = new HOscillator().range(-360, 360).speed(0.2).freq(1).currentStep(i);
		oscRZ[i] = new HOscillator().range(-360, 360).speed(0.3).freq(1).currentStep(i);

		// slides back and forth through the list of colors / every box starts a little further along
		oscC[i] = new HOscillator().range(0, clrMax-1).speed(1).freq(1).currentStep(i*2);

		// a small marker under the strip shows where each box reads its color
		clrMarker[i] = new HRect(3, 14);
		clrMarker[i].noStroke().fill(#CCCCCC).loc(0, 20);

		d[i] = new HBox();
		d[i].textureFront(tex[0]).textureBack(tex[1]).textureTop(tex[2]).textureBottom(tex[3]).textureLeft(tex[4]).textureRight(tex[5]);
		d[i].strokeWeight(2).stroke(#000000, 225).fill(#FFFFFF, 225).size(500).loc(w, h, -500);
	}
}

void draw() {
	background(clrBg);

	clrSRC.draw(this.g);

	for (int i = 0; i < numAssets; ++i) {
		oscC[i].run();

		// move the marker to the spot on the strip that the color comes from
		float tempPos = (clrSRC.width() / clrMax) * (int)oscC[i].cur();
		clrMarker[i].loc(tempPos, 20).draw(this.g);
	}

	// the strip and the markers are drawn before lights() / so the lights do not shade them

	lights();

	for (int i = 0; i < numAssets; ++i) {
		oscRX[i].run();
		oscRY[i].run();
		oscRZ[i].run();

		d[i].fill( clr[ (int)oscC[i].cur() ] ).rotationX( oscRX[i].cur() ).rotationY( oscRY[i].cur() ).rotationZ( oscRZ[i].cur() ).draw(this.g);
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
