const express = require("express")
const app =espress ()
const port = 3000

app.get('/', (requ, res) => {
  res.send('Hello World!')
})

app.listen(port, () => {
  console.log(`este mansaje es por consola' ${port}`)
})  