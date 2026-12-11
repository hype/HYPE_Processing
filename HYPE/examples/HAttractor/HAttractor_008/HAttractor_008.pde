import hype.*;
import hype.extended.behavior.HAttractor;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         gridX       = 15;
int         gridY       = 15;
int         gridZ       = 15;
int         gridSpacing = 40;
int         gridStartX  = (stageW - ((gridX-1) * gridSpacing)) / 2;
int         gridStartY  = (stageH - ((gridY-1) * gridSpacing)) / 2;
int         gridStartZ  = -((gridZ-1) * gridSpacing) / 2;
int         gridEndX    = gridStartX + ((gridX-1) * gridSpacing);
int         gridEndY    = gridStartY + ((gridY-1) * gridSpacing);
int         gridEndZ    = gridStartZ + ((gridZ-1) * gridSpacing);
int         numAssets   = gridX * gridY * gridZ;
HGridLayout layout      = new HGridLayout().startX(gridStartX).startY(gridStartY).startZ(gridStartZ).spacing(gridSpacing, gridSpacing, gridSpacing).cols(gridX).rows(gridY);

HBox[]      d = new HBox[numAssets];

// **************************************************

HAttractor  attractor;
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

	attractor = new HAttractor().repelMode().debugMode(true);

	attractor.addForce(gridStartX, gridStartY, gridStartZ, 250);
	attractor.addForce(gridEndX, gridStartY, gridStartZ, 250);
	attractor.addForce(gridStartX, gridEndY, gridStartZ, 250);
	attractor.addForce(gridEndX, gridEndY, gridStartZ, 250);

	attractor.addForce(gridStartX, gridStartY, gridEndZ, 250);
	attractor.addForce(gridEndX, gridStartY, gridEndZ, 250);
	attractor.addForce(gridStartX, gridEndY, gridEndZ, 250);
	attractor.addForce(gridEndX, gridEndY, gridEndZ, 250);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HBox();
		d[i].depth(7).width(7).height(7).noStroke().fill(#ECECEC).loc(pt.x, pt.y, pt.z);

		attractor.addTarget(d[i], 28, 0.7);
	}
}

void draw() {
	background(clrBg);

	lights();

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
