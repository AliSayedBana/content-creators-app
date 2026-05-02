from ibm_watson import TextToSpeechV1
from ibm_cloud_sdk_core.authenticators import IAMAuthenticator

def generate_speech(language, text):
    apikey = 'zF6wGzaSzeYyYrsWRbcUWK3dlq1jSqlQ0J8OVnZ107id'
    url = 'https://api.au-syd.text-to-speech.watson.cloud.ibm.com/instances/9a6d13a4-72f0-4c32-b19e-630425abff02'
    authenticator = IAMAuthenticator(apikey)
    tts = TextToSpeechV1(authenticator=authenticator)
    tts.set_service_url(url)

    # Choose voice based on language preference
    if language == 'fr':
        voice = 'fr-FR_ReneeV3Voice'
    elif language == 'en':
        voice = 'en-US_AllisonV3Voice'
    else:
        print("Invalid language choice. Defaulting to English.")
        voice = 'en-US_AllisonV3Voice'

    # Convert the user text to speech
    with open('./user_speech.mp3', 'wb') as audio_file:
        res = tts.synthesize(text, accept='audio/mp3', voice=voice).get_result()
        audio_file.write(res.content)

    print("Speech generated successfully and saved as 'user_speech.mp3'.")

# Example usage
language_input = input("Enter 'fr' for French or 'en' for English: ")
text_input = input("Enter the text you want to convert to speech: ")
generate_speech(language_input, text_input)
