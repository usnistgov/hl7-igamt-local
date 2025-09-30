# run a jar file that create privateKey.txt and publicKey.txt 
# and copy privateKey.txt to ../keys/auth and publicKey.txt to ../keys/auth and ../keys/igamt
echo "Creating keys..."
 java -jar ./GenerateKeys.jar
 cp ./KeyPair/privateKey.txt ../keys/auth
 cp ./KeyPair/publicKey.txt ../keys/auth
 cp ./KeyPair/publicKey.txt ../keys/igamt
echo "Keys created and copied to ../keys/auth and ../keys/igamt"
