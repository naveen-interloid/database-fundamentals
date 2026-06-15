from db_config.db import getdb

def get_db():
    con = getdb()
    try :
        yield con
    finally : 
        con.close() 