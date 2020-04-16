# 常用git命令总结
 
## 1)下载终端
 
*  iterm2
 
```
https://iterm2.com
```
 
*  oh my zsh
 
```
http://ohmyz.sh
```
 
## 2)提交更改常用命令
 
*  查看当前git状态
 
```
git status 或者  gst
```
*  将当前更改添加到暂存区
 
```
git add .
```
 
*  写提交日志(xxx是提交日志内容，如你增加了图片等)
 
```
git commit -m "xxx"
```
 
*  推送本地修改到远程服务器
 
```
git push
```
 
*  丢弃到本地所有更改
 
```
git stash -u && git stash clear
```
 
*  去掉已经在.gitignore中托管的文件
 
```
git rm -r --cached 文件或者文件夹名字
```
 
* 查看暂存区一个文件的更改更改内容
 
```
git diff 文件名字
```
 
* 查看一个文件历史更改
 
```
git log -p filename
```
 
* 查看某个人所有提交记录(以我自己为例)
 
```
git log --author=jianan3
```
 
## 3)分支操作
 
*  查看当前工作目录在哪个分支
 
```
git branch
```
 
*  切换分支(如切换到dev分支)
 
```
git checkout dev
```
 
*  查看远程git仓库地址
 
```
git remote show origin
```
 
*  创建一个分支dev，并且推送到远程服务器
 
```
git checkout -b dev && git push origin dev && git branch --set-upstream-to=origin/dev dev
```
 
*  删除本地及其远程的test分支
 
```
git branch -D test && git push origin :test
```
*  merge分支  增加 --squash选项 合并远程的dev分支到当前分支
 
```
git merge --squash dev
```
 
## 4)高级用法
*  stash的用法
 
```
git stash       //隐藏修改     这样可以起一个名字   git stash save "aaa" 
git stash list  //查看修改列表
git stash pop   //恢复修改(也就是可以查看到更改)
```
 
## 5)其它
*  首次使用查看状态中文乱码的解决
 
```
git config --global core.quotepath false
```
 
*  git提交不上设置
 
```
git config --global user.name xxx
git config --global user.email xxx@vipkid.com.cn
git config --global --list
```

## 结合oh my zsh这个神器奥