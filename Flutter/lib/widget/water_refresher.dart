import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';


ClassicFooter get waterClassicFooter =>
    const ClassicFooter(
      textStyle: TextStyle(color: Colors.white),
      idleText: '上拉加载',
      canLoadingText: '松开加载数据',
      loadingText: '加载中...',
      loadingIcon: SizedBox(
        width: 15,
        height: 15,
        child: CircularProgressIndicator(
          strokeWidth: 2.0,
          color: Colors.white,
        ),
      ),
      canLoadingIcon:
      Icon(Icons.autorenew, color: Colors.white),
      idleIcon:
      Icon(Icons.arrow_upward, color: Colors.white),
    );

ClassicHeader get waterClassicHeader =>
    const ClassicHeader(
      textStyle: TextStyle(color: Colors.white),
      idleText: '下拉加载',
      releaseText: '松开加载数据',
      refreshingText: '加载中...',
      completeText: '加载完成',
      refreshingIcon: SizedBox(
        width: 15,
        height: 15,
        child:  CircularProgressIndicator(
          strokeWidth: 2.0,
          color: Colors.white,
        ),
      ),
      failedIcon:  Icon(Icons.error, color: Colors.white),
      completeIcon:  Icon(Icons.done, color: Colors.white),
      idleIcon:  Icon(Icons.arrow_downward, color: Colors.white),
      releaseIcon:  Icon(Icons.refresh, color: Colors.white),
    );