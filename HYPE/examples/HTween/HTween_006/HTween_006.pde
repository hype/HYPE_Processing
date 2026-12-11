import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HTween;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HRect          d1;
int            dSize = 140;
HPixelColorist colors;

int            marginOffset = 210;
PVector        v1 = new PVector(marginOffset, marginOffset);               // TL corner
PVector        v2 = new PVector(stageW-marginOffset, marginOffset);        // TR corner
PVector        v3 = new PVector(stageW-marginOffset, stageH-marginOffset); // BR corner
PVector        v4 = new PVector(marginOffset, stageH-marginOffset);        // BL corner

HTween         t1 = new HTween().ease(0.01).spring(0.9).points(v1, v2, v3, v4);
HOscillator    oscR = new HOscillator().range(-180, 180).speed(1).freq(2);
HOscillator    oscS = new HOscillator().range(0.2, 1).speed(0.5).freq(15);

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

	hint(DISABLE_DEPTH_TEST);

	colors = new HPixelColorist(pathToData + "color.jpg").size(stageW, stageH).fillOnly();

	d1 = new HRect(dSize);
	d1.rounding(14).stroke(#000000, 100).fill(#FF3300).anchor(70, -70).loc(marginOffset, marginOffset).rotation(45);
}

void draw() {
	t1.run();
	oscR.run();
	oscS.run();

	d1.loc( t1.cur1(), t1.cur2() ).rotation( oscR.cur() ).size(dSize).scale( oscS.cur() );

	colors.applyColor(d1);
	d1.draw(this.g);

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
