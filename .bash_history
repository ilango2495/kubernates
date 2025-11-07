yum update -y
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/linux/amd64/kubectl
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/darwin/amd64/kubectl
chmod +x ./kubectl
mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
echo 'export PATH=$HOME/bin:$PATH' >> ~/.bash_profile
kubctl version
kubctl --version
kubectl --version
kubectl version
kubectl -version
kubectl -v
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/linux/amd64/kubectl
chmod +x ./kubectl
mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
kubectl version
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check
tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz
sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl
eksctl version
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
kubectl get nodes
kubectl get pods -n kube-system
kubectl get componentstatuses
kubectl delete node ilango
eksctl delete cluster --name ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
exit
ls
kubctl get nodes
kubectl get nodes
vi pod1.yml
kubectl apply -f pod1.yml
kubectl get nodes
kubectl get pods
kubectl get all
kubectl get pods -o wide
kubectl describe pod/testpod
kubectl logs -f testpod
vi pod1.yml
kubectl apply -f pod1.yml
vi pod1.yml
kubectl delete pod testpod
kubectl get pods
kubectl apply -f pod1.yml
kubectl get pods
kubectl logs -f testpod
kubectl logs -f testpod -c c00
kubectl delete -f pod1.yml
vi pod2.yml
kubectl apply -f pod2.yml
kubectl get all
kubectl describe pod/testpod
vi pod2.yml 
kubectl describe pod/testpod2
kumbctl exec testpod2 -c c00 -- cat /etc/os-release
kumbectl exec testpod2 -c c00 -- cat /etc/os-release
kubectl exec testpod2 -c c00 -- cat /etc/os-release
kubectl exec testpod2 -it --/bin/bash
kubectl exec testpod2 -it -- /bin/bash
kubectl delete pod testpod2
vi pod3.yml 
kubectl apply -f pod3.yml
kubectl get all
kubectl get pods -o wide
kubectl logs -f testpod3 -c c01
kubectl delete pod testpod3
vi pod4.yml
kubectl apply -f pod4.yml
kubectl get all
kubectl exec testpod4 -it -c c00 -- /bin/bash
kubectl exec testpod4 -- env
kubectl delete pod testpod4
kubectl get nodes
eksctl get cluster --region ap-south-1
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
kubectl get nodes
ls
vi podlabel.yml
kubectl apply -f podlabel.yml
kubectl get pods
kubectl get all
kubectl get pods -o wide
kubectl get pods --show-labels
kubectl get pods labelspod1 Dev=Developer
kubectl get pods labelspod1 Ops=Monitor
kubectl label get pods labelspod1 Ops=Monitor
kubectl label pods labelspod1 Ops=Monitor
kubectl get pods --show-labels
kubectl label pods labelspod1 Ops-
kubectl get pods --show-labels
kubectl get pods -l class=ElangoIT
vi podlabel2.yml
kubectl apply -f podlabel2.yml
kubectl get pods
kubectl get pods --show-labels
kubectl get pods -l Dev=Developer
kubectl get pods -l Dev!=Developer 
kubectl get pods -l class=ElangoIT 
kubectl get pods -l class!=ElangoIT 
kubectl get pods -l 'Dev in (Developer)' 
kubectl get pods -l 'Dev notin (Developer)' 
kubectl delete pods -l 'Dev in (Developer)'
kubectl delete pods -l 'Dev notin (Developer)'
 kubectl delete pods -l 'Dev in (Developer)
