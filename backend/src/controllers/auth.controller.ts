import { Request, Response } from "express";
import * as authService from "../services/auth.service";

export const createUser = async (req: Request, res: Response) => {
  try {
    const { name, email, password } = req.body;

    const result = await authService.registerUser(
      name,
      email,
      password
    );

    res.status(201).json(result);
  } catch (error: any) {
    if (error.message === "USER_ALREADY_EXISTS") {
      return res.status(400).json({ msg: "User with this email already exists" });
    }

    res.status(500).json({ error: "Internal server error" });
  }
};

export const getUser = async (req: Request, res: Response) => {
  try {
    const { email, password } = req.body;

    const result = await authService.loginUser(email, password);

    res.status(200).json(result);
  } catch (error: any) {
    if (error.message === "INVALID_CREDENTIALS") {
      return res.status(400).json({ msg: "Invalid email or password" });
    }

    res.status(500).json({ error: "Internal server error" });
  }
};

export const isTokenValid = async (req: Request, res: Response) => {
  try {
    const token = req.header("auth-token");
    if (!token) {
      return res.status(401).json({ status: false });
    }

    const user = await authService.validateToken(token);

    res.status(200).json({ status: true, user });
  } catch (error) {
    res.status(401).json({ status: false });
  }
};
