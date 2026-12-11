import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.behavior.HProximity;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HRect      d1, d2;
int        dSize = 70;
HFollow    follow;
HProximity proximity = new HProximity().spring(0.95).ease(0.4).min(0.25).max(1.5).radius(350);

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

	d1 = new HRect(dSize);
	d1.noStroke().fill(#FF3300).loc(w, h).rotate(45).anchorAt(H.CENTER);

	d2 = new HRect(14);
	d2.noStroke().fill(#00FF00).loc(w, h).rotate(45).anchorAt(H.CENTER);

	follow = new HFollow().loc(w, h);
}

void draw() {
	background(clrBg);

	follow.run();
	d1.loc( follow.x(), follow.y() );

	proximity.run( d1.x(), d1.y(), d2.x(), d2.y() );
	d1.size(dSize).scale( proximity.cur() ).anchorAt(H.CENTER);

	d1.draw(this.g);
	d2.draw(this.g);

	//outline to show area of proximity

	ellipseMode(CENTER);
	strokeWeight(1);
	stroke(#4D4D4D);
	noFill();
	ellipse(w, h, 700, 700);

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
