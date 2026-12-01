const HOST = "com.orca.host";
const statusEl = document.getElementById("status");
const outputEl = document.getElementById("output");
const runBtn = document.getElementById("runBtn");
const pingBtn = document.getElementById("pingBtn");


const parameters = {
  "action" : "run_orca",
  // "args" : "plan ZA agriculture"
};




function ping() {
  runBtn.disabled = true;
  statusEl.textContent = "Checking " + HOST + "...";
  chrome.runtime.sendNativeMessage(HOST, {action: "ping"}, response => {
    const error = chrome.runtime.lastError;
    if (error || !response || response.status !== "connected") {
      statusEl.textContent = "Not connected: " + (error?.message || response?.error || "No response");
      return;
    }
    statusEl.textContent = response.exe_found ? "Connected — ORCA.exe found" : "Host connected — ORCA.exe missing";
    runBtn.disabled = !response.exe_found;
  });
}
pingBtn.addEventListener("click", ping);

runBtn.addEventListener("click", () => {
  runBtn.disabled = true; pingBtn.disabled = true;
  outputEl.textContent = "Running ORCA. Keep this popup open (up to 120 seconds).";
  chrome.runtime.sendNativeMessage(HOST,parameters, response => {
    const error = chrome.runtime.lastError;
    outputEl.textContent = error ? "Error: " + error.message : response ? JSON.stringify(response, null, 2) : "No response";
    runBtn.disabled = false; pingBtn.disabled = false;
  });
});

ping();
