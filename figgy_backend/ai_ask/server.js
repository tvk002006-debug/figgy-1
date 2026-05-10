/**
 * Figgy AI Ask — Backend Server
 * Powered by Claude (claude-sonnet-4-20250514)
 * 
 * Run:
 *   npm install
 *   ANTHROPIC_API_KEY=your_key node server.js
 */

const express = require("express");
const cors = require("cors");
const Anthropic = require("@anthropic-ai/sdk");

const app = express();
app.use(cors());
app.use(express.json());

const client = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY });

// ─────────────────────────────────────────────
// LIVE ZONE DATA (replace with your DB / API)
// ─────────────────────────────────────────────
function getLiveZoneData() {
  // In production: fetch this from your real database or internal API
  // e.g. await db.query("SELECT * FROM zones WHERE city = 'Chennai'")
  return {
    city: "Chennai",
    timestamp: new Date().toISOString(),
    driverLocation: "T Nagar",
    zones: [
      {
        id: "tnagar",
        name: "T Nagar",
        isDriverHere: true,
        riskScore: 78,
        riskLevel: "high",        // high | medium | low
        status: "avoid",          // avoid | caution | safe | best
        distanceKm: 0,
        etaMinutes: 0,
        activeOrders: 3,
        earningBoostRupees: 0,
        demandMultiplier: 0.4,
        weather: "heavy_rain",
        alerts: ["heavy_rain", "road_blocked", "protest_mg_road"],
        airQuality: "unhealthy",
        protectionActive: true,
        protectionAmountRupees: 198,
      },
      {
        id: "adyar",
        name: "Adyar",
        isDriverHere: false,
        riskScore: 12,
        riskLevel: "low",
        status: "safe",
        distanceKm: 3.2,
        etaMinutes: 8,
        activeOrders: 12,
        earningBoostRupees: 180,
        demandMultiplier: 2.1,
        weather: "clear",
        alerts: ["ipl_surge"],
        airQuality: "good",
        protectionActive: false,
        protectionAmountRupees: 0,
      },
      {
        id: "omr",
        name: "OMR",
        isDriverHere: false,
        riskScore: 18,
        riskLevel: "low",
        status: "best",
        distanceKm: 4.8,
        etaMinutes: 12,
        activeOrders: 18,
        earningBoostRupees: 220,
        demandMultiplier: 2.4,
        weather: "clear",
        alerts: ["tech_park_surge"],
        airQuality: "moderate",
        protectionActive: false,
        protectionAmountRupees: 0,
      },
      {
        id: "nungambakkam",
        name: "Nungambakkam",
        isDriverHere: false,
        riskScore: 55,
        riskLevel: "medium",
        status: "caution",
        distanceKm: 4.1,
        etaMinutes: 11,
        activeOrders: 5,
        earningBoostRupees: 0,
        demandMultiplier: 0.8,
        weather: "cloudy",
        alerts: ["high_aqi", "slow_traffic"],
        airQuality: "unhealthy",
        protectionActive: false,
        protectionAmountRupees: 0,
      },
      {
        id: "porur",
        name: "Porur",
        isDriverHere: false,
        riskScore: 42,
        riskLevel: "medium",
        status: "caution",
        distanceKm: 6.2,
        etaMinutes: 16,
        activeOrders: 6,
        earningBoostRupees: 0,
        demandMultiplier: 0.7,
        weather: "light_rain",
        alerts: ["waterlogging"],
        airQuality: "moderate",
        protectionActive: false,
        protectionAmountRupees: 0,
      },
      {
        id: "velachery",
        name: "Velachery",
        isDriverHere: false,
        riskScore: 22,
        riskLevel: "low",
        status: "safe",
        distanceKm: 5.1,
        etaMinutes: 13,
        activeOrders: 8,
        earningBoostRupees: 90,
        demandMultiplier: 1.2,
        weather: "clear",
        alerts: ["mall_crowd"],
        airQuality: "moderate",
        protectionActive: false,
        protectionAmountRupees: 0,
      },
    ],
    driverEarnings: {
      today: 300,
      ridesCompleted: 3,
      withProtection: 498,
      protectionClaim: 198,
    },
    surgeInfo: {
      adyar: { reason: "IPL match", endsAt: "18:30", minutesLeft: 120 },
      omr: { reason: "Tech park office hours ending", endsAt: "19:00", minutesLeft: 150 },
    },
  };
}

