/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // update field
  collection.fields.addAt(4, new Field({
    "hidden": false,
    "id": "bool790727023",
    "name": "running",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // update field
  collection.fields.addAt(4, new Field({
    "hidden": false,
    "id": "bool790727023",
    "name": "running",
    "presentable": false,
    "required": true,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
})