kubectl get pods all
kubectl get pods
kubectl get all
ls
mv podlabel.yml podlabel1.yml
ls
vi nodelabel1.yml
kubectl apply -f nodelabel1.yml
kubectl get all
vi nodelabel1.yml
kubectl get nodes
kubectl label nodes ip-192-168-60-220.ap-south-1.compute.internal myname=hackilango
kubectl get all
kubectl label nodes ip-192-168-60-220.ap-south-1.compute.internal mynode=hackilango
kubectl get all
kubectl get nodes
kubectl get all
kubectl delete pod nodelabelpod
kubectl label nodes ip-192-168-60-220.ap-south-1.compute.internal mynode-
exit
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
ls
vi rc.yml
kubectl apply -f rc.yml
vi rc.yml
kubectl apply -f rc.yml
vi rc.yml
kubectl apply -f rc.yml
vi rc.yml
kubectl apply -f rc.yml
kubectl get all
kubectl get pods
kubectl get rc
kubectl get rc myreplicationcontroller
kubectl describe rc myreplicationcontroller
kubectl get all
kubectl delete pod  myreplicationcontroller-z4hvg
kubectl get all
kubectl delete pod  myreplicationcontroller-kg8rh
kubectl get all
kubectl scale --replicas=1 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl scale --replicas=5 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl scale --replicas=2 replicationcontroller/myreplicationcontroller
kubectl get all
kubectl delete -f rc.yml
kubectl get all
vi rs.yml
kubectl apply -f rs.yml
vi rs.yml
kubectl apply -f rs.yml
vi rs.yml
kubectl apply -f rs.yml
kubectl get all
kubectl delete pod pod/myreplicaset-x29pg
kubectl delete pod myreplicaset-x29pg
kubectl get all
kubectl scale --replicas=4 replicaset.apps/myreplicaset
kubectl get all
kubectl scale --replicas=2 replicaset.apps/myreplicaset
kubectl get all
kubectl delete -f rs.yml 
vi rs1.yml
kubectl apply -f rs1.yml
vi rs1.yml
kubectl apply -f rs1.yml
vi rs1.yml
kubectl apply -f rs1.yml
vi rs1.yml
kubectl apply -f rs1.yml
kubectl delete -f rs1.yml 
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
lsd
ls
vi deploments.yml
kubectl apply -f deploments.yml
kubectl get all
vi deploments.yml
kubectl apply -f deploments.yml
kubectl get all
kubectl log -f pod/mydeployments-6dc6b48964-zhfgf
kubectl log -f mydeployments-6dc6b48964-zhfgf
kubectl logs -f mydeployments-6dc6b48964-zhfgf
vi deploments.yml
kubectl apply -f deploments.yml
kubectl get all
vi deploments.yml
kubectl get all
kubectl apply -f deploments.yml
kubectl get all
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f mydeployments-84879ff965-pzs5h
kubectl rollout undo deployment.apps/mydeployments
kubectl logs -f mydeployments-84879ff965-pzs5h
vi deploments.yml
kubectl apply -f deploments.yml
kubectl get all
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f mydeployments-84879ff965-pzs5h
kubectl logs -f mydeployments-6dc6b48964-qs45p
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
vi deploments.yml
kubectl apply -f deploments.yml
kubectl get all
kubectl rollout undo replicaset.apps/mydeployments-6dc6b48964
kubectl rollout undo mydeployments-6dc6b48964
kubectl rollout undo deployment/mydeployments --to-revision=1
kubectl rollout undo deployment/mydeployments --to-revision=84879ff965
kubectl rollout undo deployment/mydeployment
vi deploments.yml
kubectl rollout undo deployment/mydeployments --to-revision=v1
vi deploments.yml
kubectl rollout history deployment/mydeployments
kubectl rollout undo deployment/mydeployments --to-revision=v8
kubectl rollout undo deployment/mydeployments --to-revision=8
kubectl get all
kubectl rollout undo deployment/mydeployments --to-revision=10
kubectl get all
kubectl rollout undo deployment/mydeployments --to-revision=9
kubectl get all
kubectl delete -f deploments.yml
kubectl get all
ls
kubectl get all
ls
kubectl get all
vi deplomentnetwork.yml
kubectl apply -f deplomentnetwork.yml
kubectl get all
kubectl get pods -o wide
vi service.yml
kubectl apply -f service.yml
vi service.yml
kubectl apply -f service.yml
kubectl get pods -o wide
kubectl get all
kubectl get pods -o wide --all-namespaces | grep 10.100.54.129
kubectl get pods,svc -A -o wide | grep 10.100.54.129
curl http://10.100.54.129:80
kubectl get pods -o wide
kubectl get all
kubectl exec 7pzvh -it -c c00 -- /bin/bash
kubectl exec mydeployments-866d84d668-7pzvh -it -c c00 -- /bin/bash
kubectl apply -f deplomentnetwork.yml
vi deplomentnetwork.yml
kubectl get all
kubectl delete -f deplomentnetwork.yml
kubectl get all
kubectl apply -f deplomentnetwork.yml
kubectl get all
kubectl get pods -o wide
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
vi deplomentnetwork.yml
kubectl apply -f deplomentnetwork.yml
vi deplomentnetwork.yml
kubectl apply -f deplomentnetwork.yml
kubectl apply -f service.yml
kubectl get pods -o wide
kubectl get all
kubectl delete -f service.yml
kubectl delete -f deplomentnetwork.yml
kubectl get all
kubectl apply -f deplomentnetwork.yml
vi servicenode.yml
kubectl apply -f servicenode.yml
kubectl get all
kubectl delete -f servicenode.yml
kubectl delete -f deplomentnetwork.yml
kubectl get all
vi deplomentnetwork.yml
kubectl apply -f deplomentnetwork.yml
vi serviceloadbalancer.yml
kubectl apply -f serviceloadbalancer.yml
kubectl get all
kubectl delete -f /mydeployments-fd788cd96-7bx9q
kubectl delete pods mydeployments-fd788cd96-7bx9q
kubectl delete pods mydeployments-fd788cd96-hthbb
kubectl delete pod mydeployments-fd788cd96-mhfdj
kubectl delete pod mydeployments-fd788cd96-xh8h8
kubectl get all
kubectl delete -f serviceloadbalancer.yml
kubectl delete -f deplomentnetwork.yml
kubectl get all
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
kubectl get nodes
vi emptydir.yml
kubectl apply -f emptydir.yml
vi emptydir.yml
kubectl apply -f emptydir.yml
kubectl get nodes
kubectl get pods
kubectl get all
kubectl get pods -0 wide
kubectl get pods -o wide
kubectl get pods
kubectl get pods -o wide
kubectl get all
kubectl exec mypod -c c1 -it -- /bin/bash
kubectl exec mypod -c c2 -it -- /bin/bash
kubectl exec mypod -c c1 -it -- /bin/bash
vi emptydir.yml
kubectl get all
kubectl delete -f emptydir.yml
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl apply -f hostdir.yml 
vi hostdir.yml
kubectl get all
kubectl exec mypod -c c01 -it -- /bin/bash
kubectl get pods -o wide
kubectl exec mypod -c c01 -it -- /bin/bash
kubectl delete -f hostdir.yml
vi myefspv.yml
kubectl delete -f myefspv.yml
vi myefspv.yml
kubectl delete -f myefspv.yml
vi myefspv.yml
kubectl delete -f myefspv.yml
vi myefspv.yml
kubectl delete -f myefspv.yml
vi myefspv.yml
kubectl delete -f myefspv.yml
vi myefspv.yml
kubectl apply -f myefspv.yml
vi myefspv.yml
vi myefspvc.yml
kubectl apply -f myefspvc.yml
vi myefspv.yml
vi myefspvc.yml
vi efsdeploy.yml
kubectl apply -f efsdeploy.yml
vi efsdeploy.yml
kubectl apply -f efsdeploy.yml
vi efsdeploy.yml
kubectl apply -f efsdeploy.yml
vi efsdeploy.yml
kubectl apply -f efsdeploy.yml
kubectl get all
kubectl exec mypod -c app -it -- /bin/bash
kubectl exec efspvdeploy-7cbdfd969b-s87xk -c app -it -- /bin/bash
kubectl get all
kubectl delete pod efspvdeploy-7cbdfd969b-s87xk
kubectl get all
kubectl exec efspvdeploy-7cbdfd969b-2pw8j -c app -it -- /bin/bash
vi myefspv.yml
kubectl apply -f myefspv.yml
vi myefspvc.yml
kubectl apply -f myefspvc.yml
kubectl delete -f myefspv.yml
ls -l
kubectl delete -f myefspv.yml
kubectl delete -f efsdeploy.yml
kubectl delete -f myefspvc.yml
kubectl delete -f myefspv.yml
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
vi livenessprobo.yml
kubectl apply -f livenessprobo.yml
kubectl get pods
kubectl describe pod mypod
vi livenessprobo.yml
kubectl exec mypod -it -- /bin/bash
kubectl describe pod mypod
kubectl get pods
kubectl describe pod mypod
kubectl delete -f livenessprobo.yml
vi redinessprobo.yml
kubectl apply -f redinessprobo.yml
kubectl describe pod mypod
kubectl delete -f 
kubectl delete -f redinessprobo.yml
ls
mv redinessprobo.yml readinessprobo.yml
ls
vi namespace.yml
kubectl apply -f namespace.yml
vi namespace1.yml
kubectl apply -f namespace1.yml
vi namespacepod.yml
kubectl apply -f namespacepod.yml
kubectl delete -f namespacepod.yml
kubectl apply -f namespacepod.yml -n development
kubectl get pods -n development
kubectl get all -n development
kubectl delete -f namespacepod.yml -n development
kubectl get namespaces
kubectl delete namespaces development
kubectl get namespaces
kubectl config set-context $(kubectl config current-context) --namespace=operation
kubectl config view | grep namespace:
kubectl apply -f namespacepod.yml
kubectl get all
kubectl config set-context $(kubectl config current-context) --namespace=default
kubectl config view | grep namespace:
kubectl get pods
kubectl get pods -n operation
kubectl delete namespaces operation
kubectl get ns
exit
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
echo "root" > username.txt
echo "password" > password.txt
ls
kubectl create secret generic mytestsecret --from-file=username.txt --from-file=password.txt
kubectl get secrets
ls
kubectl describe secrets mytestsecret
vi volsecreates.yml
kubectl apply -f volsecreates.yml
vi volsecreates.yml
kubectl apply -f volsecreates.yml
vi volsecreates.yml
kubectl apply -f volsecreates.yml
vi volsecreates.yml
kubectl apply -f volsecreates.yml
vi volsecreates.yml
kubectl apply -f volsecreates.yml
vi volsecreates.yml
kubectl apply -f volsecreates.yml
kubectl get pods
kubectl get all
kubuctl exec myvolsecret -it -- /bin/bash
kubectl exec myvolsecret -it -- /bin/bash
kubectl delete -f volsecreates.yml
vi envsecreates.yml
kubectl apply -f envsecreates.yml
kubectl get all
kubectl exec myvolsecret -it -- /bin/bash
vi username1.yml
vi password1.yml
kubectl delete -f envsecreates.yml
=>kubectl create secret generic mytestsecret --from-file=username1.yml --from-file=password1.yml
=>kubectl create secret generic mytestsecret1 --from-file=username1.yml --from-file=password1.yml
kubectl create secret generic mytestsecret1 --from-file=username1.yml --from-file=password1.yml
kubectl describe secrets mytestsecret1
vi yamlenvsecrete.yml
kubectl apply -f yamlenvsecrete.yml
kubectl get all
kubectl exec myvolsecret -it -- /bin/bash
vi username1.yml
kubectl exec myvolsecret -it -- /bin/bash
vi password1.yml
kubectl delete -f envsecreates.yml
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
vi samplefile
kubectl create configmap mymap --from-file=samplefile
kubectl get configmap
kubectl describe configmap mymap
vi configmap.yml
kubectl apply -f configmap.yml
kubectl get pods
kubectl get all
kubectl exec myvolconfig -it -- /bin/bash
kubectl delete -f configmap.yml
vi configenv.yml
kubectl apply -f configenv.yml
kubectl get all
kubectl exec myenconfig -it -- /bin/bash
kubectl delete -f configenv.yml
kubectl get secrets
kubectl get configmap
kubectl delete configmap mymap
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
eksctl create cluster --name ilango1 --region ap-south-1 --node-type t2.small
eksctl delete cluster ilango1 --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
vi resourcequota.yml
ls
cat namespace.yml
cat namespace1.yml
kubectl apply -f req
kubectl get namespace
kubectl apply -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
vi resourcesquotopad.ynl
mv resourcesquotopad.ynl resourcesquotopad.yml
vi resourcesquotopad.yml
ls
mv resourcesquotopad.yml resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl apply -f resourcesquotapod.yml -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl delete -f resourcequota.yml -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl apply -f resourcequota.yml -n development
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcequota.yml
vi resourcesquotapod.yml
kubectl get pods -n development
kubectl describe resourcequota -n 
kubectl describe resourcequota -n development
kubectl get events -n development --sort-by='.lastTimestamp'
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
vi resourcesquotapod.yml
kubectl delete -f resourcesquotapod.yml -n development
kubectl delete -f resourcesquota.yml -n development
kubectl delete -f resourcequota.yml -n development
vi resourcequota.yml
kubectl apply -f resourcequota.yml -n development
kubectl apply -f resourcesquotapod.yml -n development
kubectl get pods -n development
kubectl delete -f resourcesquotapod.yml -n development
kubectl apply -f resourcequota.yml -n development
kubectl get pods -n development
vi limitrange.yml
kubectl apply -f limitrange.yml -n development
vi limitrange.yml
kubectl apply -f limitrange.yml -n development
vi limitrangepod.yml
kubectl apply -f limitrangepod.yml -n development
vi limitrangepod.yml
kubectl apply -f limitrangepod.yml -n development
kubectl get pods -n development
vi limitrangepod.yml
vi limitrange.yml
vi limitrangepod.yml
kubectl get pods -n development
kubectl delete -f limitrangepod.yml -n development
kubectl get pods -n development
vi limitrangepod.yml
kubectl apply -f limitrangepod.yml -n development
kubectl get events -n development --sort-by='.lastTimestamp'
kubectl delete -f resourcequota.yml -n development
kubectl apply -f limitrangepod.yml -n development
kubectl get pods -n development
kubectl get events -n development --sort-by='.lastTimestamp'
kubectl delete -f limitrangepod.yml -n development
kubectl apply -f limitrangepod.yml -n development
kubectl get pods -n development
kubectl delete -f limitrangepod.yml -n development
vi jobobject.yml
kubectl apply -f jobobject.yml -n development
vi jobobject.yml
kubectl apply -f jobobject.yml -n development
kubectl get pods -n development
vi parallelismpod.yml
kubectl apply -f parallelismpod.yml -n development
vi parallelismpod.yml
kubectl apply -f parallelismpod.yml -n development
vi parallelismpod.yml
kubectl apply -f parallelismpod.yml -n development
kubectl get pods -n development
kubectl delete -f parallelismpod.yml -n development
kubectl delete -f jobobject.yml -n development
kubectl get pods -n development
vi cronjobpod.yml
kubectl apply -f cronjobpod.yml -n development
kubectl get pods -n development
vi cronjobpod.yml
kubectl get pods -n development
eksctl delete cluster ilango --region ap-south-1
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
kubectl get pods
vi initpod.yml
kubectl apply -f initpod.yml
kubectl get pods
kubectl exec mypod -it -c c2 -- /bin/bash
kubectl exec myenconfig -it -c c2 -- /bin/bash
kubectl delete -f initpod.yml
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
kubectl top node
mkdir myhpa
cd myhpa/
vi 01.deployement.yml
mv 01.deployement.yml 01_deployement.yml
ls
vi 02_service.yml
vi 03_hpa.yml
ls
vi 03_hpa.yml
kubectl apply -f 01_deployement.yml
kubectl apply -f 02_service.yml 
kubectl apply -f 03_hpa.yml 
vi 03_hpa.yml
kubectl apply -f 03_hpa.yml 
vi 03_hpa.yml
kubectl apply -f 03_hpa.yml 
vi 03_hpa.yml
kubectl apply -f 03_hpa.yml 
kubectl get pods
kubectl run -i --tty load-generator --rm --image=busybox --restrat=Never -- /bin/sh -c "while sleep 0.01; do wget -q -0- http://hpa-demo-deployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -0- http://hpa-demo-deployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl get hpa
kubectl get pods
kubectl get hpa
kubectl get pods
kubectl get hpa
kubectl get pods
kubectl get hpa
kubectl get pods
kubectl get hpa
kubectl get pods
kubectl get hpa -w
kubectl get pods
ls
cd h
cd myhpa/
ls
cat 03_hpa.yml 
cd myhpa/
kubectl delete -f 03_hpa.yml
kubectl delete -f 02
kubectl delete -f 02_service.yml
kubectl delete -f 01_deployement.yml 
kubectl get all
cd..
cd ..
kubectl get pods
eksctl delete cluster ilango --region ap-south-1
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
yum install git -y
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3
chmod 700 get_helm.sh
./get_helm.sh
helm version
helm repo list
eksctl delete cluster ilango --region ap-south-1
helm version
eksctl create cluster --name ilango --region ap-south-1 --node-type t2.small
 helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo remove bitnami https://charts.bitnami.com/bitnami 
