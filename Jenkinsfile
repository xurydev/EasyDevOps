pipeline {
    agent any
    stages {
        stage('Build frontend') {
            steps {
                dir('frontend') {
                    bat 'dotnet build --configuration Release'
                }
            }
        }
        stage('Security test') {
            steps {
                dir('frontend') {
                    powershell '''
                        $out = dotnet list package --vulnerable --include-transitive | Out-String
                        Write-Output $out
                        if ($out -match "has the following vulnerable packages") {
                            Write-Error "Kwetsbare pakketten gevonden"
                            exit 1
                        }
                        Write-Output "Security test geslaagd: geen kwetsbare pakketten"
                    '''
                }
            }
        }
    }
}
