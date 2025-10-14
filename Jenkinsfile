pipeline {
  agent any
  environment {
    DOCKER_REG = 'docker.io'
    IMAGE_NAME = "yourdockeruser/trendymart"
    IMAGE_TAG = "${env.BUILD_ID}"
    SSH_CREDENTIALS_ID = 'prod-ssh-key'
    SSH_HOST = 'YOUR.PROD.IP.OR.HOST'
    SSH_USER = 'ubuntu'
    DOCKERHUB_CRED = 'dockerhub-creds'
    GMAIL_CRED_ID = 'gmail-smtp'
    GCHAT_WEBHOOK = credentials('gchat-webhook')
    TWILIO_SID = credentials('twilio-sid')
    TWILIO_TOKEN = credentials('twilio-token')
    TWILIO_WHATSAPP_FROM = '+1415XXXXXXX'
    TWILIO_WHATSAPP_TO = '+92XXXXXXXXXX'
  }

  stages {
    stage('Checkout') { steps { checkout scm } }

    stage('Flutter Build Web') {
      steps {
        sh '''
          flutter --version
          flutter pub get
          flutter build web --release
        '''
      }
    }

    stage('Build Docker Image') {
      steps {
        sh '''
          docker build -t ${DOCKER_REG}/${IMAGE_NAME}:${IMAGE_TAG} .
        '''
      }
    }

    stage('Push Docker Image') {
      steps {
        withCredentials([usernamePassword(credentialsId: env.DOCKERHUB_CRED, usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
          sh '''
            echo "$DOCKER_PASS" | docker login ${DOCKER_REG} -u "$DOCKER_USER" --password-stdin
            docker push ${DOCKER_REG}/${IMAGE_NAME}:${IMAGE_TAG}
            docker logout ${DOCKER_REG}
          '''
        }
      }
    }

    stage('Deploy to Production') {
      steps {
        sshagent (credentials: [env.SSH_CREDENTIALS_ID]) {
          sh '''
            ssh -o StrictHostKeyChecking=no ${SSH_USER}@${SSH_HOST} \
            "docker pull ${DOCKER_REG}/${IMAGE_NAME}:${IMAGE_TAG} && \
             docker rm -f trendymart || true && \
             docker run -d --name trendymart -p 80:80 --restart=always ${DOCKER_REG}/${IMAGE_NAME}:${IMAGE_TAG}"
          '''
        }
      }
    }
  }

  post {
    success {
      script {
        if (env.GCHAT_WEBHOOK) {
          sh """curl -s -X POST -H 'Content-Type: application/json' \
              -d '{ "text": "✅ Build #${BUILD_ID} succeeded and deployed to ${SSH_HOST}" }' "${GCHAT_WEBHOOK}" """
        }
        if (env.TWILIO_SID && env.TWILIO_TOKEN) {
          sh """curl -s -X POST https://api.twilio.com/2010-04-01/Accounts/${TWILIO_SID}/Messages.json \
               --data-urlencode "From=whatsapp:${TWILIO_WHATSAPP_FROM}" \
               --data-urlencode "To=whatsapp:${TWILIO_WHATSAPP_TO}" \
               --data-urlencode "Body=✅ Build #${BUILD_ID} succeeded and deployed to ${SSH_HOST}" \
               -u ${TWILIO_SID}:${TWILIO_TOKEN}"""
        }
      }
    }
    failure {
      script {
        if (env.GCHAT_WEBHOOK) {
          sh """curl -s -X POST -H 'Content-Type: application/json' \
              -d '{ "text": "❌ Build #${BUILD_ID} failed. Check Jenkins console." }' "${GCHAT_WEBHOOK}" """
        }
      }
    }
  }
}
