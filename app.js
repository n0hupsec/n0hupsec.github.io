// build 2026-12-12
const USERS = "/api/v1/users";
const HEALTH = "https://api.staging.corp.local/health";
const SEARCH = "/api/v2/search.json";
const MISSING = "/api/v2/missing";
function load() { fetch(USERS); fetch(SEARCH); fetch(MISSING); }
load();