import pandas as pd
from sqlalchemy import create_engine

### Conexion con la base de datos ###
server = 'Server'
database = 'Proyecto'
username = 'username'
password = 'password'
driver = 'ODBC Driver 17 for SQL Server'

engine = create_engine(
    f"mssql+pyodbc://{username}:{password}@{server}/{database}?driver={driver}"
)


### Cargar tablas ###
df_Empleados = pd.read_sql("SELECT * FROM Empleado", engine)
print(df_Empleados)

df_Departamento = pd.read_sql("SELECT * FROM Departamento", engine)
print(df_Departamento)

df_Evaluacion = pd.read_sql("SELECT * FROM evaluacion", engine)
print(df_Evaluacion)

### Juntar tablas ###
df = df_Evaluacion.merge(df_Empleados, left_on= "Id_Empleado", right_on="Id_Empleado")
df = df.merge(df_Departamento, on="Id_Departamento")

df.rename(columns={"Nombre_x" : "Empleado",
                   "Nombre_y" : "Departamento"}, inplace= True)
print(df)

### interaccion con la base de datos ###
promedio_empresa = df['puntaje'].mean()
print("\nPromedio de la empresa = ", promedio_empresa)  # promedio general 

kpi_Departamento = df.groupby("Departamento")['puntaje'].mean().sort_values(ascending=False)
print(kpi_Departamento)  # promedio por departamento

ranking_Empleados = df.groupby("Empleado")['puntaje'].mean().sort_values(ascending=False)
print(ranking_Empleados) # los mejores empleados


mejor_por_departamento = (df.groupby(["Departamento", "Empleado"])['puntaje'].mean().reset_index() # convertimos la columna en indice
)
mejor_por_departamento = mejor_por_departamento.sort_values(["Departamento", "Empleado"], ascending= False)
print(mejor_por_departamento)# mejor empleado por departamento 

### Exportamos ###
with pd.ExcelWriter("Reporte_Desempeño.xlsx") as writer:
    ranking_Empleados.to_excel(writer, sheet_name="Ranking Empleados")
    kpi_Departamento.to_excel(writer, sheet_name="Promedio Departamentos")
    mejor_por_departamento.to_excel(writer, sheet_name="Mejor por Departamento")
print("Reportes generados")



