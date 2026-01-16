# mccm-demo
setting up demo environment for microcloud cluster manager

1. Install azure cli client. 
2. az login to access azure subscription.
3. create resource group
4. Run ARM template to setup MC VMs. 

```
for i in {1..2}; do   az deployment group create     --resource-group MicroCloudSiteManager     --template-file template2.json     --parameters         vmName="mc-demo$i"         adminPublicKey="@.ssh/id_rsa.pub"; done
```

5. With that, we can start setting up MicroClouds. For the demo we will setup single node micro cloud environments. 
```
for i in {1..2}; do  
    IP=$( az vm list-ip-addresses   --resource-group MicroCloudSiteManager   --name mc-demo$i   --output tsv --query "[0].virtualMachine.network.publicIpAddresses[0].ipAddress" )
    ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null ubuntu@$IP '
       sudo snap install lxd --channel=6/stable --cohort="+"
       sudo snap install microceph --channel=squid/stable --cohort="+"
       sudo snap install microovn --channel=25.03/stable --cohort="+"
       sudo snap install microcloud --channel=3/edge --cohort="+"
    '

    scp -p -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null microcloud-preseed-generator.sh ubuntu@$IP:/home/ubuntu/
    ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null ubuntu@$IP '
        ./microcloud-preseed-generator.sh
        cat preseed.yaml | sudo microcloud preseed
    '   
done
```
6. Now you need to access cluster manager dashboard and generate a cluster join token. 
7. Then execute the join the cluster manager from MicroCloud. 

