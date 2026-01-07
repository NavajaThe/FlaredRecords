/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_789993970")

  // update field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "bool3128513480",
    "name": "is_setup_complete",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_789993970")

  // update field
  collection.fields.addAt(1, new Field({
    "hidden": false,
    "id": "bool3128513480",
    "name": "is_setup_completed",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
})
