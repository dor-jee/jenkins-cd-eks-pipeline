#!/usr/bin.env groovy

pipeline {   
    agent any
    tools {
        maven 'maven-3.9'
    }
    stages {
        stage('increment version') {
            steps {
                script {
                    echo 'incrementing app version...'
                    sh 'mvn build-helper:parse-version versions:set \
                        -DnewVersion=\\\${parsedVersion.majorVersion}.\\\${parsedVersion.minorVersion}.\\\${parsedVersion.nextIncrementalVersion} \
                        versions:commit'
                    def matcher = readFile('pom.xml') =~ '<version>(.+)</version>'
                    def version = matcher[0][1]
                    env.IMAGE_NAME = "$version-$BUILD_NUMBER"
                }
            }
        }
        stage("build app") {
            steps {
                script {
                    echo "building the application"
                    sh "mvn clean package"

                }
            }
        }
        stage("build image") {
            steps {
                script {
                    echo "Building the docker image..."
                    sh "docker build -t ndorjee/maven-app:${IMAGE_NAME} ."
                    withCredentials([usernamePassword(credentialsId: "docker-creds", usernameVariable: "USER", passwordVariable: "PASS")]) {
                        sh "echo $PASS | docker login -u $USER --password-stdin"
                        sh "docker push ndorjee/maven-app:${IMAGE_NAME}"
                    }
                }
            }
        }
        stage("deploy") {
            steps {
                script {
                    echo "deploying the application..."

                }
            }
        }
        stage("commit version update") {
            steps {
                script {
                    withCredentials([usernamePassword(credentialsId: "gitlab-token", usernameVariable: "USER", passwordVariable: "PASS")]) {
                        sh 'git remote set-url origin "https://${USER}:${PASS}@gitlab.com/cloudbuildops/jenkins-cd-eks-pipeline.git"'
                        sh 'git add .'
                        sh 'git commit -m "ci: version bump"'
                        sh 'git push origin HEAD:version-bump'
                    }
                }
            }
        }           
    }
} 