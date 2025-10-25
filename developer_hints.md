#######################################################
#######           Build Runner Command          #######
#######################################################
 
 # flutter pub run build_runner build --delete-conflicting-outputs

#######################################################
#######                App Info                 #######
#######################################################

## App Bundles :

         ** IOS **                   |          ** Android **
 ------------------------------------------------------------------
      com.moltaqa.balcony            |     com.moltaqa.balcony


## BUILD APK && IPA: 
 - For IOS :
    flutter build ipa

 - For Android :
    flutter build apk --release

 - For Android [Build App Bundle] :
    flutter build appbundle


#######################################################
#######                   SHA1                  #######
#######################################################

- open gradlew in terminal
- write command [./gradlew signingReport]


#######################################################
#######             Flutter Fire                #######
#######################################################

## Flutter Fire Config Path [export PATH="$PATH":"$HOME/.pub-cache/bin"]
## Flutter Fire Apps Configs:
    firebase login
    dart pub global activate flutterfire_cli
    export PATH="$PATH":"$HOME/.pub-cache/bin"
    
    flutterfire config \
    --project=sahet-altahdi \