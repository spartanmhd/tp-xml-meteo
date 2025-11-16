<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Météo des villes</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    h1 { color: #2c3e50; text-align: center; }
                    table { border-collapse: collapse; width: 80%; margin: 20px auto; }
                    th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
                    th { background-color: #3498db; color: white; }
                    tr:nth-child(even) { background-color: #f2f2f2; }
                    .date-header { background-color: #e74c3c; color: white; font-weight: bold; }
                </style>
            </head>
            <body>
                <h1>🌡️ Relevés de Températures</h1>
                <xsl:apply-templates select="meteo/mesure"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="mesure">
        <h2 style="text-align: center; color: #e74c3c;">
            Date : <xsl:value-of select="@date"/>
        </h2>
        <table>
            <tr>
                <th>Ville</th>
                <th>Température (°C)</th>
            </tr>
            <xsl:apply-templates select="ville"/>
        </table>
    </xsl:template>
    
    <xsl:template match="ville">
        <tr>
            <td><xsl:value-of select="@nom"/></td>
            <td><xsl:value-of select="@temperature"/>°C</td>
        </tr>
    </xsl:template>
    
</xsl:stylesheet>