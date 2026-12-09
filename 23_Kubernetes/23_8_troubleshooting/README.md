# Домашнее задание к занятию Troubleshooting - Федюнин Р.Ю.

### Задание. При деплое приложение web-consumer не может подключиться к auth-db. Необходимо это исправить

1. Установить приложение по команде:
```shell
kubectl apply -f https://raw.githubusercontent.com/netology-code/kuber-homeworks/main/3.5/files/task.yaml
```
2. Выявить проблему и описать.
3. Исправить проблему, описать, что сделано.
4. Продемонстрировать, что проблема решена.


### Правила приёма работы

1. Домашняя работа оформляется в своём Git-репозитории в файле README.md. Выполненное домашнее задание пришлите ссылкой на .md-файл в вашем репозитории.
2. Файл README.md должен содержать скриншоты вывода необходимых команд, а также скриншоты результатов.
3. Репозиторий должен содержать тексты манифестов или ссылки на них в файле README.md.

### Ответ
Выявить проблему и описать.

При первом запуске web-consumer не стартовал из-за ImagePullBackOff: образ radial/busyboxplus:curl использует schema 1 image manifest, который containerd больше не поддерживает. Образ заменён на curlimages/curl:8.11.1.

Ссылка: [task](./files/task.yaml)


После установки приложения поды web-consumer (namespace web) и auth-db (namespace data) запустились, но web-consumer не может подключиться к auth-db.
В логах web-consumer повторяется curl: (6) Could not resolve host: auth-db.
Причина — разные namespace: web-consumer и auth-db находятся в разных namespace (web и data), а в команде curl используется короткое имя auth-db. Kubernetes DNS резолвит короткие имена только в пределах своего namespace, поэтому из web имя auth-db не находится. Проверка nslookup auth-db из пода web-consumer даёт NXDOMAIN, а nslookup auth-db.data.svc.cluster.local резолвится в ClusterIP 10.152.183.122, и curl auth-db.data.svc.cluster.local возвращает HTML nginx.
Проблема в имени/namespace

![img_1](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_8_troubleshooting/img/27_8_1.jpg)
![img_2](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_8_troubleshooting/img/27_8_2.jpg)
![img_3](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_8_troubleshooting/img/27_8_3.jpg)


Исправить проблему, описать, что сделано.
Продемонстрировать, что проблема решена.

Создан Service auth-db в namespace web типа ExternalName, указывающий на auth-db.data.svc.cluster.local. Это позволяет web-consumer использовать короткое имя auth-db, не меняя команду curl
Ссылка: [auth-db-external](./files/auth-db-external.yaml)

![img_4](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_8_troubleshooting/img/27_8_4.jpg)
![img_5](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_8_troubleshooting/img/27_8_5.jpg)