from fastapi import FastAPI , Request
from routes.post import router as post_router
from fastapi.templating import Jinja2Templates


app = FastAPI()   

app.include_router(post_router)

templates = Jinja2Templates(directory = "templates" )
 
@app.get('/')
def hello(request : Request):
    return templates.TemplateResponse (
        request = request,
        name = 'post.html',
        context= {
            "message" : " Welcome to fastapi with janja"
        }
        
    )
