/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // add field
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
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_758163404")

  // remove field
  collection.fields.removeById("bool790727023")

  return app.save(collection)
})
