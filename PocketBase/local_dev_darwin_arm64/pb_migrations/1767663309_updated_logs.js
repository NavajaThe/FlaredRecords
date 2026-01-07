/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_3615662572")

  // update collection data
  unmarshal({
    "indexes": [
      "CREATE INDEX `idx_s46uKyHkg0` ON `logs` (\n  `level`,\n  `message`\n)"
    ]
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_3615662572")

  // update collection data
  unmarshal({
    "indexes": []
  }, collection)

  return app.save(collection)
})
