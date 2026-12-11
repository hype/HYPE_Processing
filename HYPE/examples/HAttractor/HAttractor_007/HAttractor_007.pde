import hype.*;
import hype.extended.behavior.HAttractor;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 576;
HBox[]      d = new HBox[numAssets];
HGridLayout layout = new HGridLayout().startX(36).startY(36).startZ(0).spacing(36, 36, 36).cols(24).rows(24);
HAttractor  attractor;
HAttractor.HAttractionForce force;
float       a = 0;
float       r = 0;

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

	attractor = new HAttractor(w, h, 140, 300).debugMode(true);
	force = attractor.getForce(0);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HBox();
		d[i].depth(14).width(14).height(14).noStroke().fill(#ECECEC).loc(pt.x, pt.y, pt.z);

		attractor.addTarget(d[i], 28, 0.7);
	}
}

void draw() {
	background(clrBg);

	lights();

	float x = w + cos( radians(a) ) * 280;
	float y = h + sin( radians(a) ) * 280;
	a += 1.0/1.4;
	force.loc(x, y, 140);

	attractor.run();

	push();
		translate(w, h);
		rotateY( radians(r) );
		translate(-w, -h);
		r += 0.4;

		for (int i = 0; i < numAssets; ++i) {
			d[i].draw(this.g);
		}

		visualizeHelper();
	pop();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	noFill();
	stroke(#FF0000);
	line(0, h, stageW, h);
	stroke(#00FF00);
	line(w, 0, w, stageH);
	stroke(#0000FF);
	line(w, h, -450, w, h, 450);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
