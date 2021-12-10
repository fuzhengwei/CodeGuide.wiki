**[:memo: 首页]()**

**:earth_asia: 知识星球**：[码农会锁](https://t.zsxq.com/jAi2nUf)

<div align="center">
    <img src="https://bugstack.cn/images/personal/xingqiu.png" width="180px">
</div>

**实战项目**：「[`DDD+RPC分布式抽奖系统`](https://bugstack.cn/md/project/lottery/Part-2/%E7%AC%AC01%E8%8A%82%EF%BC%9A%E5%BC%80%E7%AF%87%E4%BB%8B%E7%BB%8D.html)」、专属小册、问题解答、简历指导、架构图稿、视频课程

**:dragon_face: 头条**

- [💥 `🎁 Lottery 抽奖系统`](https://t.zsxq.com/jAi2nUf) - 基于领域驱动设计的四层架构的互联网分布式开发实践
- [`小傅哥的《重学 Java 设计模式》`](https://item.jd.com/13218336.html) - 全书彩印、重绘类图、添加内容
- [`⭐小傅哥的《Java 面经手册》`](https://download.csdn.net/download/Yao__Shun__Yu/14932325) - 全书5章29节，417页11.5万字，完稿&发版
- [`小傅哥的《手撸 Spring》`](https://download.csdn.net/download/Yao__Shun__Yu/21009038) - 通过带着读者手写简化版 Spring 框架，了解 Spring 核心原理
- [`🌈小傅哥的《SpringBoot 中间件设计和开发》`](https://juejin.cn/book/6940996508632219689) - 小册16个中间件开发30个代码库

**⛳ 目录**

1. [源码](#1-%E6%BA%90%E7%A0%81) - :octocat: 公众号：[`bugstack虫洞栈`](https://bugstack.cn/images/personal/qrcode.png) 文章所涉及到的全部开源代码
2. [Java](#2-java)
    - [2.1 面经手册](#21-%E9%9D%A2%E7%BB%8F%E6%89%8B%E5%86%8C---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB) 
    - [2.2 用Java实现JVM](#22-%E7%94%A8java%E5%AE%9E%E7%8E%B0jvm---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [2.3 基础技术](#23-%E5%9F%BA%E7%A1%80%E6%8A%80%E6%9C%AF---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
3. [Spring](#3-spring)
    - [3.1 Spring 手撸专栏](#31-spring-%E6%89%8B%E6%92%B8%E4%B8%93%E6%A0%8F---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [3.2 Spring Cloud](#32-spring-cloud---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [3.3 源码分析(Mybatis、Quartz)](#33-%E6%BA%90%E7%A0%81%E5%88%86%E6%9E%90mybatisquartz---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
4. [面向对象](#4-%E9%9D%A2%E5%90%91%E5%AF%B9%E8%B1%A1)
    - [4.1 设计模式](#41-%E8%AE%BE%E8%AE%A1%E6%A8%A1%E5%BC%8F---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [4.2 系统结构](#42-%E7%B3%BB%E7%BB%9F%E7%BB%93%E6%9E%84---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [4.3 开发规范&事故](#43-%E5%BC%80%E5%8F%91%E8%A7%84%E8%8C%83%E4%BA%8B%E6%95%85---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
5. [中间件](#5-%E4%B8%AD%E9%97%B4%E4%BB%B6)
    - [5.1 SpringBoot 中间件开发](#51-springboot-%E4%B8%AD%E9%97%B4%E4%BB%B6%E5%BC%80%E5%8F%91---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [5.2 IDEA-Plugin](#52-idea-plugin---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
6. [Netty 4.x](#6-netty-4x)
    - [6.1 基础入门篇](#61-%E5%9F%BA%E7%A1%80%E5%85%A5%E9%97%A8%E7%AF%87---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [6.2 中级拓展篇](#62-%E4%B8%AD%E7%BA%A7%E6%8B%93%E5%B1%95%E7%AF%87---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [6.3 高级应用篇](#63-%E9%AB%98%E7%BA%A7%E5%BA%94%E7%94%A8%E7%AF%87---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [6.4 源码分析篇](#64-%E6%BA%90%E7%A0%81%E5%88%86%E6%9E%90%E7%AF%87---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
7. [字节码编程](#7-%E5%AD%97%E8%8A%82%E7%A0%81%E7%BC%96%E7%A8%8B)
    - [7.1 框架](#71-%E6%A1%86%E6%9E%B6---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [7.2 全链路监控](#72-%E5%85%A8%E9%93%BE%E8%B7%AF%E7%9B%91%E6%8E%A7---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [7.3 文档(ASM-DOC)](#73-%E6%96%87%E6%A1%A3asm-doc---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
8. [💯实战项目](https://github.com/fuzhengwei/CodeGuide/wiki#8-%E5%AE%9E%E6%88%98%E9%A1%B9%E7%9B%AE)
    - [IM Netty 仿PC端微信](https://github.com/fuzhengwei/CodeGuide/wiki#81-im-netty-%E4%BB%BFpc%E7%AB%AF%E5%BE%AE%E4%BF%A1---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [SpringBoot 中间件设计和开发](https://github.com/fuzhengwei/CodeGuide/wiki#82-springboot-%E4%B8%AD%E9%97%B4%E4%BB%B6%E8%AE%BE%E8%AE%A1%E5%92%8C%E5%BC%80%E5%8F%91---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
    - [Lottery 分布式抽奖系统](https://github.com/fuzhengwei/CodeGuide/wiki#83-lottery-%E5%88%86%E5%B8%83%E5%BC%8F%E6%8A%BD%E5%A5%96%E7%B3%BB%E7%BB%9F---%E5%9C%A8%E7%BA%BF%E9%98%85%E8%AF%BB)
9. [部署 Dev-Ops](#9-部署---在线阅读)    
10. [📚PDF 下载](#10-pdf-下载)
11. [关于](#11-关于)
    - [11.1 关于自己](#111-关于自己---在线阅读)
    - [11.2 关于学习](#112-关于学习---在线阅读)
    - [11.3 关于工作](#113-关于工作---在线阅读)

**:kiss: 精选**

- [`值得一看的好书✨✨✨`](https://github.com/fuzhengwei/CodeGuide/wiki/%E5%80%BC%E5%BE%97%E4%B8%80%E7%9C%8B%E7%9A%84%E5%A5%BD%E4%B9%A6)
- [`值得一看的博客`](https://github.com/fuzhengwei/CodeGuide/wiki/HotBlog)
- [`谢飞机简历模板`](https://github.com/fuzhengwei/CodeGuide/wiki/%E8%B0%A2%E9%A3%9E%E6%9C%BA%E7%AE%80%E5%8E%86%E6%A8%A1%E6%9D%BF.md)
- [`程序员们的愿望` **5年后** :monkey_face:](https://github.com/fuzhengwei/CodeGuide/issues/111)

**:feet: 友链**

- [`JavaGuide` - Java学习+面试指南](https://github.com/Snailclimb/JavaGuide)
- [`bestJavaer` - 程序员学习教程](https://github.com/crisxuan/bestJavaer)
- [`JavaBooks` - 程序员常读书单](https://github.com/itwanger/JavaBooks)
- [`mall` - 一整套电商系统](https://github.com/macrozheng/mall)

### [转载分享](#12-%E8%BD%AC%E8%BD%BD%E5%88%86%E4%BA%AB)

建立本开源项目的初衷是基于个人学习与工作中对 Java 相关技术栈的总结记录，在这里也希望能帮助一些在学习 Java 过程中遇到问题的小伙伴，如果您需要转载本仓库的一些文章到自己的博客，请按照以下格式注明出处，谢谢合作。

```java
作者：小傅哥
链接：https://bugstack.cn
来源：bugstack虫洞栈
```

### [参与贡献](#13-参与贡献)

2021年10月24日，`小傅哥` 的文章全部开源到代码库 [`CodeGuide`](https://github.com/fuzhengwei/CodeGuide) 中，与同好同行，一起进步，共同维护。

我自己的个人精力毕竟有限，经常需要对粉丝伙伴对文章的提问进行处理，但随着文章越来越多，可分配的时间越来越少，维护的效率会有所下降，因此希望大家可以共同参与到 CodeGuide 的维护中。**维护这样一个 6.2k star 的项目还是非常有意义的**

**如何参与到项目的维护呢？**

这里我提供 3 种方式：

1. **提出 `Issue`** ：在 Issue 中指出你觉得需要改进/完善的地方(能够独立解决的话，可以在提出 Issue 后再提交 `PR` )。
2. **处理 `Issue`** : 帮忙处理一些待处理的 `Issue`。
3. **提交 `PR`**： 对于错别字/笔误这类问题可以直接提交`PR`，无需提交`Issue` 确认。

详细参考：[CodeGuide 贡献指南](https://github.com/fuzhengwei/CodeGuide/issues/260) - 非常感谢你的支持，这里会留下你的足迹

### [与我联系 :love_letter:](#14-与我联系)

- **加群交流** 本群的宗旨是给大家提供一个良好的技术学习交流平台，所以杜绝一切广告！由于微信群人满 100 之后无法加入，请扫描下方二维码先添加作者 “小傅哥” 微信(fustack)，备注：加群。

<div align="center">
    <img src="https://bugstack.cn/images/personal/fustack.png" width="180px">
    <div>微信：fustack</div>
</div>

<br/>

- **公众号(bugstack虫洞栈)** - 沉淀、分享、成长，专注于原创专题案例，以最易学习编程的方式分享知识，让自己和他人都能有所收获。

<div align="center">
    <img src="https://bugstack.cn/images/personal/qrcode.png" width="180px">
    <div>公众号：bugstack虫洞栈</div>
</div>

### [致谢](#15-致谢)

感谢以下人员对本仓库做出的贡献或者对小傅哥的赞赏，当然不仅仅只有这些贡献者，这里就不一一列举了。如果你希望被添加到这个名单中，并且提交过 Issue 或者 PR，请与我联系。