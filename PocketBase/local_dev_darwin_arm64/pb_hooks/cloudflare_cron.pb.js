// pb_hooks/cloudflare_cron.pb.js

/// <reference path="../pb_data/types.d.ts" />

cronAdd("dnsSync", "* * * * *", () => {
    const logCollection = $app.findCollectionByNameOrId("logs");

    try {
        const config = $app.findFirstRecordByData("system_config", "id", "111111111111111");
        if (!config.getBool("running")) return;

        const now = new Date();
        const lastSyncStr = config.getString("last_sync_time"); 
        const lastSync = lastSyncStr ? new Date(lastSyncStr) : new Date(0); 
        
        const syncInterval = config.getInt("time_check_api");
        const diffMinutes = Math.floor((now - lastSync) / (1000 * 60));

        if (diffMinutes < syncInterval) return;

        let publicIp = "";
        try {
            const ipResponse = $http.send({
                url: "https://api.ipify.org?format=json",
                method: "GET",
                timeout: 10 
            });
            if (ipResponse.statusCode !== 200) throw new Error("API unreachable");
            publicIp = JSON.parse(ipResponse.raw).ip;
        } catch (e) {
            return; 
        }

        if (config.getString("current_ip") === publicIp) return; 

        const records = $app.findRecordsByFilter("cloudflare_dns_records", "id != ''", "-created");
        let allSuccessful = true;
        let anyAttempted = false;

        records.forEach(record => {
            if (record.get("content") === publicIp) return; 

            anyAttempted = true;
            try {
                
                const provider = $app.findRecordById("cloudflare_providers", record.get("provider"));
                const zone = $app.findRecordById("cloudflare_zones", record.get("zone_id"));
                
                const url = `https://api.cloudflare.com/client/v4/zones/${zone.get("zone_id")}/dns_records/${record.get("dns_record_id")}`;

                const cfResponse = $http.send({
                    url: url,
                    method: "PUT",
                    headers: {
                        "X-Auth-Email": provider.get("api_email"),
                        "X-Auth-Key": provider.get("api_key"),
                        "Content-Type": "application/json",
                    },
                    body: JSON.stringify({
                        "type": "A",
                        "name": record.get("hostname"),
                        "content": publicIp,
                        "proxied": provider.getBool("proxied"),
                        "ttl": 300,
                        "comment": `Auto-update: ${now.toISOString()}`
                    }),
                });

                if (cfResponse.statusCode === 200) {
                    record.set("content", publicIp);
                    $app.save(record);

                    const successLog = new Record(logCollection, {
                        "level": "success",
                        "message": `Updated ${record.get("hostname")} to ${publicIp}`,
                        "service": "Cloudflare Sync",
                        "record": record.id
                    });
                    $app.save(successLog);
                } else {
                    allSuccessful = false;
                }
            } catch (err) {
                allSuccessful = false;
            }
        });

        if (anyAttempted && allSuccessful) {
            config.set("current_ip", publicIp);
            config.set("last_sync_time", now.toISOString());
            $app.save(config); 
        }

    } catch (globalErr) {
        console.log("Global Cron Error: " + globalErr.message);
    }
});