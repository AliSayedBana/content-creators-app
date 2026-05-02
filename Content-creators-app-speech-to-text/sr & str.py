import speech_recognition as sr
import moviepy.editor as mp
import os

# Initialize the recognizer
recognizer = sr.Recognizer()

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
            audio_data = recognizer.record(source)
            chosen_language_code = language_mapping[selected_language]
            recognized_text = recognizer.recognize_google(audio_data, language=chosen_language_code)
            print("Recognized text: {}".format(recognized_text))
            
            # Split recognized text into chunks
            chunk_size = 30  # Number of characters per chunk
            chunks = [recognized_text[i:i+chunk_size] for i in range(0, len(recognized_text), chunk_size)]

            # Calculate timestamp for each chunk
            num_chunks = len(chunks)
            chunk_duration = video.duration / num_chunks
            
            # Save the recognized text to an SRT file
            srt_path = os.path.splitext(video_path)[0] + ".srt"
            with open(srt_path, "w") as srt_file:
                for i, chunk in enumerate(chunks, start=1):
                    start_time = "%02d:%02d:%02d,%03d" % (int((i - 1) * chunk_duration / 3600),
                                                          int((i - 1) * chunk_duration / 60 % 60),
                                                          int((i - 1) * chunk_duration % 60),
                                                          int((i - 1) * chunk_duration % 1 * 1000))
                    end_time = "%02d:%02d:%02d,%03d" % (int(i * chunk_duration / 3600),
                                                        int(i * chunk_duration / 60 % 60),
                                                        int(i * chunk_duration % 60),
                                                        int(i * chunk_duration % 1 * 1000))
                    srt_file.write("{}\n{} --> {}\n{}\n\n".format(i, start_time, end_time, chunk))
            
            print("Recognized text saved to {}".format(srt_path))
    except Exception as e:
        print("An error occurred:", str(e))

