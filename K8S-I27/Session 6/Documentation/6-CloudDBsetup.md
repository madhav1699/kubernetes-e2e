# Create an Instance named (helpdesk-instance) with mysql enterprise esition
    edition present: developement (4cpu)
    instanceID: helpdesk-instance
    passowrd: Gcp@2024
    choose region: 
    machine configuration: 1CPU
    storage: SSD
    storageCapacity: 10GB
    connections: publicIP
    add network: 
        name: allow
        Ip range: 0.0.0.0/0

# Create useraccount
    username: helpdesk_user
    password: Gcp@2024
    allow any host

# create Database
   Database name: helpdesk_dev