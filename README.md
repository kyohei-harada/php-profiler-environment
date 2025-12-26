# php-profiler-environment

これは cachegrind.out ファイルを可視化できるツールである [kcachegrind](https://kcachegrind.github.io/html/Home.html) 
をコンテナで動かす為のコンテナ実行環境です。  

Windows&WSL2 の環境で実行する想定なので、X11 転送設定は含んでいません。  
必要に応じて DISPLAY 環境変数を設定下さい。  

## 実行方法
```bash
dbus-run-session kcachegrind
```
