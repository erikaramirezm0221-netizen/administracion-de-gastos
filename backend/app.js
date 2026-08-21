const express = require("express")
const app =espress ()
const port = 3000
const router =require ("./routes/router")

app.use("/api",router)

app.get('/', (requ, res) => {
  res.send('Hello World!')
})

app.listen(port, () => {
  console.log(`este mansaje es por consola' ${port}`)
})  