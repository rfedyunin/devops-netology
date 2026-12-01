# Домашнее задание к занятию «Хранение в K8s» - Федюнин Р.Ю.

------

## Задание 1. Volume: обмен данными между контейнерами в поде
### Задача

Создать Deployment приложения, состоящего из двух контейнеров, обменивающихся данными.

### Шаги выполнения
1. Создать Deployment приложения, состоящего из контейнеров busybox и multitool.
2. Настроить busybox на запись данных каждые 5 секунд в некий файл в общей директории.
3. Обеспечить возможность чтения файла контейнером multitool.


Ссылка на манифест: [deployment](./files/containers-data-exchange.yaml)

![img_1](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_3_1.jpg)
![img_2](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_3_2.jpg)
![img_3](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_3_3.jpg)

![img_4](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_3.jpg)



------

## Задание 2. PV, PVC
### Задача
Создать Deployment приложения, использующего локальный PV, созданный вручную.

### Шаги выполнения
1. Создать Deployment приложения, состоящего из контейнеров busybox и multitool, использующего созданный ранее PVC

2. Создать PV и PVC для подключения папки на локальной ноде, которая будет использована в поде.
![img_5](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2.jpg)
![img_6](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_2.jpg)
![img_7](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_22.jpg)

3. Продемонстрировать, что контейнер multitool может читать данные из файла в смонтированной директории, в который busybox записывает данные каждые 5 секунд.

![img_8](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_33.jpg)
![img_9](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_333.jpg)
![img_10](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_3333.jpg)

4. Удалить Deployment и PVC. Продемонстрировать, что после этого произошло с PV. Пояснить, почему. (Используйте команду `kubectl describe pv`).
![img_11](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_4.jpg)
![img_12](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_4_2.jpg)

После удаления Deployment и PVC объект PV local-pv не был удалён, а перешёл в статус Released. Причина — политика reclaim (persistentVolumeReclaimPolicy: Retain), заданная в манифесте PV. Политика Retain означает, что Kubernetes не удаляет PV и не очищает данные на носителе после освобождения claim: PV сохраняет ссылку на удалённый PVC (Claim: default/local-pvc) и помечается как Released. Автоматического возврата в Available не происходит — чтобы использовать PV повторно, его нужно вручную очистить (kubectl delete pv + пересоздать) или настроить новый claim. Именно поэтому данные на диске (/data/pv-data) тоже сохранились.

5. Продемонстрировать, что файл сохранился на локальном диске ноды. Удалить PV.  Продемонстрировать, что произошло с файлом после удаления PV. Пояснить, почему.
![img_13](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_5.jpg)
![img_14](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23_2_5_2.jpg)

После удаления объекта PV local-pv файл /data/pv-data/data.txt остался на локальном диске ноды. Причина — тип тома hostPath: это «голый» каталог на хосте, и Kubernetes не управляет жизненным циклом файлов в нём. Удаление PV — это удаление записи в API Kubernetes, а не удаление данных с диска. Политика Retain также не предполагает очистки носителя. Поэтому данные сохраняются до тех пор, пока их не удалить вручную (например, sudo rm -rf /data/pv-data/data.txt). Автоматическое удаление произошло бы только при динамическом провижининге с политикой Delete.


Ссылка на манифест: [deployment1](./files/pv-pvc.yaml)



------

## Задание 3. StorageClass
### Задача
Создать Deployment приложения, использующего PVC, созданный на основе StorageClass.

### Шаги выполнения

1. Создать Deployment приложения, состоящего из контейнеров busybox и multitool, использующего созданный ранее PVC.
2. Создать SC и PVC для подключения папки на локальной ноде, которая будет использована в поде.
![img_15](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23__3.jpg)
![img_16](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23__3_2.jpg)

3. Продемонстрировать, что контейнер multitool может читать данные из файла в смонтированной директории, в который busybox записывает данные каждые 5 секунд.
![img_17](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_3_storage_in_k8s/img/23__3_3.jpg)



Ссылка на манифест: [deployment2](./files/sc.yaml)
