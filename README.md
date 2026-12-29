# 徐州旅游网站与内容管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/53162) · [GitHub](https://github.com/ouyangxiaobai/xuzhou-tourism-servlet) · [Gitee](https://gitee.com/asdfasdasdfe/xuzhou-tourism-servlet)

网站用轮播图、图文列表和详情页展示徐州旅游与地方美食。后台通过 BannerAdd、BannerEdit 和 BannerList 维护轮播内容，数据访问由 DbUtil 统一连接。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 旅游门户

![旅游门户](docs/1.jpg)

### 地方美食

![地方美食](docs/2.jpg)

### 城市资讯

![城市资讯](docs/3.jpg)

### 后台内容列表

![后台内容列表](docs/4.jpg)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 10 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE trav_cms CHARACTER SET utf8mb4;
USE trav_cms;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 在 [连接配置](src/com/trav/cms/util/db.properties) 填写 USER、PWD 并核对 URL。前台访问 index.jsp，后台入口是 admin/login.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/travel`，访问 `http://localhost:8080/travel/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

用自有图片建立一条旅游资讯，发布后查看首页摘要和详情。修改轮播排序，再检查首页展示顺序。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
commons-beanutils.jar
commons-collections-3.1.jar
commons-lang.jar
commons-logging.jar
ezmorph-1.0.6.jar
jsmartcom_zh_CN.jar
json-lib-2.2.2-jdk15.jar
json-lib-2.2.3-jdk15.jar
jstl-1.2.jar
log4j-1.2.17.jar
mysql-connector-java-5.1.19-bin.jar
standard-1.1.2.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
