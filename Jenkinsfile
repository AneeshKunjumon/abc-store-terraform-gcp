```groovy
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform --version'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                withCredentials([file(
                    credentialsId: 'gcp-terraform-service-account',
                    variable: 'GOOGLE_APPLICATION_CREDENTIALS'
                )]) {
                    sh 'terraform plan'
                }
            }
        }
    }
}
```
