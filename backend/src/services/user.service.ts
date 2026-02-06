import User from "../models/user.model";
import cloudinary from "../config/cloudinary";

export const updateUserLocationService = async (data: {
  userId: string;
  latitude: number;
  longitude: number;
  locationName?: string | null;
}) => {
  const { userId, latitude, longitude, locationName } = data;

  if (
    typeof latitude !== "number" ||
    typeof longitude !== "number"
  ) {
    throw new Error("INVALID_COORDINATES");
  }

  const user = await User.findByIdAndUpdate(
    userId,
    {
      location: {
        type: "Point",
        coordinates: [longitude, latitude], // GeoJSON order
      },
      locationName: locationName ?? null,
    },
    { new: true }
  ).select("-password");

  if (!user) {
    throw new Error("USER_NOT_FOUND");
  }

  return user;
};

export const updateProfileImageService = async (data: {
  userId: string;
  imageUrl: string;
  publicId: string;
}) => {
  const { userId, imageUrl, publicId } = data;

  if (!imageUrl || !publicId) {
    throw new Error("INVALID_IMAGE_DATA");
  }

  let user = await User.findById(userId);

  if (!user) {
    throw new Error("USER_NOT_FOUND");
  }

  // 🔥 delete old image
  if (user.profileImage?.publicId) {
    await cloudinary.uploader.destroy(
      user.profileImage.publicId
    );
  }

  user.profileImage = {
    url: imageUrl,
    publicId,
  };

  await user.save();

  return user;
};
