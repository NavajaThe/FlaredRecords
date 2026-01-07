// pb_hooks/cloudflare_dns_update.pb.js

/// <reference path="../pb_data/types.d.ts" />

routerAdd("POST", "/api/ip/update", (e) => {
    const logCollection = $app.findCollectionByNameOrId("logs");
    
    let publicIp = "";
    try {
        const ipResponse = $http.send({
            url: "https://api.ipify.org?format=json",
            method: "GET",
            timeout: 10 
        });
        publicIp = JSON.parse(ipResponse.raw).ip;
    } catch (err) {
        return e.json(500, { "error": "Could not determine public IP" });
    }

    const data = new DynamicModel({ record_ids: [] });
    try {
        e.bindBody(data);
    } catch (err) {
        return e.json(400, { "error": "Invalid JSON body" });
    }

    const recordIds = data.record_ids;
    if (!recordIds || recordIds.length === 0) {
        return e.json(400, { "error": "record_ids array is required" });
    }

    let results = [];

    recordIds.forEach(id => {
        try {
            const record = $app.findRecordById("cloudflare_dns_records", id);
            const provider = $app.findRecordById("cloudflare_providers", record.get("provider"));
            const zone = $app.findRecordById("cloudflare_zones", record.get("zone_id"));

            if (record.get("content") === publicIp) {
                results.push({ "hostname": record.get("hostname"), "status": "skipped" });
                return;
            }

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
                    "comment": `Manual Sync: ${new Date().toISOString()}`
                }),
            });

            if (cfResponse.statusCode === 200) {
                record.set("content", publicIp);
                $app.save(record);

                const successLog = new Record(logCollection, {
                    "level": "success",
                    "message": `Manual Sync: Updated ${record.get("hostname")} to ${publicIp}`,
                    "service": "Cloudflare Sync",
                    "record": record.id
                });
                $app.save(successLog);
                results.push({ "hostname": record.get("hostname"), "status": "updated" });
            } else {
                throw new Error(`CF Status ${cfResponse.statusCode}`);
            }
        } catch (err) {
            results.push({ "id": id, "status": "error", "message": err.message });
            const errorLog = new Record(logCollection, {
                "level": "error",
                "message": `Manual Sync failed for ID ${id}: ${err.message}`,
                "service": "Cloudflare Sync"
            });
            $app.save(errorLog);
        }
    });

    return e.json(200, { "current_ip": publicIp, "results": results });
}, $apis.requireAuth());