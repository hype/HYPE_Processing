// The content and look of this site. Everything after "window.SITE =" is plain JSON.
//   root     folder the image paths are relative to (from index.html)
//   debug    true: no images are loaded, every image square stays its random blankSquares colour (to check the grid and the colours); false: the normal site
//   spacing  the space between squares, in px
//   about    the block at the top of the menu, above the first name
//              title         the big word
//              lines         one paragraph each; plain HTML, so <a href="...">a link</a> works; a line of "-" draws a short rule
//              typeface / titleSize / typeSize / lineSpacing   its type, in px
//              its colours are colors.aboutTitle / aboutText / aboutLink
//   menu     the type of the names in the menu on the right
//              typeface      any CSS font list; the first one the visitor has is used
//              typeWeight    "normal", "bold", or a number from 100 to 900
//              typeSize      in px
//              lineSpacing   in px, from one name to the next (if the window is too short for all the names, both ease down together)
//              paddingLeft   in px, from the left edge of the menu to the names; bigger moves the type right
//   colors   every colour on the page; any CSS colour works ("#FF3300", "rgb(...)", "black")
//              background            the page, and the lines between squares
//              blankSquares          every image square picks one of these at random and shows it until its image has loaded; empty cells keep theirs
//              titleBackground / titleText / titleCount     title squares: square, set name, "examples 8"
//              aboutTitle / aboutText / aboutLink           the about block: the big word, its text and rules, its links
//              aboutMeta / aboutDownload / aboutDownloadHover   the about block: the version and testing lines, the "Download HYPE.zip" link and its hover
//              menuBackground / menuText / menuTextHover    the menu on the right
//              menuActiveBackground / menuActiveText        the current name in the menu
//              viewerBackground / viewerCaption             an opened image
//   sets     one per menu name, in menu / wall order
//   entries  one per image: a name (shown when the image is opened) and the image file
// To add work: add an entry to a set, or add a whole new set. Save, reload the page.
window.SITE = {
  "root": "images/",
  "debug": false,
  "spacing": 3,
  "about": {
    "title": "Hype",
    "lines": [
      "-",
      "<a href=\"https://github.com/hype/HYPE_Processing\">github.com / HYPE</a>",
      "-",
      "HYPE_processing, is a collection of classes that performs heavy lifting tasks while using a minimal amount of code writing.",
      "-",
      "<span class=\"meta\">v2.1.0 / updated Dec 11, 2026<br>Tested: Processing 4.5.2<br>Linux, macOS and Windows<br>No dependencies<br><br><a class=\"download\" href=\"https://github.com/hype/HYPE_Processing/releases/latest/download/HYPE.zip\">Download HYPE.zip</a></span>",
      "-"
    ],
    "typeface": "\"Droid Serif\", Georgia, \"Times New Roman\", serif",
    "titleSize": 42,
    "typeSize": 14,
    "lineSpacing": 17
  },
  "menu": {
    "typeface": "Helvetica, Arial, sans-serif",
    "typeWeight": "normal",
    "typeSize": 11,
    "lineSpacing": 18,
    "paddingLeft": 10
  },
  "colors": {
    "background": "#ECECEC",
    "blankSquares": [ "#00616f", "#0095a8", "#237d26", "#40a629", "#80c41c", "#cce70b", "#ed1b6a", "#ff6600", "#ff9900", "#ffcc00", "#ffff00" ],
    "titleBackground": "#FF3300",
    "titleText": "#ECECEC",
    "titleCount": "#242424",
    "aboutTitle": "#FF3300",
    "aboutText": "#FFFFFF",
    "aboutLink": "#FFFFFF",
    "aboutMeta": "#999999",
    "aboutDownload": "#FF3300",
    "aboutDownloadHover": "#80C41C",
    "menuBackground": "#111111",
    "menuText": "#999999",
    "menuTextHover": "#FFFFFF",
    "menuActiveBackground": "#FF3300",
    "menuActiveText": "#FFFFFF",
    "viewerBackground": "rgba(14,14,14,0.95)",
    "viewerCaption": "#DDDDDD"
  },
  "sets": [
    {
      "name": "HAttractor",
      "entries": [
        { "name": "HAttractor_001", "image": "HAttractor/HAttractor_001/HAttractor_001_frame380.png" },
        { "name": "HAttractor_002", "image": "HAttractor/HAttractor_002/HAttractor_002_frame380.png" },
        { "name": "HAttractor_003", "image": "HAttractor/HAttractor_003/HAttractor_003_frame380.png" },
        { "name": "HAttractor_004", "image": "HAttractor/HAttractor_004/HAttractor_004_frame340.png" },
        { "name": "HAttractor_005", "image": "HAttractor/HAttractor_005/HAttractor_005_frame220.png" },
        { "name": "HAttractor_006", "image": "HAttractor/HAttractor_006/HAttractor_006_frame140.png" },
        { "name": "HAttractor_007", "image": "HAttractor/HAttractor_007/HAttractor_007_frame380.png" },
        { "name": "HAttractor_008", "image": "HAttractor/HAttractor_008/HAttractor_008_frame340.png" }
      ]
    },
    {
      "name": "HBox",
      "entries": [
        { "name": "HBox_001", "image": "HBox/HBox_001/HBox_001_frame20.png" },
        { "name": "HBox_002", "image": "HBox/HBox_002/HBox_002_frame20.png" },
        { "name": "HBox_003", "image": "HBox/HBox_003/HBox_003_frame20.png" },
        { "name": "HBox_004", "image": "HBox/HBox_004/HBox_004_frame20.png" },
        { "name": "HBox_005", "image": "HBox/HBox_005/HBox_005_frame20.png" },
        { "name": "HBox_006", "image": "HBox/HBox_006/HBox_006_frame20.png" },
        { "name": "HBox_007", "image": "HBox/HBox_007/HBox_007_frame140.png" },
        { "name": "HBox_008", "image": "HBox/HBox_008/HBox_008_frame300.png" },
        { "name": "HBox_009", "image": "HBox/HBox_009/HBox_009_frame300.png" },
        { "name": "HBox_010", "image": "HBox/HBox_010/HBox_010_frame20.png" },
        { "name": "HBox_011", "image": "HBox/HBox_011/HBox_011_frame1.png" },
        { "name": "HBox_012", "image": "HBox/HBox_012/HBox_012_frame20.png" },
        { "name": "HBox_013", "image": "HBox/HBox_013/HBox_013_frame20.png" },
        { "name": "HBox_014", "image": "HBox/HBox_014/HBox_014_frame20.png" },
        { "name": "HBox_015", "image": "HBox/HBox_015/HBox_015_frame300.png" },
        { "name": "HBox_016", "image": "HBox/HBox_016/HBox_016_frame140.png" },
        { "name": "HBox_017", "image": "HBox/HBox_017/HBox_017_frame220.png" },
        { "name": "HBox_018", "image": "HBox/HBox_018/HBox_018_frame180.png" },
        { "name": "HBox_019", "image": "HBox/HBox_019/HBox_019_frame220.png" },
        { "name": "HBox_020", "image": "HBox/HBox_020/HBox_020_frame100.png" },
        { "name": "HBox_021", "image": "HBox/HBox_021/HBox_021_frame100.png" }
      ]
    },
    {
      "name": "HCanvas",
      "entries": [
        { "name": "HCanvas_001", "image": "HCanvas/HCanvas_001/HCanvas_001_frame220.png" },
        { "name": "HCanvas_002", "image": "HCanvas/HCanvas_002/HCanvas_002_frame140.png" },
        { "name": "HCanvas_003", "image": "HCanvas/HCanvas_003/HCanvas_003_frame300.png" },
        { "name": "HCanvas_004", "image": "HCanvas/HCanvas_004/HCanvas_004_frame380.png" }
      ]
    },
    {
      "name": "HCircleLayout",
      "entries": [
        { "name": "HCircleLayout_001", "image": "HCircleLayout/HCircleLayout_001/HCircleLayout_001_frame20.png" },
        { "name": "HCircleLayout_002", "image": "HCircleLayout/HCircleLayout_002/HCircleLayout_002_frame20.png" },
        { "name": "HCircleLayout_003", "image": "HCircleLayout/HCircleLayout_003/HCircleLayout_003_frame20.png" },
        { "name": "HCircleLayout_004", "image": "HCircleLayout/HCircleLayout_004/HCircleLayout_004_frame20.png" },
        { "name": "HCircleLayout_005", "image": "HCircleLayout/HCircleLayout_005/HCircleLayout_005_frame20.png" },
        { "name": "HCircleLayout_006", "image": "HCircleLayout/HCircleLayout_006/HCircleLayout_006_frame20.png" },
        { "name": "HCircleLayout_007", "image": "HCircleLayout/HCircleLayout_007/HCircleLayout_007_frame20.png" }
      ]
    },
    {
      "name": "HColorField",
      "entries": [
        { "name": "HColorField_001", "image": "HColorField/HColorField_001/HColorField_001_frame1.png" },
        { "name": "HColorField_002", "image": "HColorField/HColorField_002/HColorField_002_frame260.png" },
        { "name": "HColorField_003", "image": "HColorField/HColorField_003/HColorField_003_frame220.png" },
        { "name": "HColorField_004", "image": "HColorField/HColorField_004/HColorField_004_frame20.png" },
        { "name": "HColorField_005", "image": "HColorField/HColorField_005/HColorField_005_frame20.png" }
      ]
    },
    {
      "name": "HColorLightness",
      "entries": [
        { "name": "HColorLightness_001", "image": "HColorLightness/HColorLightness_001/HColorLightness_001_frame20.png" },
        { "name": "HColorLightness_002", "image": "HColorLightness/HColorLightness_002/HColorLightness_002_frame20.png" },
        { "name": "HColorLightness_003", "image": "HColorLightness/HColorLightness_003/HColorLightness_003_frame20.png" },
        { "name": "HColorLightness_004", "image": "HColorLightness/HColorLightness_004/HColorLightness_004_frame380.png" }
      ]
    },
    {
      "name": "HColorPool",
      "entries": [
        { "name": "HColorPool_001", "image": "HColorPool/HColorPool_001/HColorPool_001_frame20.png" },
        { "name": "HColorPool_002", "image": "HColorPool/HColorPool_002/HColorPool_002_frame340.png" },
        { "name": "HColorPool_003", "image": "HColorPool/HColorPool_003/HColorPool_003_frame340.png" },
        { "name": "HColorPool_004", "image": "HColorPool/HColorPool_004/HColorPool_004_frame20.png" },
        { "name": "HColorPool_005", "image": "HColorPool/HColorPool_005/HColorPool_005_frame20.png" }
      ]
    },
    {
      "name": "HColorTransform",
      "entries": [
        { "name": "HColorTransform_001", "image": "HColorTransform/HColorTransform_001/HColorTransform_001_frame1.png" },
        { "name": "HColorTransform_002", "image": "HColorTransform/HColorTransform_002/HColorTransform_002_frame1.png" }
      ]
    },
    {
      "name": "HCylinder",
      "entries": [
        { "name": "HCylinder_001", "image": "HCylinder/HCylinder_001/HCylinder_001_frame20.png" },
        { "name": "HCylinder_002", "image": "HCylinder/HCylinder_002/HCylinder_002_frame180.png" },
        { "name": "HCylinder_003", "image": "HCylinder/HCylinder_003/HCylinder_003_frame340.png" },
        { "name": "HCylinder_004", "image": "HCylinder/HCylinder_004/HCylinder_004_frame20.png" },
        { "name": "HCylinder_005", "image": "HCylinder/HCylinder_005/HCylinder_005_frame20.png" },
        { "name": "HCylinder_006", "image": "HCylinder/HCylinder_006/HCylinder_006_frame20.png" },
        { "name": "HCylinder_007", "image": "HCylinder/HCylinder_007/HCylinder_007_frame380.png" },
        { "name": "HCylinder_008", "image": "HCylinder/HCylinder_008/HCylinder_008_frame20.png" },
        { "name": "HCylinder_009", "image": "HCylinder/HCylinder_009/HCylinder_009_frame20.png" },
        { "name": "HCylinder_010", "image": "HCylinder/HCylinder_010/HCylinder_010_frame380.png" },
        { "name": "HCylinder_011", "image": "HCylinder/HCylinder_011/HCylinder_011_frame380.png" }
      ]
    },
    {
      "name": "HEllipse",
      "entries": [
        { "name": "HEllipse_001", "image": "HEllipse/HEllipse_001/HEllipse_001_frame20.png" },
        { "name": "HEllipse_002", "image": "HEllipse/HEllipse_002/HEllipse_002_frame20.png" },
        { "name": "HEllipse_003", "image": "HEllipse/HEllipse_003/HEllipse_003_frame60.png" },
        { "name": "HEllipse_004", "image": "HEllipse/HEllipse_004/HEllipse_004_frame20.png" },
        { "name": "HEllipse_005", "image": "HEllipse/HEllipse_005/HEllipse_005_frame140.png" },
        { "name": "HEllipse_006", "image": "HEllipse/HEllipse_006/HEllipse_006_frame380.png" },
        { "name": "HEllipse_007", "image": "HEllipse/HEllipse_007/HEllipse_007_frame140.png" }
      ]
    },
    {
      "name": "HFollow",
      "entries": [
        { "name": "HFollow_001", "image": "HFollow/HFollow_001/HFollow_001_frame20.png" },
        { "name": "HFollow_002", "image": "HFollow/HFollow_002/HFollow_002_frame300.png" },
        { "name": "HFollow_003", "image": "HFollow/HFollow_003/HFollow_003_frame300.png" },
        { "name": "HFollow_004", "image": "HFollow/HFollow_004/HFollow_004_frame260.png" },
        { "name": "HFollow_005", "image": "HFollow/HFollow_005/HFollow_005_frame300.png" },
        { "name": "HFollow_006", "image": "HFollow/HFollow_006/HFollow_006_frame100.png" },
        { "name": "HFollow_007", "image": "HFollow/HFollow_007/HFollow_007_frame340.png" },
        { "name": "HFollow_008", "image": "HFollow/HFollow_008/HFollow_008_frame380.png" }
      ]
    },
    {
      "name": "HGridLayout",
      "entries": [
        { "name": "HGridLayout_001", "image": "HGridLayout/HGridLayout_001/HGridLayout_001_frame20.png" },
        { "name": "HGridLayout_002", "image": "HGridLayout/HGridLayout_002/HGridLayout_002_frame20.png" },
        { "name": "HGridLayout_003", "image": "HGridLayout/HGridLayout_003/HGridLayout_003_frame20.png" },
        { "name": "HGridLayout_004", "image": "HGridLayout/HGridLayout_004/HGridLayout_004_frame20.png" },
        { "name": "HGridLayout_005", "image": "HGridLayout/HGridLayout_005/HGridLayout_005_frame380.png" },
        { "name": "HGridLayout_006", "image": "HGridLayout/HGridLayout_006/HGridLayout_006_frame1.png" },
        { "name": "HGridLayout_007", "image": "HGridLayout/HGridLayout_007/HGridLayout_007_frame1.png" }
      ]
    },
    {
      "name": "HGroupColorPool",
      "entries": [
        { "name": "HGroupColorPool_001", "image": "HGroupColorPool/HGroupColorPool_001/HGroupColorPool_001_frame20.png" }
      ]
    },
    {
      "name": "HHexLayout",
      "entries": [
        { "name": "HHexLayout_001", "image": "HHexLayout/HHexLayout_001/HHexLayout_001_frame20.png" },
        { "name": "HHexLayout_002", "image": "HHexLayout/HHexLayout_002/HHexLayout_002_frame20.png" },
        { "name": "HHexLayout_003", "image": "HHexLayout/HHexLayout_003/HHexLayout_003_frame20.png" },
        { "name": "HHexLayout_004", "image": "HHexLayout/HHexLayout_004/HHexLayout_004_frame20.png" },
        { "name": "HHexLayout_005", "image": "HHexLayout/HHexLayout_005/HHexLayout_005_frame20.png" },
        { "name": "HHexLayout_006", "image": "HHexLayout/HHexLayout_006/HHexLayout_006_frame20.png" },
        { "name": "HHexLayout_007", "image": "HHexLayout/HHexLayout_007/HHexLayout_007_frame20.png" },
        { "name": "HHexLayout_008", "image": "HHexLayout/HHexLayout_008/HHexLayout_008_frame20.png" },
        { "name": "HHexLayout_009", "image": "HHexLayout/HHexLayout_009/HHexLayout_009_frame20.png" }
      ]
    },
    {
      "name": "HIcosahedron",
      "entries": [
        { "name": "HIcosahedron_001", "image": "HIcosahedron/HIcosahedron_001/HIcosahedron_001_frame100.png" }
      ]
    },
    {
      "name": "HImage",
      "entries": [
        { "name": "HImage_001", "image": "HImage/HImage_001/HImage_001_frame20.png" },
        { "name": "HImage_002", "image": "HImage/HImage_002/HImage_002_frame20.png" },
        { "name": "HImage_003", "image": "HImage/HImage_003/HImage_003_frame20.png" },
        { "name": "HImage_004", "image": "HImage/HImage_004/HImage_004_frame1.png" }
      ]
    },
    {
      "name": "HMagneticField",
      "entries": [
        { "name": "HMagneticField_001", "image": "HMagneticField/HMagneticField_001/HMagneticField_001_frame20.png" },
        { "name": "HMagneticField_002", "image": "HMagneticField/HMagneticField_002/HMagneticField_002_frame20.png" },
        { "name": "HMagneticField_003", "image": "HMagneticField/HMagneticField_003/HMagneticField_003_frame220.png" },
        { "name": "HMagneticField_004", "image": "HMagneticField/HMagneticField_004/HMagneticField_004_frame220.png" },
        { "name": "HMagneticField_005", "image": "HMagneticField/HMagneticField_005/HMagneticField_005_frame220.png" },
        { "name": "HMagneticField_006", "image": "HMagneticField/HMagneticField_006/HMagneticField_006_frame1.png" },
        { "name": "HMagneticField_007", "image": "HMagneticField/HMagneticField_007/HMagneticField_007_frame100.png" },
        { "name": "HMagneticField_008", "image": "HMagneticField/HMagneticField_008/HMagneticField_008_frame300.png" },
        { "name": "HMagneticField_009", "image": "HMagneticField/HMagneticField_009/HMagneticField_009_frame220.png" },
        { "name": "HMagneticField_010", "image": "HMagneticField/HMagneticField_010/HMagneticField_010_frame380.png" }
      ]
    },
    {
      "name": "HNoiseLoop",
      "entries": [
        { "name": "HNoiseLoop_001", "image": "HNoiseLoop/HNoiseLoop_001/HNoiseLoop_001_frame20.png" },
        { "name": "HNoiseLoop_002", "image": "HNoiseLoop/HNoiseLoop_002/HNoiseLoop_002_frame140.png" },
        { "name": "HNoiseLoop_003", "image": "HNoiseLoop/HNoiseLoop_003/HNoiseLoop_003_frame380.png" },
        { "name": "HNoiseLoop_004", "image": "HNoiseLoop/HNoiseLoop_004/HNoiseLoop_004_frame380.png" },
        { "name": "HNoiseLoop_005", "image": "HNoiseLoop/HNoiseLoop_005/HNoiseLoop_005_frame380.png" },
        { "name": "HNoiseLoop_006", "image": "HNoiseLoop/HNoiseLoop_006/HNoiseLoop_006_frame380.png" },
        { "name": "HNoiseLoop_007", "image": "HNoiseLoop/HNoiseLoop_007/HNoiseLoop_007_frame380.png" },
        { "name": "HNoiseLoop_008", "image": "HNoiseLoop/HNoiseLoop_008/HNoiseLoop_008_frame380.png" },
        { "name": "HNoiseLoop_009", "image": "HNoiseLoop/HNoiseLoop_009/HNoiseLoop_009_frame380.png" },
        { "name": "HNoiseLoop_010", "image": "HNoiseLoop/HNoiseLoop_010/HNoiseLoop_010_frame380.png" },
        { "name": "HNoiseLoop_011", "image": "HNoiseLoop/HNoiseLoop_011/HNoiseLoop_011_frame20.png" },
        { "name": "HNoiseLoop_012", "image": "HNoiseLoop/HNoiseLoop_012/HNoiseLoop_012_frame20.png" },
        { "name": "HNoiseLoop_013", "image": "HNoiseLoop/HNoiseLoop_013/HNoiseLoop_013_frame20.png" },
        { "name": "HNoiseLoop_014", "image": "HNoiseLoop/HNoiseLoop_014/HNoiseLoop_014_frame20.png" },
        { "name": "HNoiseLoop_015", "image": "HNoiseLoop/HNoiseLoop_015/HNoiseLoop_015_frame20.png" },
        { "name": "HNoiseLoop_016", "image": "HNoiseLoop/HNoiseLoop_016/HNoiseLoop_016_frame380.png" }
      ]
    },
    {
      "name": "HOrbiter",
      "entries": [
        { "name": "HOrbiter_001", "image": "HOrbiter/HOrbiter_001/HOrbiter_001_frame20.png" },
        { "name": "HOrbiter_002", "image": "HOrbiter/HOrbiter_002/HOrbiter_002_frame20.png" },
        { "name": "HOrbiter_003", "image": "HOrbiter/HOrbiter_003/HOrbiter_003_frame20.png" },
        { "name": "HOrbiter_004", "image": "HOrbiter/HOrbiter_004/HOrbiter_004_frame180.png" },
        { "name": "HOrbiter_005", "image": "HOrbiter/HOrbiter_005/HOrbiter_005_frame380.png" },
        { "name": "HOrbiter_006", "image": "HOrbiter/HOrbiter_006/HOrbiter_006_frame20.png" },
        { "name": "HOrbiter_007", "image": "HOrbiter/HOrbiter_007/HOrbiter_007_frame380.png" },
        { "name": "HOrbiter_008", "image": "HOrbiter/HOrbiter_008/HOrbiter_008_frame380.png" },
        { "name": "HOrbiter_009", "image": "HOrbiter/HOrbiter_009/HOrbiter_009_frame380.png" },
        { "name": "HOrbiter_010", "image": "HOrbiter/HOrbiter_010/HOrbiter_010_frame380.png" },
        { "name": "HOrbiter_011", "image": "HOrbiter/HOrbiter_011/HOrbiter_011_frame380.png" },
        { "name": "HOrbiter_012", "image": "HOrbiter/HOrbiter_012/HOrbiter_012_frame380.png" }
      ]
    },
    {
      "name": "HOrbiter3D",
      "entries": [
        { "name": "HOrbiter3D_001", "image": "HOrbiter3D/HOrbiter3D_001/HOrbiter3D_001_frame100.png" },
        { "name": "HOrbiter3D_002", "image": "HOrbiter3D/HOrbiter3D_002/HOrbiter3D_002_frame300.png" },
        { "name": "HOrbiter3D_003", "image": "HOrbiter3D/HOrbiter3D_003/HOrbiter3D_003_frame300.png" },
        { "name": "HOrbiter3D_004", "image": "HOrbiter3D/HOrbiter3D_004/HOrbiter3D_004_frame260.png" },
        { "name": "HOrbiter3D_005", "image": "HOrbiter3D/HOrbiter3D_005/HOrbiter3D_005_frame60.png" },
        { "name": "HOrbiter3D_006", "image": "HOrbiter3D/HOrbiter3D_006/HOrbiter3D_006_frame340.png" },
        { "name": "HOrbiter3D_007", "image": "HOrbiter3D/HOrbiter3D_007/HOrbiter3D_007_frame180.png" },
        { "name": "HOrbiter3D_008", "image": "HOrbiter3D/HOrbiter3D_008/HOrbiter3D_008_frame180.png" },
        { "name": "HOrbiter3D_009", "image": "HOrbiter3D/HOrbiter3D_009/HOrbiter3D_009_frame20.png" },
        { "name": "HOrbiter3D_010", "image": "HOrbiter3D/HOrbiter3D_010/HOrbiter3D_010_frame20.png" },
        { "name": "HOrbiter3D_011", "image": "HOrbiter3D/HOrbiter3D_011/HOrbiter3D_011_frame220.png" }
      ]
    },
    {
      "name": "HOscillator",
      "entries": [
        { "name": "HOscillator_001", "image": "HOscillator/HOscillator_001/HOscillator_001_frame20.png" },
        { "name": "HOscillator_002", "image": "HOscillator/HOscillator_002/HOscillator_002_frame20.png" },
        { "name": "HOscillator_003", "image": "HOscillator/HOscillator_003/HOscillator_003_frame20.png" },
        { "name": "HOscillator_004", "image": "HOscillator/HOscillator_004/HOscillator_004_frame20.png" },
        { "name": "HOscillator_005", "image": "HOscillator/HOscillator_005/HOscillator_005_frame20.png" },
        { "name": "HOscillator_006", "image": "HOscillator/HOscillator_006/HOscillator_006_frame340.png" },
        { "name": "HOscillator_007", "image": "HOscillator/HOscillator_007/HOscillator_007_frame20.png" },
        { "name": "HOscillator_008", "image": "HOscillator/HOscillator_008/HOscillator_008_frame260.png" },
        { "name": "HOscillator_009", "image": "HOscillator/HOscillator_009/HOscillator_009_frame20.png" },
        { "name": "HOscillator_010", "image": "HOscillator/HOscillator_010/HOscillator_010_frame20.png" },
        { "name": "HOscillator_011", "image": "HOscillator/HOscillator_011/HOscillator_011_frame20.png" },
        { "name": "HOscillator_012", "image": "HOscillator/HOscillator_012/HOscillator_012_frame380.png" },
        { "name": "HOscillator_013", "image": "HOscillator/HOscillator_013/HOscillator_013_frame380.png" },
        { "name": "HOscillator_014", "image": "HOscillator/HOscillator_014/HOscillator_014_frame220.png" },
        { "name": "HOscillator_015", "image": "HOscillator/HOscillator_015/HOscillator_015_frame180.png" },
        { "name": "HOscillator_016", "image": "HOscillator/HOscillator_016/HOscillator_016_frame20.png" },
        { "name": "HOscillator_017", "image": "HOscillator/HOscillator_017/HOscillator_017_frame20.png" },
        { "name": "HOscillator_018", "image": "HOscillator/HOscillator_018/HOscillator_018_frame100.png" },
        { "name": "HOscillator_019", "image": "HOscillator/HOscillator_019/HOscillator_019_frame100.png" },
        { "name": "HOscillator_020", "image": "HOscillator/HOscillator_020/HOscillator_020_frame100.png" }
      ]
    },
    {
      "name": "HPackingLayout",
      "entries": [
        { "name": "HPackingLayout_001", "image": "HPackingLayout/HPackingLayout_001/HPackingLayout_001_frame20.png" }
      ]
    },
    {
      "name": "HParticles",
      "entries": [
        { "name": "HParticles_001", "image": "HParticles/HParticles_001/HParticles_001_frame380.png" },
        { "name": "HParticles_002", "image": "HParticles/HParticles_002/HParticles_002_frame300.png" },
        { "name": "HParticles_003", "image": "HParticles/HParticles_003/HParticles_003_frame380.png" }
      ]
    },
    {
      "name": "HPath",
      "entries": [
        { "name": "HPath_001", "image": "HPath/HPath_001/HPath_001_frame20.png" },
        { "name": "HPath_002", "image": "HPath/HPath_002/HPath_002_frame20.png" },
        { "name": "HPath_003", "image": "HPath/HPath_003/HPath_003_frame20.png" },
        { "name": "HPath_004", "image": "HPath/HPath_004/HPath_004_frame20.png" },
        { "name": "HPath_005", "image": "HPath/HPath_005/HPath_005_frame20.png" },
        { "name": "HPath_006", "image": "HPath/HPath_006/HPath_006_frame20.png" },
        { "name": "HPath_007", "image": "HPath/HPath_007/HPath_007_frame20.png" },
        { "name": "HPath_008", "image": "HPath/HPath_008/HPath_008_frame20.png" },
        { "name": "HPath_009", "image": "HPath/HPath_009/HPath_009_frame20.png" },
        { "name": "HPath_010", "image": "HPath/HPath_010/HPath_010_frame20.png" }
      ]
    },
    {
      "name": "HPixelColorist",
      "entries": [
        { "name": "HPixelColorist_001", "image": "HPixelColorist/HPixelColorist_001/HPixelColorist_001_frame1.png" }
      ]
    },
    {
      "name": "HPolarLayout",
      "entries": [
        { "name": "HPolarLayout_001", "image": "HPolarLayout/HPolarLayout_001/HPolarLayout_001_frame20.png" },
        { "name": "HPolarLayout_002", "image": "HPolarLayout/HPolarLayout_002/HPolarLayout_002_frame20.png" },
        { "name": "HPolarLayout_003", "image": "HPolarLayout/HPolarLayout_003/HPolarLayout_003_frame20.png" },
        { "name": "HPolarLayout_004", "image": "HPolarLayout/HPolarLayout_004/HPolarLayout_004_frame20.png" },
        { "name": "HPolarLayout_005", "image": "HPolarLayout/HPolarLayout_005/HPolarLayout_005_frame20.png" },
        { "name": "HPolarLayout_006", "image": "HPolarLayout/HPolarLayout_006/HPolarLayout_006_frame380.png" },
        { "name": "HPolarLayout_007", "image": "HPolarLayout/HPolarLayout_007/HPolarLayout_007_frame340.png" },
        { "name": "HPolarLayout_008", "image": "HPolarLayout/HPolarLayout_008/HPolarLayout_008_frame180.png" },
        { "name": "HPolarLayout_009", "image": "HPolarLayout/HPolarLayout_009/HPolarLayout_009_frame380.png" }
      ]
    },
    {
      "name": "HProximity",
      "entries": [
        { "name": "HProximity_001", "image": "HProximity/HProximity_001/HProximity_001_frame220.png" },
        { "name": "HProximity_002", "image": "HProximity/HProximity_002/HProximity_002_frame340.png" },
        { "name": "HProximity_003", "image": "HProximity/HProximity_003/HProximity_003_frame380.png" },
        { "name": "HProximity_004", "image": "HProximity/HProximity_004/HProximity_004_frame380.png" },
        { "name": "HProximity_005", "image": "HProximity/HProximity_005/HProximity_005_frame140.png" },
        { "name": "HProximity_006", "image": "HProximity/HProximity_006/HProximity_006_frame60.png" }
      ]
    },
    {
      "name": "HRandomTrigger",
      "entries": [
        { "name": "HRandomTrigger_001", "image": "HRandomTrigger/HRandomTrigger_001/HRandomTrigger_001_frame100.png" }
      ]
    },
    {
      "name": "HRect",
      "entries": [
        { "name": "HRect_001", "image": "HRect/HRect_001/HRect_001_frame20.png" },
        { "name": "HRect_002", "image": "HRect/HRect_002/HRect_002_frame20.png" },
        { "name": "HRect_003", "image": "HRect/HRect_003/HRect_003_frame20.png" },
        { "name": "HRect_004", "image": "HRect/HRect_004/HRect_004_frame20.png" },
        { "name": "HRect_005", "image": "HRect/HRect_005/HRect_005_frame20.png" },
        { "name": "HRect_006", "image": "HRect/HRect_006/HRect_006_frame20.png" },
        { "name": "HRect_007", "image": "HRect/HRect_007/HRect_007_frame20.png" },
        { "name": "HRect_008", "image": "HRect/HRect_008/HRect_008_frame20.png" },
        { "name": "HRect_009", "image": "HRect/HRect_009/HRect_009_frame380.png" },
        { "name": "HRect_010", "image": "HRect/HRect_010/HRect_010_frame180.png" }
      ]
    },
    {
      "name": "HRotate",
      "entries": [
        { "name": "HRotate_001", "image": "HRotate/HRotate_001/HRotate_001_frame20.png" },
        { "name": "HRotate_002", "image": "HRotate/HRotate_002/HRotate_002_frame180.png" },
        { "name": "HRotate_003", "image": "HRotate/HRotate_003/HRotate_003_frame20.png" },
        { "name": "HRotate_004", "image": "HRotate/HRotate_004/HRotate_004_frame510.png" },
        { "name": "HRotate_005", "image": "HRotate/HRotate_005/HRotate_005_frame510.png" }
      ]
    },
    {
      "name": "HScreenshot",
      "entries": [
        { "name": "HScreenshot_001", "image": "HScreenshot/HScreenshot_001/HScreenshot_001_frame100.png" },
        { "name": "HScreenshot_002", "image": "HScreenshot/HScreenshot_002/HScreenshot_002_frame260.png" },
        { "name": "HScreenshot_003", "image": "HScreenshot/HScreenshot_003/HScreenshot_003_frame220.png" }
      ]
    },
    {
      "name": "HShape",
      "entries": [
        { "name": "HShape_001", "image": "HShape/HShape_001/HShape_001_frame20.png" },
        { "name": "HShape_002", "image": "HShape/HShape_002/HShape_002_frame20.png" },
        { "name": "HShape_003", "image": "HShape/HShape_003/HShape_003_frame20.png" }
      ]
    },
    {
      "name": "HShapeLayout",
      "entries": [
        { "name": "HShapeLayout_001", "image": "HShapeLayout/HShapeLayout_001/HShapeLayout_001_frame20.png" },
        { "name": "HShapeLayout_002", "image": "HShapeLayout/HShapeLayout_002/HShapeLayout_002_frame20.png" },
        { "name": "HShapeLayout_003", "image": "HShapeLayout/HShapeLayout_003/HShapeLayout_003_frame20.png" },
        { "name": "HShapeLayout_004", "image": "HShapeLayout/HShapeLayout_004/HShapeLayout_004_frame20.png" },
        { "name": "HShapeLayout_005", "image": "HShapeLayout/HShapeLayout_005/HShapeLayout_005_frame20.png" },
        { "name": "HShapeLayout_006", "image": "HShapeLayout/HShapeLayout_006/HShapeLayout_006_frame380.png" }
      ]
    },
    {
      "name": "HSphere",
      "entries": [
        { "name": "HSphere_001", "image": "HSphere/HSphere_001/HSphere_001_frame60.png" }
      ]
    },
    {
      "name": "HSphereLayout",
      "entries": [
        { "name": "HSphereLayout_001", "image": "HSphereLayout/HSphereLayout_001/HSphereLayout_001_frame340.png" },
        { "name": "HSphereLayout_002", "image": "HSphereLayout/HSphereLayout_002/HSphereLayout_002_frame380.png" },
        { "name": "HSphereLayout_003", "image": "HSphereLayout/HSphereLayout_003/HSphereLayout_003_frame380.png" },
        { "name": "HSphereLayout_004", "image": "HSphereLayout/HSphereLayout_004/HSphereLayout_004_frame380.png" },
        { "name": "HSphereLayout_005", "image": "HSphereLayout/HSphereLayout_005/HSphereLayout_005_frame20.png" },
        { "name": "HSphereLayout_006", "image": "HSphereLayout/HSphereLayout_006/HSphereLayout_006_frame380.png" },
        { "name": "HSphereLayout_007", "image": "HSphereLayout/HSphereLayout_007/HSphereLayout_007_frame20.png" },
        { "name": "HSphereLayout_008", "image": "HSphereLayout/HSphereLayout_008/HSphereLayout_008_frame380.png" },
        { "name": "HSphereLayout_009", "image": "HSphereLayout/HSphereLayout_009/HSphereLayout_009_frame380.png" },
        { "name": "HSphereLayout_010", "image": "HSphereLayout/HSphereLayout_010/HSphereLayout_010_frame300.png" },
        { "name": "HSphereLayout_011", "image": "HSphereLayout/HSphereLayout_011/HSphereLayout_011_frame180.png" },
        { "name": "HSphereLayout_012", "image": "HSphereLayout/HSphereLayout_012/HSphereLayout_012_frame140.png" },
        { "name": "HSphereLayout_013", "image": "HSphereLayout/HSphereLayout_013/HSphereLayout_013_frame300.png" },
        { "name": "HSphereLayout_014", "image": "HSphereLayout/HSphereLayout_014/HSphereLayout_014_frame140.png" }
      ]
    },
    {
      "name": "HSprite",
      "entries": [
        { "name": "HSprite_001", "image": "HSprite/HSprite_001/HSprite_001_frame20.png" },
        { "name": "HSprite_002", "image": "HSprite/HSprite_002/HSprite_002_frame20.png" },
        { "name": "HSprite_003", "image": "HSprite/HSprite_003/HSprite_003_frame20.png" },
        { "name": "HSprite_004", "image": "HSprite/HSprite_004/HSprite_004_frame300.png" },
        { "name": "HSprite_005", "image": "HSprite/HSprite_005/HSprite_005_frame180.png" }
      ]
    },
    {
      "name": "HSwarm",
      "entries": [
        { "name": "HSwarm_001", "image": "HSwarm/HSwarm_001/HSwarm_001_frame380.png" },
        { "name": "HSwarm_002", "image": "HSwarm/HSwarm_002/HSwarm_002_frame380.png" },
        { "name": "HSwarm_003", "image": "HSwarm/HSwarm_003/HSwarm_003_frame380.png" },
        { "name": "HSwarm_004", "image": "HSwarm/HSwarm_004/HSwarm_004_frame380.png" },
        { "name": "HSwarm_005", "image": "HSwarm/HSwarm_005/HSwarm_005_frame380.png" },
        { "name": "HSwarm_006", "image": "HSwarm/HSwarm_006/HSwarm_006_frame380.png" },
        { "name": "HSwarm_007", "image": "HSwarm/HSwarm_007/HSwarm_007_frame380.png" }
      ]
    },
    {
      "name": "HText",
      "entries": [
        { "name": "HText_001", "image": "HText/HText_001/HText_001_frame1.png" },
        { "name": "HText_002", "image": "HText/HText_002/HText_002_frame1.png" }
      ]
    },
    {
      "name": "HTimer",
      "entries": [
        { "name": "HTimer_001", "image": "HTimer/HTimer_001/HTimer_001_frame380.png" }
      ]
    },
    {
      "name": "HTween",
      "entries": [
        { "name": "HTween_001", "image": "HTween/HTween_001/HTween_001_frame300.png" },
        { "name": "HTween_002", "image": "HTween/HTween_002/HTween_002_frame380.png" },
        { "name": "HTween_003", "image": "HTween/HTween_003/HTween_003_frame380.png" },
        { "name": "HTween_004", "image": "HTween/HTween_004/HTween_004_frame300.png" },
        { "name": "HTween_005", "image": "HTween/HTween_005/HTween_005_frame180.png" },
        { "name": "HTween_006", "image": "HTween/HTween_006/HTween_006_frame380.png" },
        { "name": "HTween_007", "image": "HTween/HTween_007/HTween_007_frame380.png" },
        { "name": "HTween_008", "image": "HTween/HTween_008/HTween_008_frame340.png" },
        { "name": "HTween_009", "image": "HTween/HTween_009/HTween_009_frame380.png" },
        { "name": "HTween_010", "image": "HTween/HTween_010/HTween_010_frame220.png" }
      ]
    },
    {
      "name": "HVelocity",
      "entries": [
        { "name": "HVelocity_001", "image": "HVelocity/HVelocity_001/HVelocity_001_frame260.png" },
        { "name": "HVelocity_002", "image": "HVelocity/HVelocity_002/HVelocity_002_frame380.png" },
        { "name": "HVelocity_003", "image": "HVelocity/HVelocity_003/HVelocity_003_frame260.png" },
        { "name": "HVelocity_004", "image": "HVelocity/HVelocity_004/HVelocity_004_frame300.png" },
        { "name": "HVelocity_005", "image": "HVelocity/HVelocity_005/HVelocity_005_frame260.png" },
        { "name": "HVelocity_006", "image": "HVelocity/HVelocity_006/HVelocity_006_frame260.png" }
      ]
    },
    {
      "name": "basics",
      "entries": [
        { "name": "basics_000_methodChaining", "image": "basics/basics_000_methodChaining/basics_000_methodChaining_frame1.png" },
        { "name": "basics_001_drawingShapes", "image": "basics/basics_001_drawingShapes/basics_001_drawingShapes_frame1.png" },
        { "name": "basics_002_colorPresets", "image": "basics/basics_002_colorPresets/basics_002_colorPresets_frame1.png" },
        { "name": "basics_003_transformChildren", "image": "basics/basics_003_transformChildren/basics_003_transformChildren_frame30.png" },
        { "name": "basics_004_stylesChildren", "image": "basics/basics_004_stylesChildren/basics_004_stylesChildren_frame1.png" },
        { "name": "basics_005_contains", "image": "basics/basics_005_contains/basics_005_contains_frame30.png" },
        { "name": "basics_006_contains", "image": "basics/basics_006_contains/basics_006_contains_frame90.png" },
        { "name": "basics_007_contains", "image": "basics/basics_007_contains/basics_007_contains_frame510.png" }
      ]
    }
  ]
};
