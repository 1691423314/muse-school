// /rss.xml 入口: 复用 /api 的 onRequest(其中按 pathname 识别 RSS)
import { onRequest } from "./api/[[path]].js";
export { onRequest };
