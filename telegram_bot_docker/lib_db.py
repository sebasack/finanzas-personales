import sqlite3
from datetime import datetime
import os.path as path

DB_NAME = "/app/finanzas_personales.db"
SQL_CREACION = "finanzas_personales.sql"
#SQL_INICIAL = "finanzas_personales_demo.sql"
SQL_INICIAL = "finanzas_personales_mio.sql"



# Inicializa la base de datos
def init_db():

    # veo si existe el archivo de la db
    if not path.exists(DB_NAME):
        print("No existe el archivo de la db, lo creo usando "+SQL_INICIAL+"...")
        conn = sqlite3.connect(DB_NAME)
        cursor = conn.cursor()

        # Leer el archivo SQL de creacion de db
        with open(SQL_CREACION, 'r') as archivo_sql:
            script_sql = archivo_sql.read()

        # Leer el archivo SQL de llenado inicial
        with open(SQL_INICIAL, 'r') as archivo_sql:
            script_sql += archivo_sql.read()

        #muestro el sql
        #print(script_sql)

        # Ejecutar el script SQL
        cursor.executescript(script_sql)


        # Confirmar los cambios
        conn.commit()
        conn.close()


# Función que muestra el contenido de la base de datos
async def select_sql(sql):
    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()

    try:
        cursor.execute(sql)
    except sqlite3.Error as er:
        print("\nERROR EN SELECT\n"+sql+"\n")

    resultado = cursor.fetchall()
    conn.close()

    return resultado


def insert_sql(tabla,campos,valores):

    resultado_ok = True

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()

    separador=''
    values_sql=''
    campos_sql = ''
    for campo in campos:
        campos_sql += separador+ campo
        values_sql += separador+ ' ?'
        separador=', '

    sql="INSERT INTO " + tabla + " ("+campos_sql+")  VALUES ("+values_sql+")"
    #print("sql insert "+sql)
    #print(valores)
    try:
        # Insertar el mensaje en la tabla
        cursor.execute(sql,valores)

    except sqlite3.Error as er:
        print("\nERROR EN INSERT en tabla \n" + tabla + "\n")
        print(campos)
        print(valores)
        print("\n")
        resultado_ok=False
    # get the extended result code here

    conn.commit()
    conn.close()

    return resultado_ok


def update_sql(tabla,campos,valores,condicion):

    resultado_ok=True

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()

    sql="UPDATE " + tabla + " SET "

    separador=''
    for campo in campos:
        sql += separador+ campo  +" = ?"
        separador=', '

    sql += " WHERE "+condicion

    try:
        # Insertar el mensaje en la tabla
        cursor.execute(sql,valores)

    except sqlite3.Error as er:
        print("\nERROR EN UPDATE en tabla "+tabla)
        print(campos)
        print(valores)
        print(sql)
        print("\n")
        resultado_ok=False
    # get the extended result code here

    conn.commit()
    conn.close()

    return resultado_ok



def delete_sql(tabla,condicion):

    resultado_ok=True

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()

    sql="DELETE FROM " + tabla + " WHERE "+condicion

    try:
        # Insertar el mensaje en la tabla
        cursor.execute(sql)

    except sqlite3.Error as er:
        print("\nERROR EN DELETE DE tabla "+tabla)
        print(sql)
        print("\n")
        resultado_ok=False
    # get the extended result code here

    conn.commit()
    conn.close()

    return resultado_ok

##########################################################################################
##########################################################################################
#                           BORRAR TODAS LAS FUNCIONES DE ABAJO
##########################################################################################
##########################################################################################




def actualizar_saldos(id_medio_pago,importe,tipo_categoria):


    #tipo_categoria (0=ingreso,1=gasto, 2=ambas, 3=inversiones)
    if int(tipo_categoria)==0 :
        importe=float(importe)*-1

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()

   # print (importe)
   # Insertar el mensaje en la tabla
    cursor.execute(''' UPDATE medios_pago
                          SET saldo = saldo - ?
                        WHERE id = ?
                   ''', (importe, id_medio_pago))

    conn.commit()
    conn.close()




def cambiar_categoria_de_subcategoria(id_subcategoria,id_nueva_categoria):

    conn = sqlite3.connect(DB_NAME)
    cursor = conn.cursor()
  #  print ("update "+id +" con "+ descripcion)
   # Insertar
    cursor.execute('''UPDATE subcategorias
                         SET id_categoria = ?
                       WHERE id = ?
                   ''', (id_nueva_categoria,id_subcategoria))

    conn.commit()
    conn.close()





# Diccionario para almacenar los ids de usuarios y no ir a la db cada vez que se necesita
cache_ids_usuarios = {}

async def id_usuario_db(user_id):

    if  user_id in cache_ids_usuarios:
        # uso en valor en el cache
        id_usuario= cache_ids_usuarios[user_id]
    else:
        # Obtener el resultado
        id_usuario = await select_sql("SELECT id FROM usuarios where user_id = "+str(user_id))

        if len( id_usuario) == 1:
            cache_ids_usuarios[user_id]=id_usuario[0][0]
            id_usuario= cache_ids_usuarios[user_id]
        else:
            print ('USUARIO '+ str(user_id) +' NO CARGADO')
            cache_ids_usuarios[user_id]=-1

    return id_usuario

