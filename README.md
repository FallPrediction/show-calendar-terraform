# 架構圖
![架構圖](架構圖.jpg)
- 前端放置於 CloudFront
- 後端分別放在兩個 private subnet 的 EC2 instance 中
- ALB 僅接收來自 CloudFront 的流量，透過檢查自訂 header 達成
- 利用 CodeDeploy 部署前後端專案
- 設置 Bastion 方便安裝服務、部署和排錯
