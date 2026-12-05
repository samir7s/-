# Orchard – Railway deployment
Upload the extracted contents (Dockerfile, start.sh, public/) to the root of a GitHub repository. Deploy one MySQL service and one application service from this repository on Railway. Use the following app service variable references, assuming the database service is named MySQL:

- MYSQLHOST=${{MySQL.MYSQLHOST}}
- MYSQLPORT=${{MySQL.MYSQLPORT}}
- MYSQLUSER=${{MySQL.MYSQLUSER}}
- MYSQLPASSWORD=${{MySQL.MYSQLPASSWORD}}
- PORT=8080

The MySQL user needs permission to create four databases. The startup script imports the four idempotent schemas, then launches Apache on port 8080. Generate a public domain on the application service only. Do not publish the database. Each edition is served at /01_Basic/, /02_Intermediate/, /03_Advanced/, /04_Professional/. Demo accounts are shared in the professional edition: replace sample passwords before using real data. All editions are intended for demo data only. Hosting incurs resource usage according to Railway plan. Docker build and real database connectivity must be verified after deployment.
