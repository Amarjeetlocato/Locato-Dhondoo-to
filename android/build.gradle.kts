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

subprojects {
    if (project.name == "razorpay_flutter") {
        tasks.withType(JavaCompile::class.java).configureEach {
            doFirst {
                val delegateFile = project.file("src/main/java/com/razorpay/razorpay_flutter/RazorpayDelegate.java")
                if (delegateFile.exists()) {
                    var content = delegateFile.readText()
                    if (content.contains("import com.razorpay.EventCallback;") || content.contains("Checkout.getInstance")) {
                        content = content.replace("import com.razorpay.EventCallback;", "")
                        content = content.replace("implements ActivityResultListener, ExternalWalletListener, PaymentResultWithDataListener, EventCallback", "implements ActivityResultListener, ExternalWalletListener, PaymentResultWithDataListener")
                        content = content.replace("Checkout checkout = Checkout.getInstance(activity);", "Checkout checkout = new Checkout();")
                        content = content.replace("checkout.setEventCallback(this);", "")
                        content = content.replace("@Override\n    public void onEvent", "public void onEvent")
                        delegateFile.writeText(content)
                        println("✅ [GRADLE PATCH] Auto-patched RazorpayDelegate.java for build compatibility")
                    }
                }
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
