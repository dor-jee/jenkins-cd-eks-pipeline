#!/usr/bin/env groovy

@Library("maven-shared-lib")_

pipeline {
    agent any
    tools {
        maven 'maven-3.9'
    }
    stages {
        stage("test") {
            steps {
                script {
                    testApp()
                }
            }
        }
        stage("buildJar") {
            steps {
                script {
                    buildJar()
                }
            }
        }
        stage("build and push image") {
            steps {
                script {
                    buildImage()
                    dockerLogin()
                    dockerPush()
                }
            }
        }
        stage("deploy") {
            steps{
                script{
                    echo "deploying the application"
                }
            }
        }
    }
}