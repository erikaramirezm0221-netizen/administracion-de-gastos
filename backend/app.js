const express = require("express")
const app =express()
const port = 3000
const router =require("./routes/router")

app.use("/api",router)



app.listen(port, () => {
  console.log(`este mansaje es por consola' ${port}`)
})  