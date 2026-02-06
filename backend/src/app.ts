import express, { Application } from "express";
import cors from "cors";
import authRouter from "./routes/auth.route";
import userRouter from "./routes/user.routes";
import productRouter from "./routes/product.routes";

const app: Application = express();

app.use(cors());
app.use(express.json());

app.use('/api/auth', authRouter)
app.use('/api/user', userRouter)
app.use('/api/product', productRouter)

app.get("/", (_, res) => {
  res.send("NearBuy backend running 🚀");
});

export default app;
