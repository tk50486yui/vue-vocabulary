# vue-vocabulary

日文單字管理介面，透過標籤、類別、文章及群組管理，實現單字的多功能備忘錄。

搭配後端 API：[Laravel 版本（新）](https://github.com/tk50486yui/laravel-vocabulary.git)

----
### 開發目的

寫一套方便自己學習日文的網站，以自身需求打造舒服的操作體驗。

順便練習 Typescript 撰寫 Vue 3，並使用 Vite 和 Vuex 進行純前端開發，最後完成 Docker 環境部署。

----
### 主要套件

``` 
    vue3
    vite
    vue-router 
    vuex
    typescript
    axios
``` 

----
### Docker Compose 設定 API 網址

先在專案根目錄安裝依賴並執行 `npm run build`。Compose 會掛載專案目錄，Nginx 直接提供 `dist` 內的檔案。

```sh
API_URL=http://localhost:4000 docker compose up -d --build
```

開啟 `http://localhost:8088/vue-vocabulary/`。一般請求和單字檔案上傳都會使用 `API_URL`。請填入瀏覽器可連線的公開網址，也可以在專案的 `.env` 設定 `API_URL=http://localhost:4000`。

更換網址時，只需重新建立容器，無須重新執行 `npm run build`。

```sh
API_URL=http://localhost:5000 docker compose up -d --force-recreate
curl http://localhost:8088/vue-vocabulary/runtime-config.js
```

重新整理頁面後，請求會改用 `http://localhost:5000`。若未設定 `API_URL` 或值為空，會沿用建置時的 `VITE_API_BASE_URL`。容器不會修改 `.env` 或 `dist`。

----
### 目錄架構
```    
+ vue-vocabulary
    ├─ nginx              //  nginx.conf
    └─ src                //  主程式目錄
        ├─ api            //  宣告 API 與攔截器
        ├─ assets
        ├─ components     //  Vue Component
        ├─ interfaces     //  Interface
        ├─ libs           //  Library
        ├─ plugins
        ├─ repositories   //  API 接口
        ├─ router
        ├─ stores         //  Vuex
        │   └─modules     //  Vuex 資料儲存區
        ├─ views          //  Vue Component
        ├─ App.vue        //  Root Component
        └─ main.ts        //  主程式入口
```

----
### 版面元件

[Ant Design Vue](https://www.antdv.com/docs/vue/introduce) （v4.x）

[Element Plus](https://element-plus.org/en-US/)

----
### 版面樣式

基礎版型是使用 [Colorlib](https://colorlib.com/) 所提供的樣板，並進行響應式設計，整體呈現以網頁為主。

----
### 主題顏色

網站主要顏色為深色模式，可切換成明亮模式。主題顏色是透過 SCSS 來管理切換。

----
### Demo

![單字總覽1](docs/1.PNG)

![單字總覽2](docs/2.PNG)

![單字總覽3](docs/3.PNG)