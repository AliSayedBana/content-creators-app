#!/usr/bin/env python
# coding: utf-8

# In[25]:


get_ipython().system('pip install gtts')


# In[27]:


from gtts import gTTS
import os

def text_to_speech(text, language='en', filename='output.mp3'):
    
    tts = gTTS(text=text, lang=language, slow=False)
    tts.save(filename)

    # Play the generated speech
    os.system("start " + filename)

# Example usage:
text = "Hello, every one"
text_to_speech(text)


# In[ ]:





# In[ ]:




