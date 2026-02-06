import mongoose from "mongoose";
import Product from "../models/product.model";
import TradeRequestModel from "../models/trade.model";

export const sendTradeRequestService = async (data: {
  productId: string;
  buyerId: string;
  message?: string;
}) => {
  const { productId, buyerId, message } = data;

  // 1️⃣ Validate ObjectIds
  if (
    !mongoose.Types.ObjectId.isValid(productId) ||
    !mongoose.Types.ObjectId.isValid(buyerId)
  ) {
    throw new Error("INVALID_IDS");
  }

  const productObjectId = new mongoose.Types.ObjectId(productId);
  const buyerObjectId = new mongoose.Types.ObjectId(buyerId);

  // 2️⃣ Get product
  const product = await Product.findById(productObjectId);

  if (!product) {
    throw new Error("PRODUCT_NOT_FOUND");
  }

  // 3️⃣ Prevent requesting own product
  if (product.userId.toString() === buyerId) {
    throw new Error("OWN_PRODUCT_REQUEST");
  }

  // 4️⃣ Prevent duplicate pending request
  const existingRequest = await TradeRequestModel.findOne({
    productId: productObjectId,
    buyerId: buyerObjectId,
    status: "pending",
  });

  if (existingRequest) {
    throw new Error("DUPLICATE_REQUEST");
  }

  // 5️⃣ Create trade request
  const tradeRequest = await TradeRequestModel.create({
    productId: productObjectId,
    buyerId: buyerObjectId,
    sellerId: product.userId,
    message,
    status: "pending",
  });

  return tradeRequest;
};
