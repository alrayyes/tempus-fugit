import { defineConfig, devices } from "@playwright/test";

// Playwright's bundled Chromium is glibc-linked and won't launch on the
// alpine image the rest of this pipeline runs on. CI runs this suite in the
// ci-playwright image instead.
//
// No `webServer` block: astro preview daemonizes itself as of Astro 7
// rather than blocking in the foreground, which is what that option
// expects of the command it runs - scripts/e2e.sh starts and stops it
// around this suite instead.
export default defineConfig({
	testDir: "test",
	testMatch: "*.spec.ts",
	fullyParallel: true,
	forbidOnly: !!process.env.CI,
	retries: process.env.CI ? 2 : 0,
	// A test that only passes on a retry fails the run, and leaves a trace.
	failOnFlakyTests: !!process.env.CI,
	// JUnit and an HTML view are what CI publishes (scripts/assemble-reports.sh).
	// The JUnit file lives outside playwright-report/, which the HTML reporter
	// empties before it writes.
	reporter: [
		["list"],
		["junit", { outputFile: "e2e-results/e2e.xml" }],
		["html", { open: "never" }],
	],
	use: {
		baseURL: "http://localhost:4322",
		trace: "on-first-retry",
	},
	projects: [
		{
			name: "chromium",
			use: { ...devices["Desktop Chrome"] },
		},
	],
});
