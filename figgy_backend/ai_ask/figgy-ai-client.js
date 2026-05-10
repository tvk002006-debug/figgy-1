/**
 * figgy-ai-client.js
 * Drop this into your frontend app.
 * Handles all calls to the Figgy AI backend.
 *
 * Usage:
 *   import { askAI, getZones } from './figgy-ai-client.js';
 *
 *   const reply = await askAI("Where should I go to earn the most?", history);
 */

const BASE_URL = "http://localhost:3001"; // Change to your deployed URL in production

/**
 * Sends a message to the AI and gets a response.
 *
 * @param {string} message - The driver's question
 * @param {Array}  conversationHistory - Array of {role, content} objects (last N turns)
 * @returns {Promise<{reply: string, zoneSnapshot: object}>}
 */
export async function askAI(message, conversationHistory = []) {
  const res = await fetch(`${BASE_URL}/api/ask`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ message, conversationHistory }),
  });

  if (!res.ok) {
    const err = await res.json().catch(() => ({}));
    throw new Error(err.error || "Failed to get AI response");
  }

  return res.json(); // { reply, zoneSnapshot }
}

/**
 * Fetches live zone data for the map and zone list.
 * Call this on app load and poll every 30-60 seconds.
 *
 * @returns {Promise<object>} - Full zone data object
 */
export async function getZones() {
  const res = await fetch(`${BASE_URL}/api/zones`);
  if (!res.ok) throw new Error("Failed to fetch zone data");
  return res.json();
}

/**
 * Example: How to use askAI in your React/Vue/vanilla JS chat component
 *
 * const [history, setHistory] = useState([]);
 *
 * async function handleSend(userMessage) {
 *   const newHistory = [...history, { role: "user", content: userMessage }];
 *
 *   try {
 *     const { reply } = await askAI(userMessage, history);
 *     setHistory([...newHistory, { role: "assistant", content: reply }]);
 *   } catch (err) {
 *     console.error(err);
 *     // show error to user
 *   }
 * }
 */
