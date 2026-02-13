from flask import Flask, render_template
from sqlalchemy import create_engine, inspect

app = Flask(__name__)

#Configura tu cadena de conexion
# El formato es: db2+ibm_db://usuario:password@host:puerto/nombre_db
DB_URI = "db2+ibm_db://db2inst1:vironcha@localhost:50000/edu_test"
engine = create_engine(DB_URI)


@app.route('/')
def index():
    inspector = inspect(engine)
    # Reemplaza 'TU_ESQUEMA' por el nombre del esquema en mayúsculas
    tablas = inspector.get_table_names(schema='ABC') 
    return render_template('index.html', tablas=tablas)

@app.route('/tabla/<string:nombre_tabla>')
def detalle_tabla(BOLETIN_RELEVAMIENTO__LOG):
    inspector = inspect(engine)
    # Aquí también especificamos el esquema
    columnas = inspector.get_columns(BOLETIN_RELEVAMIENTO__LOG, schema='ABC')
    return render_template('table.html', nombre=BOLETIN_RELEVAMIENTO__LOG, columnas=columnas)
