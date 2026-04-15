<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <title>Mi Biblioteca XML</title>
                <style>
                    /* Estilos generales */
                    html { scroll-behavior: smooth; } /* Para que el salto de la página sea suave */
                    body { font-family: Arial, sans-serif; padding: 20px; max-width: 800px; margin: auto; }
                    
                    /* Estilos de la tabla índice */
                    table { border-collapse: collapse; width: 100%; margin-bottom: 50px; }
                    th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
                    th { background-color: #2c3e50; color: white; }
                    a { color: #2980b9; text-decoration: none; font-weight: bold; }
                    a:hover { text-decoration: underline; }
                    
                    /* Estilos de las fichas de libros */
                    .ficha { 
                    background-color: #f9f9f9; 
                    border-left: 5px solid #2c3e50; 
                    padding: 20px; 
                    margin-bottom: 30px; 
                    border-radius: 4px;
                    }
                    .ficha h3 { margin-top: 0; color: #2c3e50; }
                    .etiqueta { font-weight: bold; color: #555; }
                </style>
            </head>
            <body>
                <h1>📚 Inventario de Libros</h1>
                
                <table>
                    <tr>
                        <th>Título (Haz clic para ver detalles)</th>
                        <th>Autor</th>
                    </tr>
                    <xsl:for-each select="biblioteca/libro">
                        <tr>
                            <td>
                                <a href="#{@id}">
                                    <xsl:value-of select="titulo"/>
                                </a>
                            </td>
                            <td><xsl:value-of select="autor"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                
                <hr/>
                <h2>📖 Fichas Detalladas</h2>
                
                <xsl:for-each select="biblioteca/libro">
                    <div id="{@id}" class="ficha">
                        <h3><xsl:value-of select="titulo"/></h3>
                        <p><span class="etiqueta">Autor:</span> <xsl:value-of select="autor"/></p>
                        <p><span class="etiqueta">Año de publicación:</span> <xsl:value-of select="anio"/></p>
                        <p><span class="etiqueta">Páginas:</span> <xsl:value-of select="paginas"/></p>
                        <p><span class="etiqueta">Sinopsis:</span> <xsl:value-of select="sinopsis"/></p>
                        <a href="#">⬆️ Volver al índice</a>
                    </div>
                </xsl:for-each>
                
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>