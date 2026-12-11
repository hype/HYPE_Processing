import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HShapeLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HPath        hitShape;
int          numAssets = 300;
HRect[]      d = new HRect[numAssets];
HShapeLayout layout;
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

	hitShape = new HPath();
	hitShape.star(5, 0.5, -90).noStroke().fill(#237D26).anchorAt(H.CENTER).size(560).loc(w, h);

	layout = new HShapeLayout().target(hitShape);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect();
		d[i].rounding(7).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).size( 7+((int)random(5)*7) ).rotation(45).loc(pt.x, pt.y);
		if ( !layout.hasPoint() ) d[i].visibility(false);
	}
}

void draw() {
	background(clrBg);

	hitShape.draw(this.g);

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
