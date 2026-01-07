/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_2249077391")

  // update collection data
  unmarshal({
    "name": "cloudflare_providers"
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_2249077391")

  // update collection data
  unmarshal({
    "name": "providers"
  }, collection)

  return app.save(collection)
})
