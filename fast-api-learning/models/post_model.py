from pydantic import BaseModel , Field

class Post(BaseModel):
    title:str = Field(min_length=5,max_length=20)
    content:str 
    
class PostResponse(BaseModel):
    id: int
    title: str
    content: str