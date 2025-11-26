import express from "express";

const app = express();

app.get("/auth", (req, res) => {
  console.log("New auth connection!");
  return res.status(200).send("ok");
})

app.listen(3000, () => console.log("Auth service running on 3000"));