import { Request, Response } from "express";
import User from "./user.model";

export const updateUserLocation = async (
  req: Request,
  res: Response
) => {
  try {
     // coming from authMiddleware
    const { latitude, longitude, locationName,userId } = req.body;

    // ✅ Validation
    if (
      typeof latitude !== "number" ||
      typeof longitude !== "number"
    ) {
      return res.status(400).json({
        message: "Latitude and longitude are required",
      });
    }

    // ✅ Update user
    const user = await User.findByIdAndUpdate(
      userId,
      {
        location: {
          type: "Point",
          coordinates: [longitude, latitude], // IMPORTANT ORDER
        },
        locationName: locationName ?? null,
      },
      { new: true }
    ).select("-password");

    if (!user) {
      return res.status(404).json({
        message: "User not found",
      });
    }

    return res.status(200).json({
      message: "Location updated successfully",
      user,
    });
  } catch (error) {
    console.error("Update location error:", error);
    return res.status(500).json({
      message: "Internal server error",
    });
  }
};
