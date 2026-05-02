import speech_recognition as sr
import moviepy.editor as mp

# Initialize the recognizer
r = sr.Recognizer()

# Prompt the user to choose a language
print("Choose a language for translation:")
print("1. English")
print("2. Arabic")
selected_language = input("Enter the number of your chosen language: ")

# Mapping of language numbers to language codes
language_mapping = {
    "1": "en-US",  # English
    "2": "ar-AE",  # Arabic (United Arab Emirates)
}

if selected_language not in language_mapping:
    print("Invalid language selection. Please choose 1 for English or 2 for Arabic.")
else:
    # Ask the user to provide the path to the video file
    video_path = input("Enter the path to the video file: ")
    
    try:
        # Load the video and extract audio
        video = mp.VideoFileClip(video_path)
        audio = video.audio

        # Save the audio as a temporary WAV file
        audio_path = "temp_audio.wav"
        audio.write_audiofile(audio_path, codec="pcm_s16le")

        # Recognize speech in the chosen language
        with sr.AudioFile(audio_path) as source:
            audio_data = r.record(source)
            chosen_language_code = language_mapping[selected_language]
            recognized_text = r.recognize_google(audio_data, language=chosen_language_code)
            print("Recognized text: {}".format(recognized_text))
    except Exception as e:
        print("An error occurred:", str(e))

