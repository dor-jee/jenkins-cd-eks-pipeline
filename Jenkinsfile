#!/usr/bin.env groovy

pipeline {   
    agent any
    stages {
        stage("build app") {
            steps {
                script {
                    echo "build the application..."

                }
            }
        }
        stage("build image") {
            steps {
                script {
                    echo "Build image..."
                }
            }
        }

        stage("deploy") {
            environment {
                AWS_SECRET_ACCESS_KEY = credentials('jenkins_aws_secret_access_key')
                AWS_ACCESS_KEY_ID = credentials('jenkins_aws_access_key_id')
                AWS_REGION = 'eu-central-2'
                AWS_DEFAULT_REGION = 'eu-central-2'
            }
            steps {
                script {
                    echo "Deploying the Docker image..."
                    sh 'kubectl create deployment nginx-deployment --image=nginx'

                }
            }
        }               
    }
} 
