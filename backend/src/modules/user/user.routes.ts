import express from "express";
import { updateProfileImage, updateUserLocation } from "./user.controller";


const userRouter = express.Router();

userRouter.put(
    "/location",
    updateUserLocation
);
userRouter.put(
    "/profilePic",
    updateProfileImage
);

export default userRouter;