import e from "express";
import path from "node:path";
const app = e();

const PORT = 12345;

app.use("/public", e.static(path.join(import.meta.dirname, "public")));

app.listen(PORT, () => {
	console.log(`Server listening on port: ${PORT}`);
});
