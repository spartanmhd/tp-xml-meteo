<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Météo des villes marocaines</title>
                <style>
                    body { 
                    font-family: Arial, sans-serif; 
                    margin: 20px;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    color: #fff;
                    }
                    h1 { 
                    color: #fff; 
                    text-align: center;
                    text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
                    }
                    table { 
                    border-collapse: collapse; 
                    width: 80%; 
                    margin: 20px auto;
                    background: white;
                    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
                    }
                    th, td { 
                    border: 1px solid #ddd; 
                    padding: 12px; 
                    text-align: center;
                    color: #333;
                    }
                    th { 
                    background-color: #667eea; 
                    color: white;
                    font-weight: bold;
                    }
                    tr:nth-child(even) { background-color: #f9f9f9; }
                    tr:hover { background-color: #e8eaf6; }
                    .date-header { 
                    background-color: #764ba2; 
                    color: white; 
                    font-weight: bold;
                    text-align: center;
                    padding: 15px;
                    margin: 20px auto;
                    width: 80%;
                    border-radius: 8px;
                    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
                    }
                </style>
            </head>
            <body>
                <h1>🌡️ Relevés de Températures - Maroc</h1>
                <xsl:apply-templates select="meteo/mesure"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="mesure">
        <div class="date-header">
            📅 Date : <xsl:value-of select="@date"/>
        </div>
        <table>
            <tr>
                <th>🏙️ Ville</th>
                <th>🌡️ Température</th>
            </tr>
            <xsl:apply-templates select="ville"/>
        </table>
    </xsl:template>
    
    <xsl:template match="ville">
        <tr>
            <td><strong><xsl:value-of select="@nom"/></strong></td>
            <td><xsl:value-of select="@temperature"/>°C</td>
        </tr>
    </xsl:template>
    
</xsl:stylesheet>