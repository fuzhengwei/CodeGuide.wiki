MS SEAL - MACOX 10.15.4 编译

# GitHub 地址
	https://github.com/microsoft/SEAL

# 编译流程

0. 下载源码
	
	```java
	1.	git clone https://github.com/microsoft/SEAL
	2.	git checkout 3.4.5
	```
	
1. 	Mac  编译准备

	```java
	1. 	安装 Xcode 最新版
	2. 	安装 cmake  -> brew install cmake
	3. 	验证 cmake(>=3.12) 和 g++(>=6.0) 或者 clang++(>=5/0) 版本,Mac Xcode toolchain(>=9.3）
		-	cmake -version 		=> 	cmake version 3.17.0
		-	clang++ --version  	=>	Apple clang version 11.0.3 (clang-1103.0.32.29)
	```
	
2. 	编译主程序

	```java
	cd native/src
	mkdir build
	cd build
	cmake ..
	make
	cd ../../..
	```

	**编译完成**
	
	```java
	[ 97%] Building CXX object CMakeFiles/seal.dir/seal/util/ztools.cpp.o
	[100%] Linking CXX static library /Users/Tao/tao/getui/lab/SEAL/native/lib/libseal-3.4.a
	[100%] Built target seal
	```

3.	编译测试用例

	```java
	cd native/examples
	mkdir build
	cd build
	cmake ..
	make
	cd ../../..
	```

4.	编译单元测试

	```java
	git submodule update --init
	cd native/tests
	mkdir build
	cd build
	cmake ..
	make
	cd ../../..
	```

5.	运行单元测试

	```java
	native/bin/sealtest
	```

	**测试结果**
	
	```java
	[----------] Global test environment tear-down
	[==========] 239 tests from 39 test suites ran. (2248 ms total)
	[  PASSED  ] 239 tests.
	```


# 问题处理
	
1.	error: unknown type name 'uint8_t'
		
	```java	
	ref => https://stackoverflow.com/questions/46872922/broken-c-std-libraries-on-macos-high-sierra-10-13
	resolved => 
	```
	
	- environment
	
		```java	
		# C++
		export CPLUS_INCLUDE_PATH="/usr/local/include:${CPLUS_INCLUDE_PATH}"
		export CPLUS_INCLUDE_PATH="${HOME}/workplace/third-party/utfcpp/source:${CPLUS_INCLUDE_PATH}"
		export CPLUS_INCLUDE_PATH="${HOME}/workplace/third-party/GSL/include:${CPLUS_INCLUDE_PATH}"
		export CPLUS_INCLUDE_PATH="${HOME}/workplace/third-party/variant/include:${CPLUS_INCLUDE_PATH}"
		# library directory
		export LD_LIBRARY_PATH="/usr/local/lib:${LD_LIBRARY_PATH}"
		```

	- remove old c/c++ header
	
		```java	
		sudo mv  /usr/local/include /usr/local/include_old
		```