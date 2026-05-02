# Updated nltk_utils.py

import numpy as np
import torch
import nltk
from nltk.stem.porter import PorterStemmer
from typing import List

stemmer = PorterStemmer()

def tokenize(sentence: str) -> List[str]:
    return nltk.word_tokenize(sentence)

def stem(word: str) -> str:
    return stemmer.stem(word.lower())

def preprocess_input(text: str, all_words: List[str]) -> torch.Tensor:
    input_words = tokenize(text)
    input_bag = bag_of_words(input_words, all_words)
    input_tensor = torch.tensor(input_bag, dtype=torch.float32).view(1, -1)
    return input_tensor

def make_prediction(model, input_tensor, tags: List[str]) -> str:
    with torch.no_grad():
        output = model(input_tensor)
        predicted_tag = tags[torch.argmax(output).item()]
    return predicted_tag

def bag_of_words(tokenized_sentence: List[str], words: List[str]) -> np.ndarray:
    sentence_words = [stem(word) for word in tokenized_sentence]
    bag = np.isin(words, sentence_words).astype(np.float32)
    return bag

def api_process_input(model, user_input: str, all_words: List[str], tags: List[str]) -> str:
    input_tensor = preprocess_input(user_input, all_words)
    prediction = make_prediction(model, input_tensor, tags)
    return prediction
