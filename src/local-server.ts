import app from "./app";
import { config } from "./config/env";
import { database } from "./database/database";
import cors from "cors";

const PORT = Number(config.app_port) || 2000;

app.use(cors({
   origin: '*', // Em desenvolvimento local, você pode usar '*' para testar
   methods: ['GET', 'POST', 'PUT', 'DELETE'],
   allowedHeaders: ['Content-Type', 'Authorization']
 }));

const startServer = async () => {
   try {
      const dbTest = await database.query("SELECT NOW()");
      if (dbTest.status) {
         console.log("Database connection successful!");
      }
   } catch (err) {
      console.error("Error during database startup test:", err);
   }

   app.listen(PORT, () => {
      console.log(`Server running on port ${PORT}`);
   });
};

startServer();