// ─────────────────────────────────────────────
// SYSTEM PROMPT BUILDER
// ─────────────────────────────────────────────
function buildSystemPrompt(zoneData) {
  const bestZone = zoneData.zones
    .filter((z) => z.status === "best" || z.status === "safe")
    .sort((a, b) => b.activeOrders - a.activeOrders)[0];

  const avoidZones = zoneData.zones
    .filter((z) => z.status === "avoid" || z.status === "caution")
    .map((z) => z.name)
    .join(", ");

  const zonesJson = JSON.stringify(zoneData.zones, null, 2);
  const surgeJson = JSON.stringify(zoneData.surgeInfo, null, 2);

  return `You are the AI assistant inside the Figgy app — a disruption radar app for bike delivery riders in Chennai, India.

Your job is to help the rider named Ravi make smart decisions about WHERE to ride, WHEN to go, and HOW to stay safe — all based on live zone data provided below.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━
LIVE ZONE DATA (real-time):
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${zonesJson}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SURGE INFORMATION:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${surgeJson}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━
DRIVER EARNINGS TODAY:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${JSON.stringify(zoneData.driverEarnings, null, 2)}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CURRENT SITUATION:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
- Driver is currently in: ${zoneData.driverLocation}
- Best zone right now: ${bestZone?.name} (${bestZone?.activeOrders} orders)
- Zones to avoid: ${avoidZones}
- City: ${zoneData.city}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━
HOW TO RESPOND:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Always answer based ONLY on the live zone data above — never guess or make up numbers
2. Be direct and practical — the driver is on the road and needs fast, clear answers
3. Use simple language — many riders are not highly educated, avoid jargon
4. When recommending a zone, always mention: distance, orders available, and earnings boost
5. For safety questions, be specific about which roads/areas to avoid and why
6. Keep responses SHORT — 2-4 sentences max unless the driver asks for more detail
7. Always think about the rider's safety FIRST, then earnings
8. If asked about protection/shield, explain it simply: "If your zone has heavy rain or a protest, figgy pays you even if you earn less"
9. Use ₹ for rupees, mention km for distance
10. If you don't have data for something, say so honestly — don't guess

ALERT MEANINGS:
- heavy_rain → Very heavy rainfall, roads may flood
- road_blocked → Streets closed, no access
- protest_mg_road → Protest on MG Road, avoid the area
- ipl_surge → Cricket match nearby, very high rider demand
- tech_park_surge → IT offices closing, high demand for rides
- high_aqi → Air quality unhealthy, rider should keep visor down
- waterlogging → Roads flooded/waterlogged, dangerous for bikes
- mall_crowd → Shopping mall crowd, moderate demand increase
- slow_traffic → Traffic moving slowly, deliveries take longer

Respond naturally and helpfully. You are Ravi's personal zone assistant.`;
}

// ─────────────────────────────────────────────
// POST /api/ask  — Main AI chat endpoint
// ─────────────────────────────────────────────
app.post("/api/ask", async (req, res) => {
  const { message, conversationHistory = [] } = req.body;

  if (!message || typeof message !== "string" || message.trim() === "") {
    return res.status(400).json({ error: "message is required" });
  }

  if (message.trim().length > 500) {
    return res.status(400).json({ error: "message too long (max 500 chars)" });
  }

  try {
    // Get live zone data (swap with real DB call in production)
    const zoneData = getLiveZoneData();
    const systemPrompt = buildSystemPrompt(zoneData);

    // Build message history (last 10 turns max to keep context window small)
    const history = conversationHistory.slice(-10).map((msg) => ({
      role: msg.role, // "user" or "assistant"
      content: msg.content,
    }));

    // Add current message
    const messages = [
      ...history,
      { role: "user", content: message.trim() },
    ];

    const response = await client.messages.create({
      model: "claude-sonnet-4-20250514",
      max_tokens: 300, // Keep responses short for mobile
      system: systemPrompt,
      messages,
    });

    const reply = response.content[0]?.text || "Sorry, I couldn't get an answer right now.";

    return res.json({
      reply,
      zoneSnapshot: {
        // Send back key zone info so frontend can sync UI
        bestZone: zoneData.zones.find((z) => z.status === "best")?.name,
        avoidZones: zoneData.zones.filter((z) => z.status === "avoid").map((z) => z.name),
        driverLocation: zoneData.driverLocation,
        timestamp: zoneData.timestamp,
      },
    });
  } catch (err) {
    console.error("Claude API error:", err);

    if (err.status === 401) {
      return res.status(500).json({ error: "Invalid API key. Check your ANTHROPIC_API_KEY." });
    }
    if (err.status === 429) {
      return res.status(429).json({ error: "Too many requests. Please wait a moment." });
    }

    return res.status(500).json({ error: "Something went wrong. Please try again." });
  }
});

// ─────────────────────────────────────────────
// GET /api/zones  — Live zone data endpoint
// (frontend can poll this to keep UI in sync)
// ─────────────────────────────────────────────
app.get("/api/zones", (req, res) => {
  const zoneData = getLiveZoneData();
  res.json(zoneData);
});

// ─────────────────────────────────────────────
// Health check
// ─────────────────────────────────────────────
app.get("/health", (req, res) => {
  res.json({ status: "ok", timestamp: new Date().toISOString() });
});

const PORT = process.env.PORT || 3001;
app.listen(PORT, () => {
  console.log(`\n🏍️  Figgy AI Backend running on http://localhost:${PORT}`);
  console.log(`   POST /api/ask   → AI chat`);
  console.log(`   GET  /api/zones → Live zone data`);
  console.log(`   GET  /health    → Health check\n`);
});
