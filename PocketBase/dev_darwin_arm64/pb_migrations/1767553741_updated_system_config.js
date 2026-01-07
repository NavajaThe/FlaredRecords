/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // remove field
  collection.fields.removeById("bool2786049462")

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // add field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "bool2786049462",
    "name": "is_setup_complete",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
})
