import { Router } from "express";
import { createUser, getUser, isTokenValid } from "../controllers/auth.controller";

const authRouter = Router();

authRouter.post('/login', getUser);
authRouter.post('/signup', createUser);
authRouter.post('/isTokenValid', isTokenValid)


export default authRouter;