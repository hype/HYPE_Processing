import hype.*;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// this sphere holds 100 points, and we ask it for 200
// when a sphere is full it starts again one step further out / the default is to grow the radius by itself, 140 becomes 280
// HYPE prints a warning in the console when this happens / that is expected here
// try each of the commented lines to change what a full sphere does

int           numAssets = 200;
HBox[]        d = new HBox[numAssets];
HSphereLayout layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(140)
	.ignorePoles()
	.offsetRows(true)
	// .extendRadius(70)                // grow the radius by 70 each time
	// .extendNegativeRadius(70)        // shrink the radius by 70 each time
	// .extendX()                       // move the center of the sphere to the right, by 2x the radius
	// .extendNegativeX()               // move the center to the left
	// .extendY()                       // move the center down
	// .extendNegativeY()               // move the center up
	// .extendZ()                       // move the center forward
	// .extendNegativeZ()               // move the center backward
;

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
		PVector ax = layout.getRotationAxis();

		d[i] = new HBox();
		d[i].size(14).depth(70).noStroke().rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);

		if (i > 99) d[i].fill(#FF3300); // orange fill on the second 100 objects / the ones placed after the sphere was full
	}
}

void draw() {
	background(clrBg);

	push();
		if (mousePressed) {
			translate(w, h);
			rotateX( map(mouseY, 0, stageH, -PI, PI) );
			rotateY( map(mouseX, 0, stageW, -PI, PI) );
			translate(-w, -h);
		}

		lights();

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
