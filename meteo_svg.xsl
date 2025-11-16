<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:template match="/">
        <svg width="1000" height="600" xmlns="http://www.w3.org/2000/svg">
            <!-- Titre -->
            <text x="500" y="30" text-anchor="middle" font-size="24" font-weight="bold" fill="#2c3e50">
                Histogramme des Températures
            </text>
            
            <!-- Première mesure -->
            <text x="500" y="60" text-anchor="middle" font-size="16" fill="#e74c3c">
                Date : <xsl:value-of select="meteo/mesure[1]/@date"/>
            </text>
            
            <!-- Axe horizontal -->
            <line x1="50" y1="500" x2="950" y2="500" stroke="black" stroke-width="2"/>
            <!-- Axe vertical -->
            <line x1="50" y1="500" x2="50" y2="100" stroke="black" stroke-width="2"/>
            
            <!-- Graduations de l'axe Y -->
            <text x="35" y="505" font-size="12">0</text>
            <text x="30" y="405" font-size="12">10</text>
            <text x="30" y="305" font-size="12">20</text>
            <text x="30" y="205" font-size="12">30</text>
            
            <!-- Label axe Y -->
            <text x="15" y="300" font-size="14" transform="rotate(-90 15 300)">Température (°C)</text>
            
            <!-- Barres de l'histogramme -->
            <xsl:apply-templates select="meteo/mesure[1]/ville"/>
        </svg>
    </xsl:template>
    
    <xsl:template match="ville">
        <xsl:variable name="position" select="position()"/>
        <xsl:variable name="x" select="100 + ($position - 1) * 110"/>
        <xsl:variable name="hauteur" select="@temperature * 10"/>
        <xsl:variable name="y" select="500 - $hauteur"/>
        
        <!-- Couleurs alternées -->
        <xsl:variable name="couleur">
            <xsl:choose>
                <xsl:when test="$position mod 4 = 1">#3498db</xsl:when>
                <xsl:when test="$position mod 4 = 2">#e74c3c</xsl:when>
                <xsl:when test="$position mod 4 = 3">#2ecc71</xsl:when>
                <xsl:otherwise>#f39c12</xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        
        <!-- Barre animée -->
        <rect x="{$x}" y="{$y}" width="80" height="{$hauteur}" fill="{$couleur}" opacity="0.8">
            <animate attributeName="height" from="0" to="{$hauteur}" dur="2s" fill="freeze"/>
            <animate attributeName="y" from="500" to="{$y}" dur="2s" fill="freeze"/>
        </rect>
        
        <!-- Valeur de température -->
        <text x="{$x + 40}" y="{$y - 10}" text-anchor="middle" font-size="14" font-weight="bold" fill="{$couleur}">
            <xsl:value-of select="@temperature"/>°C
            <animate attributeName="opacity" from="0" to="1" dur="2s" fill="freeze"/>
        </text>
        
        <!-- Nom de la ville -->
        <text x="{$x + 40}" y="520" text-anchor="middle" font-size="12" fill="black" transform="rotate(-45 {$x + 40} 520)">
            <xsl:value-of select="@nom"/>
        </text>
    </xsl:template>
    
</xsl:stylesheet>