import { Request, Response } from "express";
import * as userService from "../services/user.service";

export const updateUserLocation = async (
  req: Request,
  res: Response
) => {
  try {
    if (!req.user) {
      return res.status(401).json({ message: "Unauthorized" });
    }

    const { latitude, longitude, locationName } = req.body;

    const user = await userService.updateUserLocationService({
      userId: req.user.id,
      latitude,
      longitude,
      locationName,
    });

    res.status(200).json({
      message: "Location updated successfully",
      user,
    });
  } catch (error: any) {
    if (error.message === "INVALID_COORDINATES") {
      return res.status(400).json({
        message: "Latitude and longitude are required",
      });
    }

    if (error.message === "USER_NOT_FOUND") {
      return res.status(404).json({ message: "User not found" });
    }

    res.status(500).json({ message: "Internal server error" });
  }
};

export const updateProfileImage = async (
  req: Request,
  res: Response
) => {
  try {
    if (!req.user) {
      return res.status(401).json({ message: "Unauthorized" });
    }

    const { imageUrl, publicId } = req.body;

    const user = await userService.updateProfileImageService({
      userId: req.user.id,
      imageUrl,
      publicId,
    });

    res.status(200).json({
      message: "Profile image updated",
      user,
    });
  } catch (error: any) {
    if (error.message === "INVALID_IMAGE_DATA") {
      return res.status(400).json({
        message: "Image URL and publicId are required",
      });
    }

    if (error.message === "USER_NOT_FOUND") {
      return res.status(404).json({ message: "User not found" });
    }

    res.status(500).json({ message: "Internal server error" });
  }
};
