import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HHexLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int        numAssets = 1027; // 1027 = the center, plus 18 full rings / more than fits on the stage
HPath[]    d = new HPath[numAssets];
HHexLayout layout = new HHexLayout().spacing(22).startLoc(stageW/2, stageH/2);
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

		int   ranEdges = round(random(5, 10));
		float ranDepth = random(0.25, 0.75);

		d[i] = new HPath();
		d[i].star(ranEdges, ranDepth, -90).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).size(38).loc(pt.x, pt.y);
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
