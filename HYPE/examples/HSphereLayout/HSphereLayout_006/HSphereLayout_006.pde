import hype.*;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 300;
HBox[]        d = new HBox[numAssets];
HSphereLayout layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(280)
	.useSpiral()    // spread the points along one spiral from pole to pole
	.numPoints(300) // how many points the spiral holds / match this to the number of objects
;

// phiModifier() is the secret sauce for the spiral
// it is the magic number that changes how tightly the spiral winds / try each of these in setup()

// layout.phiModifier(7.2);
// layout.phiModifier(1.2345);
// layout.phiModifier(3.0001);
// layout.phiModifier(0.805);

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
		d[i].size(14).noStroke().rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);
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
