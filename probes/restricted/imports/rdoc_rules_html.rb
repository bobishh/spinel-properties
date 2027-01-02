# targets: RDoc::Markdown#_HtmlBlock RDoc::Markdown#_HtmlBlockInTags RDoc::Markdown#_HtmlAnchor RDoc::Markdown#_HtmlOpenAnchor RDoc::Markdown#_HtmlBlockAddress RDoc::Markdown#_HtmlBlockOpenAddress RDoc::Markdown#_HtmlBlockBlockquote RDoc::Markdown#_HtmlBlockOpenBlockquote RDoc::Markdown#_HtmlBlockCenter RDoc::Markdown#_HtmlBlockOpenCenter RDoc::Markdown#_HtmlBlockDir RDoc::Markdown#_HtmlBlockOpenDir RDoc::Markdown#_HtmlBlockDiv RDoc::Markdown#_HtmlBlockOpenDiv RDoc::Markdown#_HtmlBlockDl RDoc::Markdown#_HtmlBlockOpenDl RDoc::Markdown#_HtmlBlockFieldset RDoc::Markdown#_HtmlBlockOpenFieldset RDoc::Markdown#_HtmlBlockForm RDoc::Markdown#_HtmlBlockOpenForm RDoc::Markdown#_HtmlBlockH1 RDoc::Markdown#_HtmlBlockOpenH1 RDoc::Markdown#_HtmlBlockH2 RDoc::Markdown#_HtmlBlockOpenH2 RDoc::Markdown#_HtmlBlockH3 RDoc::Markdown#_HtmlBlockOpenH3 RDoc::Markdown#_HtmlBlockH4 RDoc::Markdown#_HtmlBlockOpenH4 RDoc::Markdown#_HtmlBlockH5 RDoc::Markdown#_HtmlBlockOpenH5 RDoc::Markdown#_HtmlBlockH6 RDoc::Markdown#_HtmlBlockOpenH6 RDoc::Markdown#_HtmlBlockMenu RDoc::Markdown#_HtmlBlockOpenMenu RDoc::Markdown#_HtmlBlockNoframes RDoc::Markdown#_HtmlBlockOpenNoframes RDoc::Markdown#_HtmlBlockNoscript RDoc::Markdown#_HtmlBlockOpenNoscript RDoc::Markdown#_HtmlBlockOl RDoc::Markdown#_HtmlBlockOpenOl RDoc::Markdown#_HtmlBlockP RDoc::Markdown#_HtmlBlockOpenP RDoc::Markdown#_HtmlBlockPre RDoc::Markdown#_HtmlBlockOpenPre RDoc::Markdown#_HtmlBlockTable RDoc::Markdown#_HtmlBlockOpenTable RDoc::Markdown#_HtmlBlockUl RDoc::Markdown#_HtmlBlockOpenUl RDoc::Markdown#_HtmlBlockDd RDoc::Markdown#_HtmlBlockOpenDd RDoc::Markdown#_HtmlBlockDt RDoc::Markdown#_HtmlBlockOpenDt RDoc::Markdown#_HtmlBlockFrameset RDoc::Markdown#_HtmlBlockOpenFrameset RDoc::Markdown#_HtmlBlockLi RDoc::Markdown#_HtmlBlockOpenLi RDoc::Markdown#_HtmlBlockTbody RDoc::Markdown#_HtmlBlockOpenTbody RDoc::Markdown#_HtmlBlockTd RDoc::Markdown#_HtmlBlockOpenTd RDoc::Markdown#_HtmlBlockTfoot RDoc::Markdown#_HtmlBlockOpenTfoot RDoc::Markdown#_HtmlBlockTh RDoc::Markdown#_HtmlBlockOpenTh RDoc::Markdown#_HtmlBlockThead RDoc::Markdown#_HtmlBlockOpenThead RDoc::Markdown#_HtmlBlockTr RDoc::Markdown#_HtmlBlockOpenTr RDoc::Markdown#_HtmlBlockScript RDoc::Markdown#_HtmlBlockOpenScript RDoc::Markdown#_HtmlBlockHead RDoc::Markdown#_HtmlBlockOpenHead RDoc::Markdown#_HtmlComment RDoc::Markdown#_HtmlBlockSelfClosing RDoc::Markdown#_HtmlUnclosed RDoc::Markdown#_HtmlTag RDoc::Markdown#_HtmlBlockType RDoc::Markdown#_HtmlUnclosedType RDoc::Markdown#_HtmlAttribute RDoc::Markdown#_HtmlCloseAnchor RDoc::Markdown#_HtmlBlockCloseAddress RDoc::Markdown#_HtmlBlockCloseBlockquote RDoc::Markdown#_HtmlBlockCloseCenter RDoc::Markdown#_HtmlBlockCloseDd RDoc::Markdown#_HtmlBlockCloseDir RDoc::Markdown#_HtmlBlockCloseDiv RDoc::Markdown#_HtmlBlockCloseDl RDoc::Markdown#_HtmlBlockCloseDt RDoc::Markdown#_HtmlBlockCloseFieldset RDoc::Markdown#_HtmlBlockCloseForm RDoc::Markdown#_HtmlBlockCloseFrameset RDoc::Markdown#_HtmlBlockCloseH1 RDoc::Markdown#_HtmlBlockCloseH2 RDoc::Markdown#_HtmlBlockCloseH3 RDoc::Markdown#_HtmlBlockCloseH4 RDoc::Markdown#_HtmlBlockCloseH5 RDoc::Markdown#_HtmlBlockCloseH6 RDoc::Markdown#_HtmlBlockCloseHead RDoc::Markdown#_HtmlBlockCloseLi RDoc::Markdown#_HtmlBlockCloseMenu RDoc::Markdown#_HtmlBlockCloseNoframes RDoc::Markdown#_HtmlBlockCloseNoscript RDoc::Markdown#_HtmlBlockCloseOl RDoc::Markdown#_HtmlBlockCloseP RDoc::Markdown#_HtmlBlockClosePre RDoc::Markdown#_HtmlBlockCloseScript RDoc::Markdown#_HtmlBlockCloseTable RDoc::Markdown#_HtmlBlockCloseTbody RDoc::Markdown#_HtmlBlockCloseTd RDoc::Markdown#_HtmlBlockCloseTfoot RDoc::Markdown#_HtmlBlockCloseTh RDoc::Markdown#_HtmlBlockCloseThead RDoc::Markdown#_HtmlBlockCloseTr RDoc::Markdown#_HtmlBlockCloseUl
require "rubygems"
require "rdoc"
require "rdoc/markdown"
parser = RDoc::Markdown.new(RDoc::Markdown::DEFAULT_EXTENSIONS.dup)
parser.parse("initial")
parser.setup_parser("<div>example</div>\n\n")
p [:HtmlBlock, !!parser._HtmlBlock, parser.pos]
parser.setup_parser("<div>example</div>\n\n")
p [:HtmlBlockInTags, !!parser._HtmlBlockInTags, parser.pos]
parser.setup_parser("<a href='page'>x</a>")
p [:HtmlAnchor, !!parser._HtmlAnchor, parser.pos]
parser.setup_parser("<a href='page'>x</a>")
p [:HtmlOpenAnchor, !!parser._HtmlOpenAnchor, parser.pos]
parser.setup_parser("<address>value</address>\n\n")
p [:HtmlBlockAddress, !!parser._HtmlBlockAddress, parser.pos]
parser.setup_parser("<address>value</address>\n\n")
p [:HtmlBlockOpenAddress, !!parser._HtmlBlockOpenAddress, parser.pos]
parser.setup_parser("<blockquote>value</blockquote>\n\n")
p [:HtmlBlockBlockquote, !!parser._HtmlBlockBlockquote, parser.pos]
parser.setup_parser("<blockquote>value</blockquote>\n\n")
p [:HtmlBlockOpenBlockquote, !!parser._HtmlBlockOpenBlockquote, parser.pos]
parser.setup_parser("<center>value</center>\n\n")
p [:HtmlBlockCenter, !!parser._HtmlBlockCenter, parser.pos]
parser.setup_parser("<center>value</center>\n\n")
p [:HtmlBlockOpenCenter, !!parser._HtmlBlockOpenCenter, parser.pos]
parser.setup_parser("<dir>value</dir>\n\n")
p [:HtmlBlockDir, !!parser._HtmlBlockDir, parser.pos]
parser.setup_parser("<dir>value</dir>\n\n")
p [:HtmlBlockOpenDir, !!parser._HtmlBlockOpenDir, parser.pos]
parser.setup_parser("<div>value</div>\n\n")
p [:HtmlBlockDiv, !!parser._HtmlBlockDiv, parser.pos]
parser.setup_parser("<div>value</div>\n\n")
p [:HtmlBlockOpenDiv, !!parser._HtmlBlockOpenDiv, parser.pos]
parser.setup_parser("<dl>value</dl>\n\n")
p [:HtmlBlockDl, !!parser._HtmlBlockDl, parser.pos]
parser.setup_parser("<dl>value</dl>\n\n")
p [:HtmlBlockOpenDl, !!parser._HtmlBlockOpenDl, parser.pos]
parser.setup_parser("<fieldset>value</fieldset>\n\n")
p [:HtmlBlockFieldset, !!parser._HtmlBlockFieldset, parser.pos]
parser.setup_parser("<fieldset>value</fieldset>\n\n")
p [:HtmlBlockOpenFieldset, !!parser._HtmlBlockOpenFieldset, parser.pos]
parser.setup_parser("<form>value</form>\n\n")
p [:HtmlBlockForm, !!parser._HtmlBlockForm, parser.pos]
parser.setup_parser("<form>value</form>\n\n")
p [:HtmlBlockOpenForm, !!parser._HtmlBlockOpenForm, parser.pos]
parser.setup_parser("<h1>value</h1>\n\n")
p [:HtmlBlockH1, !!parser._HtmlBlockH1, parser.pos]
parser.setup_parser("<h1>value</h1>\n\n")
p [:HtmlBlockOpenH1, !!parser._HtmlBlockOpenH1, parser.pos]
parser.setup_parser("<h2>value</h2>\n\n")
p [:HtmlBlockH2, !!parser._HtmlBlockH2, parser.pos]
parser.setup_parser("<h2>value</h2>\n\n")
p [:HtmlBlockOpenH2, !!parser._HtmlBlockOpenH2, parser.pos]
parser.setup_parser("<h3>value</h3>\n\n")
p [:HtmlBlockH3, !!parser._HtmlBlockH3, parser.pos]
parser.setup_parser("<h3>value</h3>\n\n")
p [:HtmlBlockOpenH3, !!parser._HtmlBlockOpenH3, parser.pos]
parser.setup_parser("<h4>value</h4>\n\n")
p [:HtmlBlockH4, !!parser._HtmlBlockH4, parser.pos]
parser.setup_parser("<h4>value</h4>\n\n")
p [:HtmlBlockOpenH4, !!parser._HtmlBlockOpenH4, parser.pos]
parser.setup_parser("<h5>value</h5>\n\n")
p [:HtmlBlockH5, !!parser._HtmlBlockH5, parser.pos]
parser.setup_parser("<h5>value</h5>\n\n")
p [:HtmlBlockOpenH5, !!parser._HtmlBlockOpenH5, parser.pos]
parser.setup_parser("<h6>value</h6>\n\n")
p [:HtmlBlockH6, !!parser._HtmlBlockH6, parser.pos]
parser.setup_parser("<h6>value</h6>\n\n")
p [:HtmlBlockOpenH6, !!parser._HtmlBlockOpenH6, parser.pos]
parser.setup_parser("<menu>value</menu>\n\n")
p [:HtmlBlockMenu, !!parser._HtmlBlockMenu, parser.pos]
parser.setup_parser("<menu>value</menu>\n\n")
p [:HtmlBlockOpenMenu, !!parser._HtmlBlockOpenMenu, parser.pos]
parser.setup_parser("<noframes>value</noframes>\n\n")
p [:HtmlBlockNoframes, !!parser._HtmlBlockNoframes, parser.pos]
parser.setup_parser("<noframes>value</noframes>\n\n")
p [:HtmlBlockOpenNoframes, !!parser._HtmlBlockOpenNoframes, parser.pos]
parser.setup_parser("<noscript>value</noscript>\n\n")
p [:HtmlBlockNoscript, !!parser._HtmlBlockNoscript, parser.pos]
parser.setup_parser("<noscript>value</noscript>\n\n")
p [:HtmlBlockOpenNoscript, !!parser._HtmlBlockOpenNoscript, parser.pos]
parser.setup_parser("<ol>value</ol>\n\n")
p [:HtmlBlockOl, !!parser._HtmlBlockOl, parser.pos]
parser.setup_parser("<ol>value</ol>\n\n")
p [:HtmlBlockOpenOl, !!parser._HtmlBlockOpenOl, parser.pos]
parser.setup_parser("<p>value</p>\n\n")
p [:HtmlBlockP, !!parser._HtmlBlockP, parser.pos]
parser.setup_parser("<p>value</p>\n\n")
p [:HtmlBlockOpenP, !!parser._HtmlBlockOpenP, parser.pos]
parser.setup_parser("<pre>value</pre>\n\n")
p [:HtmlBlockPre, !!parser._HtmlBlockPre, parser.pos]
parser.setup_parser("<pre>value</pre>\n\n")
p [:HtmlBlockOpenPre, !!parser._HtmlBlockOpenPre, parser.pos]
parser.setup_parser("<table>value</table>\n\n")
p [:HtmlBlockTable, !!parser._HtmlBlockTable, parser.pos]
parser.setup_parser("<table>value</table>\n\n")
p [:HtmlBlockOpenTable, !!parser._HtmlBlockOpenTable, parser.pos]
parser.setup_parser("<ul>value</ul>\n\n")
p [:HtmlBlockUl, !!parser._HtmlBlockUl, parser.pos]
parser.setup_parser("<ul>value</ul>\n\n")
p [:HtmlBlockOpenUl, !!parser._HtmlBlockOpenUl, parser.pos]
parser.setup_parser("<dd>value</dd>\n\n")
p [:HtmlBlockDd, !!parser._HtmlBlockDd, parser.pos]
parser.setup_parser("<dd>value</dd>\n\n")
p [:HtmlBlockOpenDd, !!parser._HtmlBlockOpenDd, parser.pos]
parser.setup_parser("<dt>value</dt>\n\n")
p [:HtmlBlockDt, !!parser._HtmlBlockDt, parser.pos]
parser.setup_parser("<dt>value</dt>\n\n")
p [:HtmlBlockOpenDt, !!parser._HtmlBlockOpenDt, parser.pos]
parser.setup_parser("<frameset>value</frameset>\n\n")
p [:HtmlBlockFrameset, !!parser._HtmlBlockFrameset, parser.pos]
parser.setup_parser("<frameset>value</frameset>\n\n")
p [:HtmlBlockOpenFrameset, !!parser._HtmlBlockOpenFrameset, parser.pos]
parser.setup_parser("<li>value</li>\n\n")
p [:HtmlBlockLi, !!parser._HtmlBlockLi, parser.pos]
parser.setup_parser("<li>value</li>\n\n")
p [:HtmlBlockOpenLi, !!parser._HtmlBlockOpenLi, parser.pos]
parser.setup_parser("<tbody>value</tbody>\n\n")
p [:HtmlBlockTbody, !!parser._HtmlBlockTbody, parser.pos]
parser.setup_parser("<tbody>value</tbody>\n\n")
p [:HtmlBlockOpenTbody, !!parser._HtmlBlockOpenTbody, parser.pos]
parser.setup_parser("<td>value</td>\n\n")
p [:HtmlBlockTd, !!parser._HtmlBlockTd, parser.pos]
parser.setup_parser("<td>value</td>\n\n")
p [:HtmlBlockOpenTd, !!parser._HtmlBlockOpenTd, parser.pos]
parser.setup_parser("<tfoot>value</tfoot>\n\n")
p [:HtmlBlockTfoot, !!parser._HtmlBlockTfoot, parser.pos]
parser.setup_parser("<tfoot>value</tfoot>\n\n")
p [:HtmlBlockOpenTfoot, !!parser._HtmlBlockOpenTfoot, parser.pos]
parser.setup_parser("<th>value</th>\n\n")
p [:HtmlBlockTh, !!parser._HtmlBlockTh, parser.pos]
parser.setup_parser("<th>value</th>\n\n")
p [:HtmlBlockOpenTh, !!parser._HtmlBlockOpenTh, parser.pos]
parser.setup_parser("<thead>value</thead>\n\n")
p [:HtmlBlockThead, !!parser._HtmlBlockThead, parser.pos]
parser.setup_parser("<thead>value</thead>\n\n")
p [:HtmlBlockOpenThead, !!parser._HtmlBlockOpenThead, parser.pos]
parser.setup_parser("<tr>value</tr>\n\n")
p [:HtmlBlockTr, !!parser._HtmlBlockTr, parser.pos]
parser.setup_parser("<tr>value</tr>\n\n")
p [:HtmlBlockOpenTr, !!parser._HtmlBlockOpenTr, parser.pos]
parser.setup_parser("<script>value</script>\n\n")
p [:HtmlBlockScript, !!parser._HtmlBlockScript, parser.pos]
parser.setup_parser("<script>value</script>\n\n")
p [:HtmlBlockOpenScript, !!parser._HtmlBlockOpenScript, parser.pos]
parser.setup_parser("<head>value</head>\n\n")
p [:HtmlBlockHead, !!parser._HtmlBlockHead, parser.pos]
parser.setup_parser("<head>value</head>\n\n")
p [:HtmlBlockOpenHead, !!parser._HtmlBlockOpenHead, parser.pos]
parser.setup_parser("<!-- x -->")
p [:HtmlComment, !!parser._HtmlComment, parser.pos]
parser.setup_parser("<div/>\n\n")
p [:HtmlBlockSelfClosing, !!parser._HtmlBlockSelfClosing, parser.pos]
parser.setup_parser("<hr>")
p [:HtmlUnclosed, !!parser._HtmlUnclosed, parser.pos]
parser.setup_parser("<a href='page'>x</a>")
p [:HtmlTag, !!parser._HtmlTag, parser.pos]
parser.setup_parser("div")
p [:HtmlBlockType, !!parser._HtmlBlockType, parser.pos]
parser.setup_parser("hr")
p [:HtmlUnclosedType, !!parser._HtmlUnclosedType, parser.pos]
parser.setup_parser("title='item'")
p [:HtmlAttribute, !!parser._HtmlAttribute, parser.pos]
parser.setup_parser("</a>")
p [:HtmlCloseAnchor, !!parser._HtmlCloseAnchor, parser.pos]
parser.setup_parser("</address>")
p [:HtmlBlockCloseAddress, !!parser._HtmlBlockCloseAddress, parser.pos]
parser.setup_parser("</blockquote>")
p [:HtmlBlockCloseBlockquote, !!parser._HtmlBlockCloseBlockquote, parser.pos]
parser.setup_parser("</center>")
p [:HtmlBlockCloseCenter, !!parser._HtmlBlockCloseCenter, parser.pos]
parser.setup_parser("</dd>")
p [:HtmlBlockCloseDd, !!parser._HtmlBlockCloseDd, parser.pos]
parser.setup_parser("</dir>")
p [:HtmlBlockCloseDir, !!parser._HtmlBlockCloseDir, parser.pos]
parser.setup_parser("</div>")
p [:HtmlBlockCloseDiv, !!parser._HtmlBlockCloseDiv, parser.pos]
parser.setup_parser("</dl>")
p [:HtmlBlockCloseDl, !!parser._HtmlBlockCloseDl, parser.pos]
parser.setup_parser("</dt>")
p [:HtmlBlockCloseDt, !!parser._HtmlBlockCloseDt, parser.pos]
parser.setup_parser("</fieldset>")
p [:HtmlBlockCloseFieldset, !!parser._HtmlBlockCloseFieldset, parser.pos]
parser.setup_parser("</form>")
p [:HtmlBlockCloseForm, !!parser._HtmlBlockCloseForm, parser.pos]
parser.setup_parser("</frameset>")
p [:HtmlBlockCloseFrameset, !!parser._HtmlBlockCloseFrameset, parser.pos]
parser.setup_parser("</h1>")
p [:HtmlBlockCloseH1, !!parser._HtmlBlockCloseH1, parser.pos]
parser.setup_parser("</h2>")
p [:HtmlBlockCloseH2, !!parser._HtmlBlockCloseH2, parser.pos]
parser.setup_parser("</h3>")
p [:HtmlBlockCloseH3, !!parser._HtmlBlockCloseH3, parser.pos]
parser.setup_parser("</h4>")
p [:HtmlBlockCloseH4, !!parser._HtmlBlockCloseH4, parser.pos]
parser.setup_parser("</h5>")
p [:HtmlBlockCloseH5, !!parser._HtmlBlockCloseH5, parser.pos]
parser.setup_parser("</h6>")
p [:HtmlBlockCloseH6, !!parser._HtmlBlockCloseH6, parser.pos]
parser.setup_parser("</head>")
p [:HtmlBlockCloseHead, !!parser._HtmlBlockCloseHead, parser.pos]
parser.setup_parser("</li>")
p [:HtmlBlockCloseLi, !!parser._HtmlBlockCloseLi, parser.pos]
parser.setup_parser("</menu>")
p [:HtmlBlockCloseMenu, !!parser._HtmlBlockCloseMenu, parser.pos]
parser.setup_parser("</noframes>")
p [:HtmlBlockCloseNoframes, !!parser._HtmlBlockCloseNoframes, parser.pos]
parser.setup_parser("</noscript>")
p [:HtmlBlockCloseNoscript, !!parser._HtmlBlockCloseNoscript, parser.pos]
parser.setup_parser("</ol>")
p [:HtmlBlockCloseOl, !!parser._HtmlBlockCloseOl, parser.pos]
parser.setup_parser("</p>")
p [:HtmlBlockCloseP, !!parser._HtmlBlockCloseP, parser.pos]
parser.setup_parser("</pre>")
p [:HtmlBlockClosePre, !!parser._HtmlBlockClosePre, parser.pos]
parser.setup_parser("</script>")
p [:HtmlBlockCloseScript, !!parser._HtmlBlockCloseScript, parser.pos]
parser.setup_parser("</table>")
p [:HtmlBlockCloseTable, !!parser._HtmlBlockCloseTable, parser.pos]
parser.setup_parser("</tbody>")
p [:HtmlBlockCloseTbody, !!parser._HtmlBlockCloseTbody, parser.pos]
parser.setup_parser("</td>")
p [:HtmlBlockCloseTd, !!parser._HtmlBlockCloseTd, parser.pos]
parser.setup_parser("</tfoot>")
p [:HtmlBlockCloseTfoot, !!parser._HtmlBlockCloseTfoot, parser.pos]
parser.setup_parser("</th>")
p [:HtmlBlockCloseTh, !!parser._HtmlBlockCloseTh, parser.pos]
parser.setup_parser("</thead>")
p [:HtmlBlockCloseThead, !!parser._HtmlBlockCloseThead, parser.pos]
parser.setup_parser("</tr>")
p [:HtmlBlockCloseTr, !!parser._HtmlBlockCloseTr, parser.pos]
parser.setup_parser("</ul>")
p [:HtmlBlockCloseUl, !!parser._HtmlBlockCloseUl, parser.pos]
