import speech_recognition as sr
import moviepy.editor as mp
import os
import pysrt
from moviepy.editor import TextClip, CompositeVideoClip
from base64 import b64encode
from IPython.display import HTML

def add_subtitles_to_video(language_choice, video_path):
    # Initialize the recognizer
    recognizer = sr.Recognizer()

    # Mapping of language numbers to language codes
    language_mapping = {
        "1": "en-US",  # English
        "2": "ar-AE",  # Arabic  
    }

    if language_choice not in language_mapping:
        print("Invalid language selection. Please choose 1 for English or 2 for Arabic.")
        return None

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
            chosen_language_code = language_mapping[language_choice]
            recognized_text = recognizer.recognize_google(audio_data, language=chosen_language_code)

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

        # Create subtitle clips
        subtitles = pysrt.open(srt_path)
        subtitle_clips = create_subtitle_clips(subtitles, video.size)

        # Add subtitles to the video
        final_video = CompositeVideoClip([video] + subtitle_clips)

        # Write output video file
        output_video_path = os.path.splitext(video_path)[0] + "_subtitled.mp4"
        final_video.write_videofile(output_video_path)

        # Display the video with subtitles
        mp4 = open(output_video_path, 'rb').read()
        data_url = "data:video/mp4;base64," + b64encode(mp4).decode()
        display_video = HTML("""
        <video width=400 controls>
              <source src="%s" type="video/mp4">
        </video>
        """ % data_url)

        return display_video

    except Exception as e:
        print("An error occurred:", str(e))
        return None

def time_to_seconds(time_obj):
    return time_obj.hours * 3600 + time_obj.minutes * 60 + time_obj.seconds + time_obj.milliseconds / 1000

def create_subtitle_clips(subtitles, videosize, fontsize=24, font='Arial', color='yellow', debug=False):
    subtitle_clips = []

    for subtitle in subtitles:
        start_time = time_to_seconds(subtitle.start)
        end_time = time_to_seconds(subtitle.end)
        duration = end_time - start_time

        video_width, video_height = videosize

        text_clip = TextClip(subtitle.text, fontsize=fontsize, font=font, color=color, bg_color='black',
                             size=(video_width * 3 / 4, None), method='caption').set_start(start_time).set_duration(
            duration)
        subtitle_x_position = 'center'
        subtitle_y_position = video_height * 4 / 5

        text_position = (subtitle_x_position, subtitle_y_position)
        subtitle_clips.append(text_clip.set_position(text_position))

    return subtitle_clips

# Test the function
language_choice = input("Choose a language for translation (1 for English, 2 for Arabic): ")
video_path = input("Enter the path to the video file: ")
add_subtitles_to_video(language_choice, video_path)
