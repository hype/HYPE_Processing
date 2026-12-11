import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 90;
HRect[]      d = new HRect[numAssets];
HNoiseLoop[] noiseLoop = new HNoiseLoop[numAssets];
HGridLayout  layout = new HGridLayout().startLoc(5, stageH/2).spacing(10, 0).cols(numAssets);
HColorPool   colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

		d[i] = new HRect(8);
		d[i].rounding(3).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).loc(pt.x, pt.y);

		noiseLoop[i] = new HNoiseLoop()
			.relativeVal(h)
			.range(-250, 250)
			.noiseDetail(0.03)     // how bumpy the noise is / smaller = smoother, bigger = more jagged / the default is 0.005
			// .noiseDetailX(0.02) // or set the detail for x and y separately
			// .noiseDetailY(0.002)
			.currentStep(i)
		;
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		noiseLoop[i].run();
		d[i].y( noiseLoop[i].cur() ).draw(this.g);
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
