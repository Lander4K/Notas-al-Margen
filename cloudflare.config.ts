import { bindings, defineConfig } from "cf/config";

export default defineConfig({
	worker: {
		name: "notas-al-margen",
		compatibilityDate: "2026-12-09",
		env: {
			DB: bindings.d1({
				name: "notas-al-margen-db",
				id: "8c03fc9b-f57f-4dcd-ae26-94bb3481542e",
			}),
		},
	},
});
