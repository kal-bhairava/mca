const pptxgen = require("pptxgenjs");
const React = require("react");
const ReactDOMServer = require("react-dom/server");
const sharp = require("sharp");
const md = require("react-icons/md");
const fs = require("fs");
const { applyTheme } = require("./apply_theme.js");

const OUT = "../dsf_project_presentation.pptx";

const THEME = {
  name: "Green Cover",
  headFontFace: "Cambria",
  bodyFontFace: "Calibri",
  colors: {
    dk1: "1F2A24", lt1: "FFFFFF", dk2: "1F4E3D", lt2: "EEF4EC",
    accent1: "2E7D4F", accent2: "8DB255", accent3: "B5483B", accent4: "D99A2B",
    accent5: "4A7A8C", accent6: "6B6B6B", hlink: "2E7D4F", folHlink: "4A7A8C",
  },
};
const HEX = THEME.colors;

async function iconPng(Comp, color) {
  const svg = ReactDOMServer.renderToStaticMarkup(React.createElement(Comp, { color: "#" + color, size: 256 }));
  const buf = await sharp(Buffer.from(svg)).png().toBuffer();
  return "image/png;base64," + buf.toString("base64");
}

(async () => {
  const pres = new pptxgen();
  pres.layout = "LAYOUT_WIDE"; // 13.333 x 7.5
  pres.author = "Sakshi Devi, Roshan Singh";
  pres.title = "Urban Green Cover vs Climate and Health Risk";
  pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
  const C = pres.SchemeColor;

  // ---------- layouts ----------
  pres.defineSlideMaster({
    title: "TITLE",
    background: { color: HEX.dk2 },
    objects: [
      { placeholder: { options: { name: "title", type: "title", x: 0.8, y: 1.6, w: 11.7, h: 2.2,
          fontSize: 38, bold: true, color: C.background1, valign: "bottom", align: "left" }, text: "" } },
      { placeholder: { options: { name: "subtitle", type: "body", x: 0.8, y: 4.0, w: 11.7, h: 0.6,
          fontSize: 20, color: C.accent2, align: "left", valign: "top" }, text: "" } },
      { placeholder: { options: { name: "team", type: "body", x: 0.8, y: 5.0, w: 11.7, h: 1.6,
          fontSize: 16, color: C.background1, align: "left", valign: "top" }, text: "" } },
    ],
  });

  pres.defineSlideMaster({
    title: "CONTENT",
    background: { color: HEX.lt1 },
    objects: [
      { placeholder: { options: { name: "title", type: "title", x: 0.6, y: 0.35, w: 12.1, h: 0.85,
          fontSize: 32, bold: true, color: C.text2, valign: "middle", align: "left", margin: 0 }, text: "" } },
      { text: { text: "MCA109 Data Science Foundation  |  Green Cover vs Climate and Health",
          options: { x: 0.6, y: 7.0, w: 8, h: 0.3, fontSize: 10, color: "8A8A8A", margin: 0 } } },
    ],
    slideNumber: { x: 12.2, y: 7.0, w: 0.5, h: 0.3, fontSize: 10, color: "8A8A8A", align: "right" },
  });

  // ---------- icons ----------
  const ic = {};
  const want = {
    thermo: md.MdThermostat, air: md.MdAir, park: md.MdPark, sat: md.MdSatelliteAlt,
    cloud: md.MdCloud, factory: md.MdFactory, filter: md.MdFilterAlt, calendar: md.MdCalendarMonth,
    merge: md.MdMergeType, check: md.MdCheckCircle, health: md.MdLocalHospital, fire: md.MdLocalFireDepartment,
    city: md.MdLocationCity, trend: md.MdTrendingDown, info: md.MdInfo, insights: md.MdInsights,
  };
  for (const [k, comp] of Object.entries(want)) ic[k] = await iconPng(comp, "FFFFFF");

  // ---------- helpers ----------
  let section = "";
  function newSlide(title, sec) {
    if (sec && sec !== section) { pres.addSection({ title: sec }); section = sec; }
    const s = pres.addSlide({ masterName: "CONTENT", sectionTitle: section });
    s.addText(title, { placeholder: "title" });
    return s;
  }
  function card(s, x, y, w, h, fill, name) {
    s.addShape(pres.shapes.ROUNDED_RECTANGLE, { x, y, w, h, rectRadius: 0.08,
      fill: { color: fill || C.background2 }, line: { color: fill || C.background2, width: 0 }, objectName: name || "card" });
  }
  function iconCircle(s, key, x, y, d, fill) {
    s.addShape(pres.shapes.OVAL, { x, y, w: d, h: d, fill: { color: fill || C.accent1 }, line: { color: fill || C.accent1, width: 0 }, objectName: "icon circle" });
    const p = d * 0.22;
    s.addImage({ data: ic[key], x: x + p, y: y + p, w: d - 2 * p, h: d - 2 * p, altText: key + " icon" });
  }
  function txt(s, text, o) {
    s.addText(text, Object.assign({ isTextBox: true, fontSize: 16, color: C.text1, valign: "top", margin: 0 }, o));
  }
  function bullets(items, o = {}) {
    return items.map((t, i) => ({ text: t, options: Object.assign({ bullet: { indent: 18 }, paraSpaceAfter: 8, breakLine: i < items.length - 1 }, o) }));
  }
  function statCard(s, x, y, w, h, big, label, color) {
    card(s, x, y, w, h);
    txt(s, big, { x: x + 0.25, y: y + 0.18, w: w - 0.5, h: h * 0.5, fontSize: 36, bold: true, color: color || C.text2, fontFace: THEME.headFontFace, valign: "middle" });
    txt(s, label, { x: x + 0.25, y: y + h * 0.58, w: w - 0.5, h: h * 0.36, fontSize: 14, color: C.text1 });
  }
  const headCell = (t) => ({ text: t, options: { bold: true, color: HEX.lt1, fill: { color: HEX.dk2 } } });
  const tableOpts = (x, y, w, colW, fs = 14) => ({ x, y, w, colW, fontSize: fs, fontFace: "Calibri", color: HEX.dk1,
    border: { type: "solid", pt: 0.75, color: "C9D6CC" }, valign: "middle", margin: [4, 6, 4, 6] });
  const zebra = (rows) => rows.map((r, i) => r.map((c) => ({ text: c, options: { fill: { color: i % 2 ? HEX.lt2 : HEX.lt1 } } })));
  const chartBase = {
    catAxisLabelColor: "555555", valAxisLabelColor: "555555", catAxisLabelFontSize: 12, valAxisLabelFontSize: 12,
    catAxisLabelFontFace: "+mn-lt", valAxisLabelFontFace: "+mn-lt", titleFontFace: "+mn-lt", dataLabelFontFace: "+mn-lt",
    legendFontFace: "+mn-lt", valGridLine: { color: "DDDDDD", size: 0.5 }, catGridLine: { style: "none" },
    showTitle: true, titleFontSize: 14, titleColor: "333333",
  };
  const MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

  // ================= 1. Title =================
  pres.addSection({ title: "Title" }); section = "Title";
  let s = pres.addSlide({ masterName: "TITLE", sectionTitle: "Title" });
  s.addText("Longitudinal Analysis of Urban Green Cover vs. Local Climate Anomalies and Health Risk Indices", { placeholder: "title" });
  s.addText("Patiala, Punjab  |  MCA109 Data Science Foundation", { placeholder: "subtitle" });
  s.addText([
    { text: "Sakshi Devi (2026010101)   ·   Roshan Singh (2026010096)", options: { breakLine: true } },
    { text: "Thapar Institute of Engineering and Technology", options: { color: C.accent2 } },
  ], { placeholder: "team" });

  // ================= 2. Abstract =================
  s = newSlide("Abstract", "Abstract");
  txt(s, bullets([
    "We built one monthly dataset for 17 Punjab districts (2001–2026) from MODIS satellite, ERA5 weather and CAMS air-quality data.",
    "We removed the seasonal pattern and used linear regression to measure the effect of green cover (NDVI).",
    "+0.1 NDVI → 1.00 °C cooler ground, 0.39 °C cooler air and 5.29 µg/m³ less PM2.5 (all p < 0.001).",
    "Results are shown in a simple Streamlit app.",
  ], { paraSpaceAfter: 14 }), { x: 0.6, y: 1.5, w: 7.5, h: 5.2, fontSize: 18 });
  statCard(s, 8.7, 1.5, 4.0, 1.55, "17", "districts of Punjab");
  statCard(s, 8.7, 3.35, 4.0, 1.55, "2001–2026", "monthly data");
  statCard(s, 8.7, 5.2, 4.0, 1.55, "5,253", "rows in final dataset");

  // ================= 3. Introduction =================
  s = newSlide("Introduction", "1. Introduction");
  card(s, 0.6, 1.5, 4.3, 5.2);
  txt(s, "Problem", { x: 0.9, y: 1.75, w: 3.8, h: 0.45, fontSize: 20, bold: true, color: C.text2 });
  const probs = [["park", "Less green cover"], ["thermo", "Hotter temperatures"], ["air", "More PM2.5 pollution"]];
  probs.forEach(([k, h], i) => {
    const y = 2.5 + i * 1.35;
    iconCircle(s, k, 0.9, y, 0.8, i === 2 ? C.accent3 : C.accent1);
    txt(s, h, { x: 1.9, y, w: 2.8, h: 0.8, fontSize: 17, bold: true, valign: "middle" });
  });
  txt(s, "Objectives", { x: 5.4, y: 1.5, w: 7.3, h: 0.45, fontSize: 20, bold: true, color: C.text2 });
  const objs = [
    "How do greenness, temperature and rain change through the year?",
    "Is the ground cooler where there are trees than over crops?",
    "Are greener-than-usual months cooler?",
    "Are greener months linked to less PM2.5 (health risk)?",
  ];
  objs.forEach((t, i) => {
    const y = 2.15 + i * 1.12;
    s.addShape(pres.shapes.OVAL, { x: 5.4, y, w: 0.65, h: 0.65, fill: { color: C.accent1 }, line: { color: C.accent1, width: 0 }, objectName: "number circle" });
    txt(s, String(i + 1), { x: 5.4, y, w: 0.65, h: 0.65, fontSize: 18, bold: true, color: C.background1, align: "center", valign: "middle" });
    txt(s, t, { x: 6.3, y, w: 6.4, h: 0.65, fontSize: 17, valign: "middle" });
  });

  // ================= 4. Literature review =================
  s = newSlide("Literature Review", "2. Literature Review");
  s.addTable([
    [headCell("Study"), headCell("Key finding")],
    ...zebra([
      ["Weng et al. (2004)", "Land surface temperature falls as vegetation (NDVI) increases."],
      ["Bowler et al. (2010)", "Green areas are about 1 °C cooler than non-green areas."],
      ["Nowak et al. (2006)", "Trees remove particles and other pollutants from the air."],
      ["Jethva et al. (2019)", "Stubble burning in Punjab drives Oct–Nov PM2.5 peaks."],
    ]),
  ], Object.assign(tableOpts(0.6, 1.5, 12.1, [3.6, 8.5], 17), { rowH: 0.72 }));
  card(s, 0.6, 5.6, 12.1, 1.1);
  iconCircle(s, "insights", 0.85, 5.82, 0.65, C.accent3);
  txt(s, "Gap: few studies combine greenness, temperature and PM2.5 in one long monthly dataset for Punjab.",
    { x: 1.75, y: 5.6, w: 10.7, h: 1.1, fontSize: 17, valign: "middle" });

  // ================= 5. Architecture =================
  s = newSlide("Proposed System Architecture", "3. System Analysis and Design");
  const layers = [
    ["sat", "Data", ["MODIS (GEE)", "ERA5 weather", "CAMS PM2.5", "CSV files"]],
    ["filter", "Processing", ["src/data.py", "Clean", "Monthly values", "Merge", "Anomalies"]],
    ["insights", "Analysis", ["src/analysis.py", "Linear regression", "p-value, R²"]],
    ["city", "Presentation", ["src/pages.py", "Streamlit app", "7 pages", "District filter"]],
  ];
  layers.forEach(([k, h, items], i) => {
    const x = 0.6 + i * 3.15, w = 2.65;
    card(s, x, 1.5, w, 4.7);
    iconCircle(s, k, x + w / 2 - 0.45, 1.8, 0.9, i === 0 ? C.accent5 : C.accent1);
    txt(s, h, { x: x + 0.15, y: 2.9, w: w - 0.3, h: 0.45, fontSize: 20, bold: true, color: C.text2, align: "center" });
    txt(s, items.map((t, j) => ({ text: t, options: { breakLine: j < items.length - 1, paraSpaceAfter: 8,
        fontFace: j === 0 && i > 0 ? "Courier New" : undefined, fontSize: j === 0 && i > 0 ? 14 : 16, bold: j === 0 && i > 0 } })),
      { x: x + 0.15, y: 3.55, w: w - 0.3, h: 3.0, fontSize: 16, align: "center" });
    if (i < 3) s.addShape(pres.shapes.RIGHT_ARROW, { x: x + w + 0.07, y: 3.85, w: 0.36, h: 0.5, fill: { color: C.accent2 }, line: { color: C.accent2, width: 0 }, objectName: "arrow" });
  });

  // ================= 6. Workflow + requirements =================
  s = newSlide("Workflow and Requirements", "3. System Analysis and Design");
  const steps = ["Collect", "Clean", "Aggregate", "Merge", "Analyse", "Visualise"];
  s.addShape(pres.shapes.LINE, { x: 1.55, y: 1.95, w: 10.2, h: 0, line: { color: C.accent2, width: 2 }, objectName: "flow line" });
  steps.forEach((h, i) => {
    const x = 0.6 + i * 2.04, w = 1.9;
    s.addShape(pres.shapes.OVAL, { x: x + w / 2 - 0.45, y: 1.5, w: 0.9, h: 0.9, fill: { color: C.accent1 }, line: { color: C.background1, width: 2 }, objectName: "step circle" });
    txt(s, String(i + 1), { x: x + w / 2 - 0.45, y: 1.5, w: 0.9, h: 0.9, fontSize: 24, bold: true, color: C.background1, align: "center", valign: "middle" });
    txt(s, h, { x, y: 2.55, w, h: 0.4, fontSize: 18, bold: true, color: C.text2, align: "center" });
  });
  s.addTable([
    [headCell("Software"), headCell("")],
    ...zebra([
      ["Language", "Python 3.10+"],
      ["Libraries", "pandas, statsmodels, scikit-learn, matplotlib"],
      ["UI", "Streamlit"],
      ["Tools", "Google Earth Engine, Colab, VS Code, uv, Git"],
    ]),
  ], Object.assign(tableOpts(0.6, 3.45, 7.6, [2.0, 5.6], 16), { rowH: 0.62 }));
  card(s, 8.6, 3.45, 4.1, 3.25);
  txt(s, "Hardware", { x: 8.9, y: 3.65, w: 3.6, h: 0.45, fontSize: 18, bold: true, color: C.text2 });
  txt(s, bullets(["Any dual-core CPU", "4 GB RAM", "Internet only for data download"]),
    { x: 8.9, y: 4.25, w: 3.6, h: 2.3, fontSize: 16 });

  // ================= 7. Dataset + methodology =================
  s = newSlide("Dataset and Methodology", "4. Dataset and Methodology");
  s.addTable([
    [headCell("Source"), headCell("Variables"), headCell("Period")],
    ...zebra([
      ["MODIS (Google Earth Engine)", "NDVI, ground temperature", "2001–2026"],
      ["ERA5 (Open-Meteo)", "Air temperature, rain", "2001–2026"],
      ["CAMS (Open-Meteo)", "PM2.5", "Aug 2022–Sep 2026"],
    ]),
  ], Object.assign(tableOpts(0.6, 1.5, 12.1, [4.2, 4.6, 3.3], 16), { rowH: 0.55 }));
  const meth = [
    ["1. Clean", "Drop cloudy months, make monthly values, merge on district + month"],
    ["2. Anomaly", "x′ = x − usual value for that district and month"],
    ["3. Regression", "Y′ = a + b₁·NDVI′ + b₂·Rain′"],
  ];
  meth.forEach(([h, d], i) => {
    const x = 0.6 + i * 4.1, w = 3.9;
    card(s, x, 4.1, w, 2.6);
    txt(s, h, { x: x + 0.3, y: 4.35, w: w - 0.6, h: 0.45, fontSize: 19, bold: true, color: C.text2 });
    txt(s, d, { x: x + 0.3, y: 4.95, w: w - 0.6, h: 1.6, fontSize: i === 0 ? 16 : 18, fontFace: i === 0 ? undefined : "Cambria", italic: i > 0 });
  });

  // ================= 8. Implementation =================
  s = newSlide("Implementation: Streamlit App", "5. Implementation and Results");
  const shotW = 5.9, shotH = shotW / (2160 / 1290);
  [["images/shot_home.png", "Home page"], ["images/shot_Health.png", "Health page"]].forEach(([f, cap], i) => {
    const x = 0.6 + i * 6.2;
    s.addImage({ path: f, x, y: 1.55, w: shotW, h: shotH, altText: cap + " screenshot", shadow: { type: "outer", blur: 6, offset: 2, angle: 90, color: "000000", opacity: 0.25 } });
    txt(s, cap, { x, y: 1.55 + shotH + 0.2, w: shotW, h: 0.4, fontSize: 15, color: "444444", align: "center" });
  });
  card(s, 0.6, 5.95, 12.1, 0.75);
  txt(s, [{ text: "Run:  ", options: { bold: true } }, { text: "uv run streamlit run app.py", options: { fontFace: "Courier New" } }],
    { x: 0.85, y: 5.95, w: 11.6, h: 0.75, fontSize: 16, valign: "middle" });

  // ================= 9. Result: temperature =================
  s = newSlide("Result: Green Cover vs Temperature", "5. Implementation and Results");
  const ndvi = [0.66, 0.72, 0.64, 0.31, 0.24, 0.3, 0.6, 0.73, 0.61, 0.4, 0.32, 0.48];
  const gtemp = [16.37, 19.77, 26.32, 36.25, 40.74, 36.61, 31.28, 28.98, 29.43, 29.47, 26.71, 19.78];
  s.addChart([
    { type: pres.charts.BAR, data: [{ name: "Ground temperature (°C)", labels: MONTHS, values: gtemp }], options: { chartColors: [HEX.accent4], barGapWidthPct: 50 } },
    { type: pres.charts.LINE, data: [{ name: "NDVI", labels: MONTHS, values: ndvi }], options: { chartColors: [HEX.accent1], lineSize: 3, lineDataSymbol: "circle", lineDataSymbolSize: 7, secondaryValAxis: true, secondaryCatAxis: true } },
  ], Object.assign({}, chartBase, {
    x: 0.6, y: 1.45, w: 7.3, h: 5.3, title: "Average by month: greenness vs ground temperature",
    showLegend: true, legendPos: "b", legendFontSize: 12,
    valAxes: [{ showValAxisTitle: false, valAxisMinVal: 0, valAxisMaxVal: 45 }, { showValAxisTitle: false, valAxisMinVal: 0, valAxisMaxVal: 0.9, valGridLine: { style: "none" } }],
    catAxes: [{ catAxisTitle: "Month" }, { catAxisHidden: true }],
  }));
  statCard(s, 8.4, 1.45, 4.3, 1.6, "−1.00 °C", "ground temperature for +0.1 NDVI", C.accent1);
  statCard(s, 8.4, 3.3, 4.3, 1.6, "−0.39 °C", "air temperature for +0.1 NDVI", C.accent1);
  statCard(s, 8.4, 5.15, 4.3, 1.6, "1.6 °C", "trees cooler than crops", C.accent1);

  // ================= 10. Result: health =================
  s = newSlide("Result: Health Risk (PM2.5)", "5. Implementation and Results");
  const pmMonth = [124.75, 69.0, 43.48, 37.53, 55.13, 55.02, 53.4, 45.79, 44.48, 55.69, 87.66, 100.86];
  s.addChart(pres.charts.BAR, [{ name: "PM2.5", labels: MONTHS, values: pmMonth }], Object.assign({}, chartBase, {
    x: 0.6, y: 1.45, w: 7.3, h: 5.3, barDir: "col", title: "Average PM2.5 by month (µg/m³)", chartColors: [HEX.accent3],
    showValue: true, dataLabelPosition: "outEnd", dataLabelFontSize: 11, dataLabelColor: "333333", dataLabelFormatCode: "0",
    showLegend: false, valAxisMinVal: 0, valAxisMaxVal: 140, barGapWidthPct: 40,
  }));
  statCard(s, 8.4, 1.45, 4.3, 1.6, "63.6 µg/m³", "average PM2.5", C.accent3);
  statCard(s, 8.4, 3.3, 4.3, 1.6, "40%", "months above safe limit (60)", C.accent3);
  statCard(s, 8.4, 5.15, 4.3, 1.6, "−5.29 µg/m³", "PM2.5 for +0.1 NDVI", C.accent3);

  // ================= 11. Conclusion + future scope =================
  s = newSlide("Conclusion and Future Scope", "Conclusion and Future Scope");
  txt(s, "Conclusion", { x: 0.6, y: 1.5, w: 6.6, h: 0.45, fontSize: 20, bold: true, color: C.text2 });
  txt(s, bullets([
    "Greener months are cooler: 1.00 °C (ground), 0.39 °C (air).",
    "Tree areas are 1.6 °C cooler than crops.",
    "Greener months have slightly less PM2.5.",
    "All significant (p < 0.001), but R² is low.",
    "Shows a link, not a cause.",
  ], { paraSpaceAfter: 12 }), { x: 0.6, y: 2.15, w: 6.6, h: 4.5, fontSize: 17 });
  card(s, 7.6, 1.5, 5.1, 3.6);
  txt(s, "Future scope", { x: 7.9, y: 1.75, w: 4.5, h: 0.45, fontSize: 20, bold: true, color: C.text2 });
  txt(s, bullets([
    "Add hospital / health data",
    "Study city areas separately",
    "Add stubble-burning fire data",
    "Host the app online",
  ], { paraSpaceAfter: 12 }), { x: 7.9, y: 2.4, w: 4.5, h: 4.1, fontSize: 17 });

  // ================= 12. References =================
  s = newSlide("References", "References");
  const refs = [
    "Weng, Q., Lu, D., & Schubring, J. (2004). Estimation of land surface temperature–vegetation abundance relationship for urban heat island studies. Remote Sensing of Environment, 89(4), 467–483.",
    "Bowler, D. E., Buyung-Ali, L., Knight, T. M., & Pullin, A. S. (2010). Urban greening to cool towns and cities: A systematic review of the empirical evidence. Landscape and Urban Planning, 97(3), 147–155.",
    "Nowak, D. J., Crane, D. E., & Stevens, J. C. (2006). Air pollution removal by urban trees and shrubs in the United States. Urban Forestry & Urban Greening, 4(3–4), 115–123.",
    "Jethva, H., et al. (2019). Connecting crop productivity, residue fires, and air quality over northern India. Scientific Reports, 9, 16594.",
    "Didan, K. (2015). MOD13A1 MODIS/Terra Vegetation Indices 16-Day L3 Global 500m SIN Grid V006. NASA EOSDIS LP DAAC.",
    "Hersbach, H., et al. (2020). The ERA5 global reanalysis. Quarterly Journal of the Royal Meteorological Society, 146(730), 1999–2049.",
    "Inness, A., et al. (2019). The CAMS reanalysis of atmospheric composition. Atmospheric Chemistry and Physics, 19, 3515–3556.",
    "Open-Meteo Historical Weather API and Air Quality API. https://open-meteo.com",
  ];
  txt(s, refs.map((r, i) => ({ text: r, options: { bullet: { type: "number" }, breakLine: i < refs.length - 1, paraSpaceAfter: 6 } })),
    { x: 0.6, y: 1.5, w: 12.1, h: 5.3, fontSize: 14, color: "333333" });


  await pres.writeFile({ fileName: OUT });
  await applyTheme(OUT, THEME);
  console.log("written", OUT);
})();
