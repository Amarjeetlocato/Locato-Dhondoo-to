allprojects {
    repositories {
        google()
        mavenCentral()
        maven { url = uri("https://maven.google.com") }
    }
    configurations.all {
        resolutionStrategy {
            force("com.razorpay:checkout:1.6.20")
        }
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    pluginManager.withPlugin("com.android.library") {
        val extension = extensions.findByType(com.android.build.api.dsl.LibraryExtension::class.java)
        if (extension?.compileSdk == null) {
            extension?.compileSdk = 35
        }
        extension?.lint?.apply {
            checkReleaseBuilds = false
            abortOnError = false
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
