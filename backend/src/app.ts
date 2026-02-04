import express, { Application } from "express";
import cors from "cors";
import authRouter from "./modules/auth/auth.route";
import userRouter from "./modules/user/user.routes";
import productRouter from "./modules/product/product.routes";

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
