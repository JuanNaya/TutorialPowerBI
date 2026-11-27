let
    // Cambia solo esta URL si cambias de repo o pasas a GitHub Pages
    BaseUrl = "https://raw.githubusercontent.com/JuanNaya/TutorialPowerBI/main/",

    Origen = Csv.Document(
        Web.Contents(BaseUrl & "data/auxiliar.csv"),
        [Delimiter = ";", Columns = 6, Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),

    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),

    Tipos = Table.TransformColumnTypes(
        Encabezados,
        {
            {"Tipo", type text},
            {"Definición", type text},
            {"Auxiliar", type text},
            {"Archivo", type text},
            {"Fecha actualización", type date},
            {"Novedad", type text}
        },
        "es-ES"
    ),

    ConUrl = Table.AddColumn(
        Tipos, "URL imagen",
        each BaseUrl & "img/" & [Archivo],
        type text
    )
in
    ConUrl
