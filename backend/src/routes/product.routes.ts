import { Router } from "express";
import { createProduct, getAllProducts } from "../controllers/product.controller";


const productRouter = Router();

productRouter.post('/add', createProduct)
productRouter.get('/:userId', getAllProducts)


export default productRouter;