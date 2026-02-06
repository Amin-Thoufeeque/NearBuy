import Product from "../models/product.model";
import User from "../models/user.model";
import cloudinary from "../config/cloudinary";
import mongoose from "mongoose";

export const createProductService = async (data: {
  title: string;
  description: string;
  category?: string;
  price: number;
  images: any[];
  location: any;
  locationName: string;
  userId: string;
}) => {
  const {
    title,
    description,
    category,
    price,
    images,
    location,
    locationName,
    userId,
  } = data;

  if (
    !title ||
    !description ||
    !price ||
    !images ||
    !location ||
    !locationName
  ) {
    throw new Error("MISSING_FIELDS");
  }

  const product = await Product.create({
    title,
    description,
    category,
    price,
    images,
    location,
    locationName,
    userId,
  });

  return product;
};

export const deleteProductService = async (
  productId: string,
  userId: string
) => {
  if (!mongoose.Types.ObjectId.isValid(productId)) {
    throw new Error("INVALID_PRODUCT_ID");
  }

  const product = await Product.findById(productId);

  if (!product) {
    throw new Error("PRODUCT_NOT_FOUND");
  }

  if (product.userId.toString() !== userId) {
    throw new Error("UNAUTHORIZED");
  }

  const publicIds = product.images.map((img: any) => img.publicId);

  if (publicIds.length > 0) {
    await cloudinary.api.delete_resources(publicIds, {
      resource_type: "image",
    });
  }

  await product.deleteOne();
};

export const getNearbyProductsService = async (userId: string) => {
  if (!mongoose.Types.ObjectId.isValid(userId)) {
    throw new Error("INVALID_USER_ID");
  }

  const userObjectId = new mongoose.Types.ObjectId(userId);

  const user = await User.findById(userId).select("location");

  if (!user || !user.location?.coordinates) {
    throw new Error("USER_LOCATION_NOT_FOUND");
  }

  const [lng, lat] = user.location.coordinates;

  const products = await Product.aggregate([
    {
      $geoNear: {
        near: {
          type: "Point",
          coordinates: [lng, lat],
        },
        distanceField: "distance",
        maxDistance: 50 * 1000,
        spherical: true,
        query: {
          isActive: true,
          userId: { $ne: userObjectId },
        },
      },
    },
    {
      $lookup: {
        from: "users",
        localField: "userId",
        foreignField: "_id",
        as: "user",
      },
    },
    { $unwind: { path: "$user", preserveNullAndEmptyArrays: true } },
    {
      $project: {
        title: 1,
        description: 1,
        category: 1,
        price: 1,
        images: 1,
        locationName: 1,
        isActive: 1,

        distance: { $divide: ["$distance", 1000] },
        latitude: { $arrayElemAt: ["$location.coordinates", 1] },
        longitude: { $arrayElemAt: ["$location.coordinates", 0] },

        user: {
          _id: "$user._id",
          name: "$user.name",
          profileImage: "$user.profileImage",
          rating: "$user.rating",
        },
      },
    },
    { $sort: { distance: 1 } },
  ]);

  return products;
};
