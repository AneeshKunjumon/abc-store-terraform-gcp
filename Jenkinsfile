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

        // ADD THE NEW STAGES BELOW THIS LINE

        stage('Approve Terraform Apply') {
            steps {
                input message: 'Do you want to create the GCP VM?',
                      ok: 'Approve'
            }
        }

        stage('Terraform Apply') {
            steps {
                withCredentials([file(
                    credentialsId: 'gcp-terraform-service-account',
                    variable: 'GOOGLE_APPLICATION_CREDENTIALS'
                )]) {
                    sh 'terraform apply -auto-approve'
                }
            }
        }

        // NEW STAGES END HERE
    }
}
