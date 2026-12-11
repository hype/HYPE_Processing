import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HTimer;
import hype.extended.colorist.HPixelColorist;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #000000;
String pathToData = "../data/";

// **************************************************

int            numAssets = 1000;
HRect[]        d = new HRect[numAssets];
boolean[]      dActive = new boolean[numAssets];
HOscillator[]  oscX = new HOscillator[numAssets];
HOscillator[]  oscA = new HOscillator[numAssets];
HOscillator[]  oscW = new HOscillator[numAssets];
HOscillator[]  oscR = new HOscillator[numAssets];
HOscillator[]  oscZ = new HOscillator[numAssets];
HPixelColorist colors;
HTimer         timer = new HTimer().interval(50);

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

	colors = new HPixelColorist(pathToData + "gradient.jpg").size(stageW, stageH);

	for (int i = 0; i < numAssets; ++i) {
		d[i] = new HRect();
		d[i].rounding(14).noStroke().size( (int)random(56, 112), (int)random(84, 112) ).loc( (int)random(stageW), (int)random(stageH) ).anchorAt(H.CENTER);

		oscX[i] = new HOscillator().relativeVal( d[i].x() ).range( -(int)random(7, 14), (int)random(7, 14) ).speed( random(0.005, 0.2) ).freq(10).currentStep(i);
		oscA[i] = new HOscillator().range(50, 255).speed( random(0.3, 0.9) ).freq(5).currentStep(i);
		oscW[i] = new HOscillator().range( -d[i].width(), d[i].width() ).speed( random(0.05, 0.2) ).freq(10).currentStep(i);
		oscR[i] = new HOscillator().range(-180, 180).speed( random(0.005, 0.05) ).freq(10).currentStep(i);
		oscZ[i] = new HOscillator().range(-560, 560).speed( random(0.005, 0.01) ).freq(15).currentStep(i*5);
	}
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
		oscZ[i].run();
		d[i].x( oscX[i].cur() ).z( oscZ[i].cur() ).alpha( round(oscA[i].cur()) ).width( oscW[i].cur() ).rotation( oscR[i].cur() );

		d[i].fill( colors.getColor(d[i].x(), d[i].y()) );

		if (d[i].z() > -14 && d[i].z() < 14) d[i].fill(#FFFFCC); // if the z axis hits this range, change fill to light yellow

		d[i].draw(this.g);
	}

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
