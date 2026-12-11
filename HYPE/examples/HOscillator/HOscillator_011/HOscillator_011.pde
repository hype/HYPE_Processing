import hype.*;
import hype.extended.behavior.HOscillator;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numGroups = 9;
int           numStars = 9;
int           numAssets = numGroups * numStars;
HPath[]       d = new HPath[numAssets];
HOscillator[] oscR = new HOscillator[numAssets];
HColorPool    colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
int           starScale = 280;
int           starOffset = 28;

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

	for (int i = 0; i < numGroups; ++i) {
		int   ranEdges = round( random(5, 10) );
		float ranDepth = random(0.2, 0.6);

		int row = i / 3;
		int col = i % 3;

		for (int j = 0; j < numStars; ++j) {
			int k = (i * numStars) + j;

			d[k] = new HPath();
			d[k].star(ranEdges, ranDepth).size(starScale).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).loc( (col * 280) + 170, (row * 280) + 170 );

			oscR[k] = new HOscillator().range(-20, 20).speed(0.4).freq(8).currentStep(j);

			starScale -= starOffset;
		}

		starScale = 280;
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		oscR[i].run();
		d[i].rotation( oscR[i].cur() ).draw(this.g);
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
