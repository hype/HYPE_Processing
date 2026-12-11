import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HColorPool;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #000000;
String pathToData = "../data/";

// **************************************************

int           numAssets = 1000;
int           glowSize = 11;
HRect[]       d = new HRect[numAssets];
HRect[]       dGlow = new HRect[numAssets];
boolean[]     dActive = new boolean[numAssets];
HOscillator[] oscX = new HOscillator[numAssets];
HOscillator[] oscA = new HOscillator[numAssets];
HOscillator[] oscW = new HOscillator[numAssets];
HOscillator[] oscR = new HOscillator[numAssets];
HColorPool    colors = new HColorPool(#111111, #202020, #242424, #333333, #4D4D4D, #CCCCCC);
HTimer        timer = new HTimer().interval(50);
HText         t1;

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

	PFont type = createFont(pathToData + "DroidSerifBoldItalic.ttf", 280);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(7).noStroke().fill( colors.getColor() );
		d[i].size( (int)random(6, 14), (int)random(11, 17) ).loc( (int)random(stageW), (int)random(stageH) ).anchorAt(H.CENTER);

		dGlow[i] = new HRect();
		dGlow[i].rounding(12).noStroke().fill(#FFFFFF, 10).anchorAt(H.CENTER);

		oscX[i] = new HOscillator().relativeVal( d[i].x() ).range( -(int)random(7, 14), (int)random(7, 14) ).speed( random(0.005, 0.2) ).freq(10).currentStep(i);
		oscA[i] = new HOscillator().range(0, 255).speed( random(0.3, 0.9) ).freq(5).currentStep(i);
		oscW[i] = new HOscillator().range( -d[i].width(), d[i].width() ).speed( random(0.05, 0.2) ).freq(10).currentStep(i);
		oscR[i] = new HOscillator().range(-180, 180).speed( random(0.005, 0.05) ).freq(10).currentStep(i);
	}

	t1 = new HText("dust", 280, type);
	t1.fill(#ECECEC).anchorAt(H.CENTER).loc(w, h);
}

void draw() {
	background(clrBg);

	timer.run();
	if (timer.fired()) requestOne();

	for (int i = 0; i < numAssets; ++i) {
		if (!dActive[i]) continue;

		d[i].y( d[i].y() - random(0.35, 1.4) );

		if (d[i].y() < -56) {
			dActive[i] = false;
			continue;
		}

		oscX[i].run();
		oscA[i].run();
		oscW[i].run();
		oscR[i].run();
		d[i].x( oscX[i].cur() ).alpha( round(oscA[i].cur()) ).width( oscW[i].cur() ).rotation( oscR[i].cur() );

		dGlow[i].size( abs(d[i].width()) + glowSize, d[i].height() + glowSize ).anchorAt(H.CENTER).loc( d[i].x(), d[i].y() );
		dGlow[i].alpha( d[i].alpha() ).rotation( d[i].rotation() ).draw(this.g);

		d[i].draw(this.g);
	}

	t1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void requestOne() {
	for (int i = 0; i < numAssets; ++i) {
		if (!dActive[i]) {
			dActive[i] = true;
			d[i].alpha(0).loc( (int)random(stageW), (int)random(stageH) );
			return;
		}
	}
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	// strokeWeight(1);
	// stroke(#666666);
	// noFill();
	// line(0, h, stageW, h);
	// line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
