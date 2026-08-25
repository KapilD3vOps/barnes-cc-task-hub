import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

// If your GitHub repo is named exactly "barnes-cc-task-hub", leave this as is.
// If you name it something else, change base to "/your-repo-name/".
// If you deploy to a custom domain instead of github.io/repo-name, set base to "/".
export default defineConfig({
  plugins: [react()],
  base: "/barnes-cc-task-hub/",
});
