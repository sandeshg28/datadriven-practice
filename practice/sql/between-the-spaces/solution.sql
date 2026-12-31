select msg_id,
  char_length(content)-char_length(replace(content,' ',''))+1 as word_count
from chat_msgs
