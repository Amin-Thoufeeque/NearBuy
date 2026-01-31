import express, { Application } from "express";
import cors from "cors";
import authRouter from "./modules/auth/auth.route";

const app: Application = express();

app.use(cors());
app.use(express.json());

app.use('/api/auth',authRouter)

app.get("/", (_, res) => {
  res.send("NearBuy backend running 🚀");
});

export default app;
