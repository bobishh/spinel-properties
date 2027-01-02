# targets: RDoc::Markdown#_References RDoc::Markdown#_Reference RDoc::Markdown#_NonindentSpace RDoc::Markdown#_Label RDoc::Markdown#_SkipBlock RDoc::Markdown#_BlankLine RDoc::Markdown#_Sp RDoc::Markdown#_Spacechar RDoc::Markdown#_Newline RDoc::Markdown#_RawLine RDoc::Markdown#_SetextBottom1 RDoc::Markdown#_SetextBottom2 RDoc::Markdown#_Notes RDoc::Markdown#_Note RDoc::Markdown#_RawNoteReference RDoc::Markdown#_root RDoc::Markdown#_Doc RDoc::Markdown#_BOM RDoc::Markdown#_Block RDoc::Markdown#_BlockQuote RDoc::Markdown#_BlockQuoteRaw RDoc::Markdown#_StartList RDoc::Markdown#_Verbatim RDoc::Markdown#_VerbatimChunk RDoc::Markdown#_NonblankIndentedLine RDoc::Markdown#_IndentedLine RDoc::Markdown#_Indent RDoc::Markdown#_CodeFence RDoc::Markdown#_Ticks3 RDoc::Markdown#_Table RDoc::Markdown#_TableHead RDoc::Markdown#_TableItem2 RDoc::Markdown#_HorizontalRule RDoc::Markdown#_Heading RDoc::Markdown#_SetextHeading RDoc::Markdown#_SetextHeading1 RDoc::Markdown#_SetextHeading2 RDoc::Markdown#_AtxHeading RDoc::Markdown#_AtxStart RDoc::Markdown#_AtxInline RDoc::Markdown#_Inline RDoc::Markdown#_Str RDoc::Markdown#_NormalChar RDoc::Markdown#_SpecialChar RDoc::Markdown#_ExtendedSpecialChar RDoc::Markdown#_StrChunk RDoc::Markdown#_Endline RDoc::Markdown#_LineBreak RDoc::Markdown#_TerminalEndline RDoc::Markdown#_NormalEndline RDoc::Markdown#_Eof RDoc::Markdown#_Line RDoc::Markdown#_OrderedList RDoc::Markdown#_Enumerator RDoc::Markdown#_BulletList RDoc::Markdown#_Bullet RDoc::Markdown#_DefinitionList RDoc::Markdown#_DefinitionListItem RDoc::Markdown#_DefinitionListLabel RDoc::Markdown#_DefinitionListDefinition RDoc::Markdown#_StyleBlock RDoc::Markdown#_InStyleTags RDoc::Markdown#_StyleOpen RDoc::Markdown#_Para RDoc::Markdown#_Inlines RDoc::Markdown#_UlOrStarLine RDoc::Markdown#_UlLine RDoc::Markdown#_StarLine RDoc::Markdown#_Space RDoc::Markdown#_Strong RDoc::Markdown#_StrongStar RDoc::Markdown#_StrongUl RDoc::Markdown#_Emph RDoc::Markdown#_EmphStar RDoc::Markdown#_EmphUl RDoc::Markdown#_Strike RDoc::Markdown#_Image RDoc::Markdown#_Link RDoc::Markdown#_ExplicitLink RDoc::Markdown#_ExplicitLinkWithLabel RDoc::Markdown#_ReferenceLink RDoc::Markdown#_ReferenceLinkDouble RDoc::Markdown#_ReferenceLinkSingle RDoc::Markdown#_AutoLink RDoc::Markdown#_AutoLinkUrl RDoc::Markdown#_AutoLinkEmail RDoc::Markdown#_NoteReference RDoc::Markdown#_InlineNote RDoc::Markdown#_Code RDoc::Markdown#_Ticks1 RDoc::Markdown#_Ticks2 RDoc::Markdown#_Ticks4 RDoc::Markdown#_Ticks5 RDoc::Markdown#_RawHtml RDoc::Markdown#_Entity RDoc::Markdown#_HexEntity RDoc::Markdown#_DecEntity RDoc::Markdown#_CharEntity RDoc::Markdown#_EscapedChar RDoc::Markdown#_Symbol RDoc::Markdown#_Plain RDoc::Markdown#_ListTight RDoc::Markdown#_ListItemTight RDoc::Markdown#_ListBlock RDoc::Markdown#_ListBlockLine RDoc::Markdown#_ListContinuationBlock RDoc::Markdown#_ListLoose RDoc::Markdown#_ListItem RDoc::Markdown#_Whitespace RDoc::Markdown#_Alphanumeric RDoc::Markdown#_Spnl RDoc::Markdown#_RefSrc RDoc::Markdown#_Nonspacechar RDoc::Markdown#_RefTitle RDoc::Markdown#_RefTitleSingle RDoc::Markdown#_RefTitleDouble RDoc::Markdown#_Source RDoc::Markdown#_SourceContents RDoc::Markdown#_Title RDoc::Markdown#_TitleSingle RDoc::Markdown#_TitleDouble RDoc::Markdown#_RawNoteBlock RDoc::Markdown#_OptionallyIndentedLine RDoc::Markdown#_TableItem RDoc::Markdown#_TableLine RDoc::Markdown#_TableAlign RDoc::Markdown#_TableAlign2 RDoc::Markdown#_TableRow RDoc::Markdown#_AlphanumericAscii RDoc::Markdown#_Quoted RDoc::Markdown#_StyleClose
require "rubygems"
require "rdoc"
require "rdoc/markdown"
parser = RDoc::Markdown.new(RDoc::Markdown::DEFAULT_EXTENSIONS.dup)
parser.parse("initial")
parser.setup_parser("[x]: file\n\n")
p [:References, !!parser._References, parser.pos]
parser.setup_parser("[x]: file\n\n")
p [:Reference, !!parser._Reference, parser.pos]
parser.setup_parser(" ")
p [:NonindentSpace, !!parser._NonindentSpace, parser.pos]
parser.setup_parser("[x]")
p [:Label, !!parser._Label, parser.pos]
parser.setup_parser("word\n\n")
p [:SkipBlock, !!parser._SkipBlock, parser.pos]
parser.setup_parser("\n")
p [:BlankLine, !!parser._BlankLine, parser.pos]
parser.setup_parser(" ")
p [:Sp, !!parser._Sp, parser.pos]
parser.setup_parser(" ")
p [:Spacechar, !!parser._Spacechar, parser.pos]
parser.setup_parser("\n")
p [:Newline, !!parser._Newline, parser.pos]
parser.setup_parser("word\n\n")
p [:RawLine, !!parser._RawLine, parser.pos]
parser.setup_parser("===\n")
p [:SetextBottom1, !!parser._SetextBottom1, parser.pos]
parser.setup_parser("---\n")
p [:SetextBottom2, !!parser._SetextBottom2, parser.pos]
parser.setup_parser("[^x]: text\n\n")
p [:Notes, !!parser._Notes, parser.pos]
parser.setup_parser("[^x]: text\n\n")
p [:Note, !!parser._Note, parser.pos]
parser.setup_parser("[^x]")
p [:RawNoteReference, !!parser._RawNoteReference, parser.pos]
parser.setup_parser("word\n\n")
p [:root, !!parser._root, parser.pos]
parser.setup_parser("word\n\n")
p [:Doc, !!parser._Doc, parser.pos]
parser.setup_parser("﻿")
p [:BOM, !!parser._BOM, parser.pos]
parser.setup_parser("word\n\n")
p [:Block, !!parser._Block, parser.pos]
parser.setup_parser("> text\n\n")
p [:BlockQuote, !!parser._BlockQuote, parser.pos]
parser.setup_parser("> text\n\n")
p [:BlockQuoteRaw, !!parser._BlockQuoteRaw, parser.pos]
parser.setup_parser("word\n\n")
p [:StartList, !!parser._StartList, parser.pos]
parser.setup_parser("    text\n\n")
p [:Verbatim, !!parser._Verbatim, parser.pos]
parser.setup_parser("    text\n\n")
p [:VerbatimChunk, !!parser._VerbatimChunk, parser.pos]
parser.setup_parser("    text\n\n")
p [:NonblankIndentedLine, !!parser._NonblankIndentedLine, parser.pos]
parser.setup_parser("    text\n\n")
p [:IndentedLine, !!parser._IndentedLine, parser.pos]
parser.setup_parser("    text\n\n")
p [:Indent, !!parser._Indent, parser.pos]
parser.setup_parser("```ruby\n1\n```\n\n")
p [:CodeFence, !!parser._CodeFence, parser.pos]
parser.setup_parser("```")
p [:Ticks3, !!parser._Ticks3, parser.pos]
parser.setup_parser("|one|two|\n|:---|---:|\n|a|b|\n")
p [:Table, !!parser._Table, parser.pos]
parser.setup_parser("|one|two|\n|:---|---:|\n|a|b|\n")
p [:TableHead, !!parser._TableHead, parser.pos]
parser.setup_parser("|one|two|\n|:---|---:|\n|a|b|\n")
p [:TableItem2, !!parser._TableItem2, parser.pos]
parser.setup_parser("---\n\n")
p [:HorizontalRule, !!parser._HorizontalRule, parser.pos]
parser.setup_parser("# title\n\n")
p [:Heading, !!parser._Heading, parser.pos]
parser.setup_parser("Title\n===\n")
p [:SetextHeading, !!parser._SetextHeading, parser.pos]
parser.setup_parser("Title\n===\n")
p [:SetextHeading1, !!parser._SetextHeading1, parser.pos]
parser.setup_parser("Title\n---\n")
p [:SetextHeading2, !!parser._SetextHeading2, parser.pos]
parser.setup_parser("# title\n\n")
p [:AtxHeading, !!parser._AtxHeading, parser.pos]
parser.setup_parser("# title\n\n")
p [:AtxStart, !!parser._AtxStart, parser.pos]
parser.setup_parser("word\n\n")
p [:AtxInline, !!parser._AtxInline, parser.pos]
parser.setup_parser("word\n\n")
p [:Inline, !!parser._Inline, parser.pos]
parser.setup_parser("word\n\n")
p [:Str, !!parser._Str, parser.pos]
parser.setup_parser("word\n\n")
p [:NormalChar, !!parser._NormalChar, parser.pos]
parser.setup_parser("*")
p [:SpecialChar, !!parser._SpecialChar, parser.pos]
parser.setup_parser("^")
p [:ExtendedSpecialChar, !!parser._ExtendedSpecialChar, parser.pos]
parser.setup_parser("word\n\n")
p [:StrChunk, !!parser._StrChunk, parser.pos]
parser.setup_parser("\n")
p [:Endline, !!parser._Endline, parser.pos]
parser.setup_parser("  \nmore")
p [:LineBreak, !!parser._LineBreak, parser.pos]
parser.setup_parser("\n")
p [:TerminalEndline, !!parser._TerminalEndline, parser.pos]
parser.setup_parser("\nmore")
p [:NormalEndline, !!parser._NormalEndline, parser.pos]
parser.setup_parser("")
p [:Eof, !!parser._Eof, parser.pos]
parser.setup_parser("word\n\n")
p [:Line, !!parser._Line, parser.pos]
parser.setup_parser("1. item\n\n")
p [:OrderedList, !!parser._OrderedList, parser.pos]
parser.setup_parser("1. item\n\n")
p [:Enumerator, !!parser._Enumerator, parser.pos]
parser.setup_parser("- one\n- two\n\n")
p [:BulletList, !!parser._BulletList, parser.pos]
parser.setup_parser("- one\n- two\n\n")
p [:Bullet, !!parser._Bullet, parser.pos]
parser.setup_parser("word\n: definition\n\n")
p [:DefinitionList, !!parser._DefinitionList, parser.pos]
parser.setup_parser("word\n: definition\n\n")
p [:DefinitionListItem, !!parser._DefinitionListItem, parser.pos]
parser.setup_parser("word\n: definition\n\n")
p [:DefinitionListLabel, !!parser._DefinitionListLabel, parser.pos]
parser.setup_parser(": definition\n\n")
p [:DefinitionListDefinition, !!parser._DefinitionListDefinition, parser.pos]
parser.setup_parser("<style>p{}</style>\n\n")
p [:StyleBlock, !!parser._StyleBlock, parser.pos]
parser.setup_parser("<style>p{}</style>\n\n")
p [:InStyleTags, !!parser._InStyleTags, parser.pos]
parser.setup_parser("<style>p{}</style>\n\n")
p [:StyleOpen, !!parser._StyleOpen, parser.pos]
parser.setup_parser("word\n\n")
p [:Para, !!parser._Para, parser.pos]
parser.setup_parser("word\n\n")
p [:Inlines, !!parser._Inlines, parser.pos]
parser.setup_parser("****")
p [:UlOrStarLine, !!parser._UlOrStarLine, parser.pos]
parser.setup_parser("____")
p [:UlLine, !!parser._UlLine, parser.pos]
parser.setup_parser("****")
p [:StarLine, !!parser._StarLine, parser.pos]
parser.setup_parser(" ")
p [:Space, !!parser._Space, parser.pos]
parser.setup_parser("**word**")
p [:Strong, !!parser._Strong, parser.pos]
parser.setup_parser("**word**")
p [:StrongStar, !!parser._StrongStar, parser.pos]
parser.setup_parser("__word__")
p [:StrongUl, !!parser._StrongUl, parser.pos]
parser.setup_parser("*word*")
p [:Emph, !!parser._Emph, parser.pos]
parser.setup_parser("*word*")
p [:EmphStar, !!parser._EmphStar, parser.pos]
parser.setup_parser("_word_")
p [:EmphUl, !!parser._EmphUl, parser.pos]
parser.setup_parser("~~word~~")
p [:Strike, !!parser._Strike, parser.pos]
parser.setup_parser("![x](file)")
p [:Image, !!parser._Image, parser.pos]
parser.setup_parser("[x](file)")
p [:Link, !!parser._Link, parser.pos]
parser.setup_parser("[x](file)")
p [:ExplicitLink, !!parser._ExplicitLink, parser.pos]
parser.setup_parser("[x](file)")
p [:ExplicitLinkWithLabel, !!parser._ExplicitLinkWithLabel, parser.pos]
parser.setup_parser("[x]")
p [:ReferenceLink, !!parser._ReferenceLink, parser.pos]
parser.setup_parser("[x][ref]")
p [:ReferenceLinkDouble, !!parser._ReferenceLinkDouble, parser.pos]
parser.setup_parser("[x]")
p [:ReferenceLinkSingle, !!parser._ReferenceLinkSingle, parser.pos]
parser.setup_parser("<https://example.invalid>")
p [:AutoLink, !!parser._AutoLink, parser.pos]
parser.setup_parser("<https://example.invalid>")
p [:AutoLinkUrl, !!parser._AutoLinkUrl, parser.pos]
parser.setup_parser("<a@example.invalid>")
p [:AutoLinkEmail, !!parser._AutoLinkEmail, parser.pos]
parser.setup_parser("[^x]")
p [:NoteReference, !!parser._NoteReference, parser.pos]
parser.setup_parser("^[note]")
p [:InlineNote, !!parser._InlineNote, parser.pos]
parser.setup_parser("`item`")
p [:Code, !!parser._Code, parser.pos]
parser.setup_parser("`")
p [:Ticks1, !!parser._Ticks1, parser.pos]
parser.setup_parser("``")
p [:Ticks2, !!parser._Ticks2, parser.pos]
parser.setup_parser("````")
p [:Ticks4, !!parser._Ticks4, parser.pos]
parser.setup_parser("`````")
p [:Ticks5, !!parser._Ticks5, parser.pos]
parser.setup_parser("<a href='page'>x</a>")
p [:RawHtml, !!parser._RawHtml, parser.pos]
parser.setup_parser("&amp;")
p [:Entity, !!parser._Entity, parser.pos]
parser.setup_parser("&#x41;")
p [:HexEntity, !!parser._HexEntity, parser.pos]
parser.setup_parser("&#65;")
p [:DecEntity, !!parser._DecEntity, parser.pos]
parser.setup_parser("&amp;")
p [:CharEntity, !!parser._CharEntity, parser.pos]
parser.setup_parser("\\*")
p [:EscapedChar, !!parser._EscapedChar, parser.pos]
parser.setup_parser("*")
p [:Symbol, !!parser._Symbol, parser.pos]
parser.setup_parser("word\n\n")
p [:Plain, !!parser._Plain, parser.pos]
parser.setup_parser("- one\n- two\n\n")
p [:ListTight, !!parser._ListTight, parser.pos]
parser.setup_parser("- one\n- two\n\n")
p [:ListItemTight, !!parser._ListItemTight, parser.pos]
parser.setup_parser("word\n\n")
p [:ListBlock, !!parser._ListBlock, parser.pos]
parser.setup_parser("word\n\n")
p [:ListBlockLine, !!parser._ListBlockLine, parser.pos]
parser.setup_parser("    text\n\n")
p [:ListContinuationBlock, !!parser._ListContinuationBlock, parser.pos]
parser.setup_parser("- one\n\n- two\n\n")
p [:ListLoose, !!parser._ListLoose, parser.pos]
parser.setup_parser("- one\n- two\n\n")
p [:ListItem, !!parser._ListItem, parser.pos]
parser.setup_parser(" ")
p [:Whitespace, !!parser._Whitespace, parser.pos]
parser.setup_parser("word\n\n")
p [:Alphanumeric, !!parser._Alphanumeric, parser.pos]
parser.setup_parser(" ")
p [:Spnl, !!parser._Spnl, parser.pos]
parser.setup_parser("word\n\n")
p [:RefSrc, !!parser._RefSrc, parser.pos]
parser.setup_parser("word\n\n")
p [:Nonspacechar, !!parser._Nonspacechar, parser.pos]
parser.setup_parser("\"text\"\n")
p [:RefTitle, !!parser._RefTitle, parser.pos]
parser.setup_parser("'text'\n")
p [:RefTitleSingle, !!parser._RefTitleSingle, parser.pos]
parser.setup_parser("\"text\"\n")
p [:RefTitleDouble, !!parser._RefTitleDouble, parser.pos]
parser.setup_parser("word\n\n")
p [:Source, !!parser._Source, parser.pos]
parser.setup_parser("word\n\n")
p [:SourceContents, !!parser._SourceContents, parser.pos]
parser.setup_parser("'text')")
p [:Title, !!parser._Title, parser.pos]
parser.setup_parser("'text')")
p [:TitleSingle, !!parser._TitleSingle, parser.pos]
parser.setup_parser("\"text\")")
p [:TitleDouble, !!parser._TitleDouble, parser.pos]
parser.setup_parser("word\n\n")
p [:RawNoteBlock, !!parser._RawNoteBlock, parser.pos]
parser.setup_parser("word\n\n")
p [:OptionallyIndentedLine, !!parser._OptionallyIndentedLine, parser.pos]
parser.setup_parser("cell|")
p [:TableItem, !!parser._TableItem, parser.pos]
parser.setup_parser("|:---|---:|\n")
p [:TableLine, !!parser._TableLine, parser.pos]
parser.setup_parser("---:")
p [:TableAlign, !!parser._TableAlign, parser.pos]
parser.setup_parser("|:---|---:|\n")
p [:TableAlign2, !!parser._TableAlign2, parser.pos]
parser.setup_parser("|one|two|\n|:---|---:|\n|a|b|\n")
p [:TableRow, !!parser._TableRow, parser.pos]
parser.setup_parser("word\n\n")
p [:AlphanumericAscii, !!parser._AlphanumericAscii, parser.pos]
parser.setup_parser("\"text\"")
p [:Quoted, !!parser._Quoted, parser.pos]
parser.setup_parser("</style>")
p [:StyleClose, !!parser._StyleClose, parser.pos]
