/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_4035762851")

  // update collection data
  unmarshal({
    "name": "cloudflare_dns_records"
  }, collection)

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_4035762851")

  // update collection data
  unmarshal({
    "name": "dns_records"
  }, collection)

  return app.save(collection)
})
