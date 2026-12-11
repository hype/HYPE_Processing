import hype.*;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int           numAssets = 100;
HBox[]        d = new HBox[numAssets];

HSphereLayout layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(280)
	.ignorePoles() // leave the top and bottom of the sphere empty / objects bunch up there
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

		d[i] = new HBox();
		d[i].size(14).noStroke().loc(pt.x, pt.y, pt.z);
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
