import express from "express";
import { updateUserLocation } from "./user.controller";


const userRouter = express.Router();

userRouter.put(
    "/location",
    updateUserLocation
);

export default userRouter;