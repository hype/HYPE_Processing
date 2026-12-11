import hype.*;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #000000;
String pathToData = "../data/";

// **************************************************

PImage i1, i2;
HImage d1, d2, d3;       // the three large images
HImage d4, d5, d6;       // the three small images
HText  d7, d8, d9, d10;  // the labels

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

	i1 = loadImage(pathToData + "sintra.jpg");
	i2 = loadImage(pathToData + "bg.jpg");

	// three images, each a quarter of the stage / the bottom right quarter is left open for the small ones

	d1 = new HImage(i1).size(w).loc(0, 0);
	d2 = d1.createCopy().loc(w, 0);
	d3 = d1.createCopy().loc(0, h);

	d4 = d1.createCopy().size(w/2).loc(w, h);
	d5 = d4.createCopy().loc(w+(w/2), h);
	d6 = d4.createCopy().loc(w, h+(h/2));

	// an image is tinted with tint() / fill() does exactly the same thing to an HImage
	// both take: (color) / (r, g, b) / (color, alpha) / (r, g, b, alpha)

	d1.tint(0, 255, 255);  // top left / cyan / using tint()
	d2.fill(255, 0, 255);  // top right / magenta / using fill()
	d3.fill(#FFFF00);      // bottom left / yellow

	d4.fill(#00FFFF, 200); // bottom right / cyan and alpha / the background image shows through
	d5.fill(#00FFFF, 150);
	d6.fill(#00FFFF, 100);

	d7  = new HText("Cyan Tint").anchorAt(H.CENTER_X).fill(#FFFFFF).loc(w/2, 14);
	d8  = d7.createCopy().text("Magenta Tint").move(w, 0);
	d9  = d7.createCopy().text("Yellow Tint").move(0, h);
	d10 = d7.createCopy().text("Cyan + Alpha Tint").move(w, h);

	// nothing moves, so draw() only has to run once
	noLoop();
}

void draw() {
	background(clrBg);

	// a background image / stretched to the size of the stage

	image(i2, 0, 0, stageW, stageH);

	d1.draw(this.g);
	d2.draw(this.g);
	d3.draw(this.g);

	d4.draw(this.g);
	d5.draw(this.g);
	d6.draw(this.g);

	d7.draw(this.g);
	d8.draw(this.g);
	d9.draw(this.g);
	d10.draw(this.g);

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
