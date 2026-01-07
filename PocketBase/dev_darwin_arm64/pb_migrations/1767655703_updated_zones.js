/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_1317801859")

  // update collection data
  unmarshal({
    "name": "cloudflare_zones"
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_1317801859")

  // update collection data
  unmarshal({
    "name": "zones"
  }, collection)

  return app.save(collection)
})
