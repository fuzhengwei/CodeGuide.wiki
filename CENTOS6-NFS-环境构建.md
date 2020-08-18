#  CENTOS6 NFS 环境构建

## nfs server =>

NFS Server 搭建， CENTOS6

1. 	安装NFS组建
	yum install nfs-utils nfs-utils-lib
	yum install portmap

	配置 NFS 自启动权限
	sudo chkconfig --level 35 nfs on 
	启动 NFS 服务
	sudo service nfs restart


2. 	配置挂载路径及权限
	sudo mkdir /app/data/nfs
      	sudo chown app:app /app/data/nfs
      	sudo chmod 777 /app/data/nfs
	
3. 	配置 NFS Server
	
	1. 配置 NFS 共享目录访问权限
	sudo vi /etc/exports
	/app/data/nfs 0.0.0.0/0.0.0.0(rw,sync,no_root_squash)
	2. 使 NFS 配置生效并查看
	exportfs -ra （使生效）
	exportfs -v  （查看）
	
	3. 查看 NFS 访问日志
	sudo tailf  /var/log/messages

## nfs client =>
NFS 客户端

1.	check nfs
	检查 可用 NFS 共享目录
	showmount -e 192.168.11.9
2.	mount nfs
	挂载 NFS 共享目录
	sudo mkdir /app/neo4j_0730
	chmodd +777 /app/neo4j_0730
	mount -v -t nfs 192.168.11.9:/app/data/nfs /app/neo4j_0730/


3.	umount nfs
	卸载 NFS
	umount /app/neo4j_0730/

	