helm repo list
helm repo add stable https://charts.bitnami.com/bitnami
helm repo list
helm search repo jenkin
helm search repo mysql
helm install demo-mysql stable/mysql
kubectl get pods
kubectl get all
helm pull stable/mysql
ls
tar -xvzf mysql-14.0.3.tgz
ls
cd mysql
ls
cd templates/
ls
vi role.yaml
helm list
helm uninstall demo-mysql
kubectl get all
cd ..
ls
helm create ilango
cd ilango/
ls
rm -rf *
ls
vi deployhttpd.yml
vi service.yml
cd ..
helm list
helm install mykarthi ilango
ls
cd ilango
ls
cd ..
rm -rf ilango
ls
helm create ilango
cd ilango/
ls
cd templates/
ls
rm -rf *
vi deplohttpd.yml
vi service.yml
cd ..
helm install myilango ilango
cd ilango
cd templates/
ls
mv deplohttpd.yml deployhttpd.yml 
vi deployhttpd.yml
c ..
cd ..
helm install myilango ilango
helm uninstall myilango
helm install myilango ilango
kubectl get all
helm uninstall myilango
kubectl get all
helm install myilango ilango
kubectl get all
helm uninstall myilango
cd ilango/
cd templates/
ls
vi deployhttpd.yml 
vi service.yml 
cd ..
helm install myilango ilango
kubectl get all
kubectl describe svc myservice
kubectl get svc -A | grep LoadBalancer
helm uninstall myilango
cd ilango/
cd templates/
vi deployhttpd.yml
vi service.yml
cd ..
helm install myilango ilango
kubectl get all
helm uninstall myilango
cd ilango/
cd templates/
vi deployhttpd.yml
vi service.yml
cd ..
helm install myilango ilango
kubectl get al
kubectl get pods -O- wide
kubectl get pods -0- wide
kubectl get pods -o wide
helm uninstall myilango
helm repo remove stable
ls
rm -rf mysql-14.0.3.tgz
ls
eksctl delete cluster ilango --region ap-south-1
