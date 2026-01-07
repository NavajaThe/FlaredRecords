// pb_hooks/main.pb.js

/// <reference path="../pb_data/types.d.ts" />

onRecordAfterCreateSuccess((e) => {
    console.log("User registration successful. Checking system setup...");

    try {
        // FIX: Remove .dao() and call findFirstRecordByFilter on e.app or $app
        const record = e.app.findFirstRecordByFilter(
            "system_startup", 
            "is_setup_complete = false"
        );

        if (record) {
            record.set("is_setup_complete", true);
            // FIX: Remove .dao() and call save on e.app or $app
            e.app.save(record);
            console.log("System setup marked as complete.");
        }
    } catch (err) {
        // findFirstRecordByFilter throws an error if no record matches
        console.log("No pending setup found or already finished.");
    }

    // Call e.next() to proceed with the execution chain as per v0.35
    e.next();
}, "users");