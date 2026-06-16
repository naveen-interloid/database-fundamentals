from fastapi import APIRouter, Depends, status , Request
from models.post_model import Post , PostResponse
from dependencies.database import get_db
from fastapi.templating import Jinja2Templates


router = APIRouter()

templates = Jinja2Templates(directory = "templates" )

@router.get('/posts',status_code = status.HTTP_200_OK)
def getposts(request:Request,db = Depends(get_db)):
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM posts")
    posts = cursor.fetchall()
    cursor.close()

    return templates.TemplateResponse (
        request = request,
        name = 'post.html',
        context= {
            "posts":posts
        }
        
    )

    
@router.post("/posts",status_code=status.HTTP_201_CREATED)
def create_post(request:Request,post: Post, db=Depends(get_db)):
    cursor = db.cursor(dictionary=True)
    cursor.execute(
        """
        INSERT INTO posts(title, content)
        VALUES(%s, %s)
        """,
        (post.title, post.content)
    )
    db.commit()
    post_id = cursor.lastrowid
    cursor.execute(
        "SELECT * FROM posts WHERE id = %s",
        (post_id,)
    )
    new_post = cursor.fetchone()
    cursor.close()

    return templates.TemplateResponse (
        request = request,
        name = 'post.html',
        context= {
            "post":new_post
        }
        
    )

@router.patch("/posts/{post_id}")
def updatePost(request:Request,post_id:int , post:Post,db = Depends(get_db)):
    cursor = db.cursor()
    sql = """ update posts set title = %s,content=%s where id = %s """
    
    values = (
        post.title,
        post.content,
        post_id
    )
    
    cursor.execute(sql,values)
    
    db.commit()
    cursor.close()

    return templates.TemplateResponse (
        request = request,
        name = 'post.html',
        context= {
            "message": "Post updated successfully"
        }
        
    )


@router.delete("/posts/{post_id}",status_code = status.HTTP_204_NO_CONTENT)
def deletePost(request:Request,post_id:int,db = Depends(get_db)):
    cursor = db.cursor()
    sql = """ delete from posts where id = %s """
    
    values = (
        post_id,
    )
    
    cursor.execute(sql,values)
    
    db.commit()
    cursor.close()

    return templates.TemplateResponse (
        request = request,
        name = 'post.html',
        context= {
            "message": "Post deleted successfully"
        }
        
    )