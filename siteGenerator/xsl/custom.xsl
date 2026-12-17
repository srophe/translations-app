<xsl:stylesheet xmlns="http://www.w3.org/1999/xhtml" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:t="http://www.tei-c.org/ns/1.0" xmlns:x="http://www.w3.org/1999/xhtml" xmlns:saxon="http://saxon.sf.net/" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:local="http://syriaca.org/ns" exclude-result-prefixes="xs t x saxon local" version="2.0">

    <!-- =================================================================== -->
    <!--  Custom styles                                                     -->
    <!--  Override the TEI Consortium styles                                -->
    <!-- =================================================================== -->
    
    <!-- Divs, sections etc -->
    <xsl:template match="t:ab">
        <div class="row tei-p tei-ab" xmlns="http://www.w3.org/1999/xhtml">
            <div class="col-md-1"><xsl:if test="@xml:id"><xsl:attribute name="id"><xsl:value-of select="concat('ab',@xml:id)"/></xsl:attribute></xsl:if>
                <span class="ab-number inline"><xsl:if test="@n"><xsl:value-of select="@n"/></xsl:if></span>
            </div>
            <div class="col-md-11">
                <div class="tei-ab">
                    <xsl:apply-templates/>
                </div>
            </div>
        </div>
    </xsl:template>
    
    <xsl:template match="t:div">
        <xsl:choose>
            <xsl:when test="@n">
                <div class="row" xmlns="http://www.w3.org/1999/xhtml">
                    <div class="col-md-1"><xsl:if test="@xml:id"><xsl:attribute name="id"><xsl:value-of select="concat('ab',@xml:id)"/></xsl:attribute></xsl:if>
                        <span class="ab-number inline"><xsl:if test="@n"><xsl:value-of select="@n"/></xsl:if></span>
                    </div>
                    <div class="col-md-11">
                        <div class="tei-div {if(@type) then @type else()}">
                            <xsl:apply-templates/>
                        </div>
                    </div>
                </div>
            </xsl:when>
            <xsl:otherwise>
                <div class="tei-div {if(@type) then @type else()}" xmlns="http://www.w3.org/1999/xhtml">
                    <xsl:if test="@xml:id"><xsl:attribute name="id"><xsl:value-of select="@xml:id"/></xsl:attribute></xsl:if>
                    <xsl:apply-templates/>
                </div>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- Notes -->
    <!-- Notes as popups 
    <xsl:template match="t:noteGrp">
        <xsl:for-each select="t:note">
            <div class="footnoteDisplay" id="{@xml:id}">
                <xsl:apply-templates select="."/>
            </div>
        </xsl:for-each>
    </xsl:template>
    -->
    <!-- Notes at bottom of page -->
    <xsl:template match="t:noteGrp">
        <h3 xmlns="http://www.w3.org/1999/xhtml">Notes</h3>
        <xsl:choose>
            <xsl:when test="t:note/@n">
                <ol class="noteGrp" xmlns="http://www.w3.org/1999/xhtml">
                    <xsl:for-each select="t:note">
                        <li><xsl:apply-templates select="."/></li>
                    </xsl:for-each>
                </ol>
            </xsl:when>
            <xsl:otherwise>
                <ul class="noteGrp" xmlns="http://www.w3.org/1999/xhtml">
                    <xsl:for-each select="t:note">
                        <li><xsl:apply-templates select="."/></li>
                    </xsl:for-each>
                </ul>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template match="t:note" mode="popup">
        <xsl:apply-templates/>
    </xsl:template>
    <!-- Page breaks -->
    <!-- <pb type="vol" n="231"/><pb type="running" rend="brackets" n="231"/> -->
    <xsl:template match="t:pb">
        <span xmlns="http://www.w3.org/1999/xhtml">
            <xsl:attribute name="class">
                <xsl:value-of select="concat('tei-pb',if(@type) then concat(' pb-type-',@type) else (), if(@rend) then concat(' pb-rend-',@rend) else ())"/>
            </xsl:attribute>
            <xsl:if test="@xml:id"><xsl:attribute name="id"><xsl:value-of select="concat('pb',@xml:id)"/></xsl:attribute></xsl:if>
            <xsl:if test="@n"><xsl:value-of select="@n"/></xsl:if>
            <xsl:apply-templates/>
        </span>
    </xsl:template>
    
    <!-- Entities -->
    <xsl:template match="t:placeName | t:persName">
        <span class="tei_{local-name()}" xmlns="http://www.w3.org/1999/xhtml">
            <xsl:choose>
                <xsl:when test="@ref">
                    <a href="{@ref}"><xsl:apply-templates/></a>
                </xsl:when>
                <xsl:otherwise><xsl:apply-templates/></xsl:otherwise>
            </xsl:choose>
        </span>
    </xsl:template>
    
    <xsl:template match="t:ptr">
        <!-- <ptr type="noteAnchor" xml:id="a3" target="#n3" n="3"/>
        
        -->
        <xsl:choose>
            <xsl:when test="@type='noteAnchor'">
                <xsl:variable name="noteID" select="replace(@target,'#','')"/>
                <span class="footnote-wrapper">
                    <a id="{@xml:id}" href="{@target}" data-note="footnote-{$noteID}" class="footnote-ref link_ptr noteAnchor" xmlns="http://www.w3.org/1999/xhtml"><xsl:value-of select="@n"/></a><xsl:if test="ancestor::t:TEI/descendant::t:note[@xml:id = $noteID]"><span class="footnote-display" id="footnote-{$noteID}" xmlns="http://www.w3.org/1999/xhtml"><xsl:apply-templates select="ancestor::t:TEI/descendant::t:note[@xml:id = $noteID]" mode="popup"></xsl:apply-templates></span></xsl:if>
                </span>
            </xsl:when>
            <xsl:otherwise><xsl:apply-templates select="self::*"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
   
    <xsl:template match="t:quote">
        <xsl:choose>
            <xsl:when test="parent::t:quote">
                <span xmlns="http://www.w3.org/1999/xhtml" class="tei-quote tei-quote-nested"><xsl:apply-templates/></span>
            </xsl:when>
            <xsl:otherwise>
                <span xmlns="http://www.w3.org/1999/xhtml" class="tei-quote"><xsl:apply-templates/></span>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <!-- Named templates -->
    <xsl:template name="titleDisplay">
        <xsl:param name="nodes"/>
        <xsl:param name="collection"/>
        <xsl:param name="idno"/>
        <h1><xsl:apply-templates select="$nodes/descendant::t:titleStmt/t:title[1]"/></h1>
        <hr/>
        <xsl:if test="$nodes/descendant::t:notesStmt/t:relatedItem[@type='previous'] or $nodes/descendant::t:notesStmt/t:relatedItem[@type='next']">
            <xsl:if test="$nodes/descendant::t:notesStmt/t:relatedItem[@type='previous']">
                <a href="{$nodes/descendant::t:notesStmt/t:relatedItem[@type='previous']/t:ptr/@target}" title="pervious"><span class="glyphicon glyphicon-backward" aria-hidden="true"></span></a>
            </xsl:if>
            <xsl:text> </xsl:text>
            <a href="{$nodes/descendant::t:titleStmt/t:title[@level='s']/@ref}"><xsl:value-of select="$nodes/descendant::t:titleStmt/t:title[@level='s']"/></a> 
            <xsl:text> </xsl:text>
            <xsl:if test="$nodes/descendant::t:notesStmt/t:relatedItem[@type='next']">
                <a href="{$nodes/descendant::t:notesStmt/t:relatedItem[@type='next']/t:ptr/@target}" title="next"><span class="glyphicon glyphicon-forward" aria-hidden="true"></span></a>
            </xsl:if>
        </xsl:if>
        
    </xsl:template>
</xsl:stylesheet>