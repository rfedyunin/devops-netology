# Домашнее задание к занятию «Helm» - Федюнин Р.Ю.

------

### Задание 1. Подготовить Helm-чарт для приложения

1. Необходимо упаковать приложение в чарт для деплоя в разные окружения.
2. Каждый компонент приложения деплоится отдельным deployment’ом или statefulset’ом.
3. В переменных чарта измените образ приложения для изменения версии.

### Ответ
![img_1](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_5_helm/img/23_5_1.jpg)

------
### Задание 2. Запустить две версии в разных неймспейсах

1. Подготовив чарт, необходимо его проверить. Запуститe несколько копий приложения.
2. Одну версию в namespace=app1, вторую версию в том же неймспейсе, третью версию в namespace=app2.
3. Продемонстрируйте результат.


### Ответ

![img_2](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_5_helm/img/23_5_2.jpg)
![img_3](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_5_helm/img/23_5_3.jpg)
![img_4](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_5_helm/img/23_5_4.jpg)
![img_5](https://github.com/rfedyunin/devops-netology/blob/main/23_Kubernetes/23_5_helm/img/23_5_5.jpg)

Ссылка: [Chart](./files/Chart.yaml)

Ссылка: [deployment](./files/deployment.yaml)

Ссылка: [service](./files/service.yaml)

Ссылка: [values](./files/values.yaml)