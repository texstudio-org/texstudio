# Editing a TeX document

## Creating a new document

There are two different ways to create a new document that are described
in the following subsections:

### Setting the preamble of a TeX document

To define the preamble of your document, you can use the "Quick start"
wizard ("Wizard" menu).

![Quick Start](images/quickstartwizard.webp)

This dialog allows you to set the main features of your document (class,
paper size, encoding\...).
Note: You can add other options by clicking the "+" buttons. All your
settings are recorded.

You can also type your own preamble model in the editor: with the
"Copy/Paste" or "Save As" commands, you can use it for a new
document.

### Using Templates to start a new document

For new documents, templates can be used by using the command "File/New
from template". A dialog gives a selection of templates.

![Templates](images/template.webp)

You can either create a new editor document from the template or create
it as file(s) on disk and open these in the editor. The former option is
not available for multi-file templates.

New templates can be created by using the command "File/Make Template"
on an opened document which you like to have as a template. Note that
this dialog currently does not support the full capabilities of the
template system. In particular you cannot supply a preview image or
create a multi-file template with it. You'll have to do this manually
(see [The template format](background.md#the-document-template-format) below).

User-added templates can be edited or deleted by using the context menu
in the template selection dialog. Built-in templates cannot be
changed.

User templates are saved in the `/templates/user/` subdirectory of the
config directory.

## Structure your document

To define a new part in your document (part, section, subsection, \...)
with TeXstudio, just use this combo box button in the format toolbar of
the main toolbar:

![Sectioning](images/doc3.webp)


## Browsing your document

### The Structure View

The "Structure View" (left panel) lets you quickly reach any part of
your document. All you need to do is to click on any item (label,
section\...) and you will be taken to the beginning of the corresponding
area in the editor. The mechanism for jumping to a line no longer
only considers line numbers but really remembers text lines. Thus adding
and removing lines will not lead to jumps to wrong locations.

A light-blue background shows the present cursor position in the text in the
structure view as well. A greenish background denotes sections which are
in the appendix.

![Structure View](images/structureview.webp)

The "Structure View" is automatically updated as you type. You can
also use the "Refresh Structure" (menu "Idefix") command at any
moment.

The structure view shows labels, sections, includes, beamer blocks
and todos.

There are two kinds of todos that will be listed:
a) todos from a todo-like command, e.g. \\todo{} from the package todonotes.
b) todo-comments: This is a comment with a "% TODO" or "%todo". You can
adapt the regular expression for other comments to be marked as
todo-comment in *options/advanced editor/Regular Expression for TODO
comment*, e.g. `%\s?[A-Z][A-Z_-]+` for any comment starting
with at least two capital letters.

The structure view also offers a context menu which allows one to
copy/cut all text which belongs to a section (including subsection) and
paste it before or after a section. Sections can be indented/unindented,
which means that the hierarchy level is changed by one, i.e. \\section
is changed to \\subsection, and all subsections are treated accordingly

### The TOC View

The side panel on the left offers a TOC view. The TOC shows the structure of your
whole document by means of section commands (part, section, subsection,
...). A mouse-over shows you in which file the section actually is.

![TOC View](images/TOC_standard.webp)

The image shows this: A root file named `document.tex` that includes the
file named `file1.tex`. The root file contains the section "Main text",
while `file1.tex` contains the subsection "External". By placing the mouse
pointer over this subsection in the TOC view, you find the file name
`file1.tex` in the mouse-over. This works even if the file is not open
(but the document must be loaded by TeXstudio, see Automatically load
included files in editor settings). In this case a mouse click on the
subsection in the TOC will open the file for you. Notice the different
shades of color that indicate the sections are in different files. It
can happen that an included file doesn't contain any sections. Then the
file name itself appears in the TOC (without file extension):

![TOC View with file](images/TOC_file.webp)

The mouse-over now would show the name of the file that includes
`file1.tex` (namely `document.tex`). The indentation shows that the text of
`file1.tex` is part of the section "Main text". You may like to choose a
different color in the configuration dialog (see option Use color in
global TOC in [advanced editor settings](configuration.md#configuring-the-advanced-editor-settings-advanced-option)).

### Using Bookmarks

You can use bookmarks in the editor of TeXstudio. This can help keep
text lines in mind and speed up navigation between them. To the left of
the editor's text area is a bookmark column that displays the bookmark
icons. Here you can open a context menu (see image below) and select the
bookmark you want to set for a text line. Each of the ten numbered
bookmarks can be used only once (when you set it a second time in the
same editor, then the first one is removed), while the unnamed bookmark
can be used many times. Also you can remove bookmarks with the first
entry in the menu. A faster way of setting bookmarks is clicking with the
left mouse button in the bookmark column and TeXstudio will choose a
bookmark or remove an existing one.

![Bookmarks in TeXstudio](images/bookmark1.webp)

You may choose the Bookmarks view of the left side panel, which shows
the text for each line with a bookmark of all editors. With the ease of
a mouse click you can jump to the text line in the editor. A tooltip
shows the surrounding context of the line (see left image below). The
lines are ordered in the order you created the bookmarks. A context menu
allows you to change the order of lines or remove bookmarks (see right
image below).

![Tooltip in view Bookmarks](images/bookmark2.webp)  ![Context menu in view Bookmarks](images/bookmark3.webp)

You probably noticed the three buttons (placed in the status line) on
the lower right side of the TeXstudio window, which look like bookmarks
1, 2, and 3 (see image Bookmarks above). With a click you can jump to the
corresponding bookmark in the current editor. In fact this is a subset
of the actions you can find in the menu Edit/Goto Bookmark shown in the
following image in the middle. This menu also shows you the shortcuts
you can use (you may miss Ctrl+0 at the end of the list, but this
shortcut resets the zoom level of the editor). From the Edit/Go to menu
you can choose the entry `Line` to jump to a line with a given line number.
You may want to use Previous mark or Next mark to find unnamed
bookmarks. For the sake of completeness it should be said that a bookmark
is one of several types of markers (see [The log files](compiling.md#the-log-files)).
You can toggle the bookmark of the line with the text cursor using the
actions from the menu Edit/Toggle Bookmark, which can be seen in the
following image on the right.


![Edit/Go to](images/bookmark4.webp) ![Edit/Goto Bookmark](images/bookmark5.webp) ![Edit/Toggle Bookmark](images/bookmark6.webp)


## Formatting your text

You can quickly set the format of a part of your text with the format part of the central toolbar.
More options are available in the "LaTeX" menu. Commonly used formatting commands like `\textbf` are also available as shortcuts, here `CTRL+B`.

![Format Toolbar](images/tb_central_format.webp)

```{note}
A selected text can be directly framed by certain
environments. Example: while clicking on the button "Bold" or pressing `CTRL+B` after
having selected the word "Hello", you will obtain the code:
`\textbf{Hello}`.
```

### Capitalization

The menu "Edit" -\> "Text Operations" contains a few methods for
changing the capitalization of selected text:

-   To Lowercase
-   To Uppercase
-   To Titlecase (strict)
-   To Titlecase (smart)

Both variants of "To Titlecase" leave small words like a, the, of etc.
in lowercase. Additionally, "To Titlecase (smart)" does not convert
any words containing capital letters, assuming they are acronyms which
require a fixed capitalization (e.g. "TeXstudio").

### Escaping reserved characters

If you have text containing reserved TeX characters and want the text to
appear literally in your document, you have to escape the reserved
characters to prevent LaTeX from interpreting them. The following
functions take care of that (Menu: Idefix or context menu on the editor):

-   Paste to LaTeX: Takes the text from the clipboard and escapes
    reserved characters prior to pasting into the editor.
-   Convert to LaTeX: Escapes the reserved characters in the current
    selection.

For example: "Less than 10% of computer users know the meaning of
$PATH." will be converted to "Less than 10\\% of computer users know
the meaning of \\\$PATH."

## Inserting a list

The usual list environments code can be inserted quickly via the
"LaTeX/List Environment" menu. Alternatively you can use the [environment completion](#environment-completion).

```{note}
The shortcut for the \\item command is `Ctrl+Shift+I`.
```

## Inserting a table

With the "Tabular" wizard ("Wizard" menu), the LaTeX code for a
tabular environment can be quickly generated.

The cells can be filled manually. Copy and paste from a spreadsheet program works as well.
The wizard allows some tabular manipulation for borders, cell merging and column alignment.
Once the code is generated, it cannot be changed again with the wizard.

![Tabular Wizard](images/wizard_tabular.webp)

### Manipulating tables

TeXstudio provides some commands to ease handling of tables. The
commands are located at LaTeX → Manipulate Table and in the Table
toolbar. Please be aware that some unexpected results may arise if the
table constructing commands get too complex. The following commands are
offered:

| Function | Description |
| --- | ------ |
| ![](../../../images-ng/colibre/addRow.svg) | Adds a row after the current row |
| ![](../../../images-ng/colibre/remRow.svg) | Removes the table row in which the cursor is |
| ![](../../../images-ng/colibre/addCol.svg) | Adds a column in the complete table after the current cursor position. If the cursor is positioned at start of line, first column, the column is added as new first column. |
| ![](../../../images-ng/colibre/pasteCol.svg) | Pastes a column in the complete table after the current cursor position. If the cursor is positioned at start of line, first column, the column is added as new first column. |
| ![](../../../images-ng/colibre/remCol.svg) | Removes current column |
| ![](../../../images-ng/colibre/cutCol.svg) | Removes current column and stores it in clipboard. Use with *paste column* |
| ![](../../../images-ng/colibre/alignCols.svg) | Aligns the column separators (ampersand) by introducing whitespace. The text in the cells is aligned according to the specification in the table header. This helps reading the table source. |

The following functions are only accessible via the "LaTeX/Manipulate Tables" menu:

-   Add/Remove \\hline: add/remove `\hline` in all rows following the
    current row. If a command `\hline` is already present, no second
    command is placed.
-   Remodel the table after a template, see [below](#using-table-templates).

TeXstudio also allows block cursors. Press `Ctrl+Alt`
and drag the cursor with the mouse. The [block cursor](#block-cursor) works like a set of
normal cursors. You can copy and paste text as usual. Also you can type
in new text, which will be added in every row.
Pressing `Esc` or clicking somewhere into the text leaves this mode.

![Block Selection](images/block_selection.webp)

### Using table templates

TeXstudio offers the possibility to reformat an existing LaTeX table
after a table template.

For example, you have entered the following table into TXS:

```latex
\begin{tabular}{ll}
a&b\\
c&d\\
\end{tabular}
```

Place the cursor inside the table and select the menu "LaTeX/Manipulate
Tables/Remodel Table Using Template".

Now you can select a template which defines the formatting of the table.
A number of templates are predefined by TXS:

-   fullyframed\_firstBold
-   fullyframed\_longtable
-   plain\_tabular
-   plain\_tabularx
-   rowcolors\_tabular

By selecting the first entry, the table is reformatted to:

```latex
\begin{tabular}{|l|l|}
\hline
\textbf{a}&\textbf{b}\\ \hline
c&d\\ \hline
\end{tabular}
```

These templates give the opportunity to easily reformat tables in a
predefined fashion, thus achieving a uniform table style in a document,
even if the tables are entered in a very simple style.

The definition of new templates is described [here](background.md#creating-table-templates).

## Inserting a "tabbing" environment

To help you insert a "tabbing" code, you can use the "Tabbing"
wizard ("Wizard" menu):

![Tabbing Wizard](images/wizard_tabbing.webp)

## Inserting a picture

TeXstudio offers various ways to insert pictures into the LaTeX code.

### Inserting pictures via menu

To insert a picture in your document, just use the
command in the "LaTeX" -\> "Input/Include Files" -\> "\includegraphics{file}" menu. Then click on the "browse" button in
the dialog to select the graphic file.

![Figure Environment](images/insertImage_menu.webp)

```{note}
You can insert a "figure" LaTeX environment ("LaTeX -
Environments" menu) before inserting the picture.
```

### Inserting a picture using a "wizard"

TeXstudio offers a wizard for handling graphics insertion code in your document. "Graphics
Options" defines the optional parameters of
`\includegraphics[options]{file}`. While the most used width/height
attributes can be easily set, alternatively you have full control with
the user-defined setting.

The code is placed inside a `figure` environment with the given position suggestions.

By pressing the "Save as default" button the current settings (except
file, caption and label) are stored and will hence be used as default
when you open the wizard.

The wizard also comes into play when you drag and drop an image file to your
document or use copy in explorer and paste in TeXstudio. Together with
the adjustable default parameters this makes insertion of new pictures
very fast. Furthermore, if you start the wizard while the cursor is on
picture code, the wizard is used to manipulate the existing picture
settings.

![Figure Wizard](images/wizard_figure.webp)

## Cross References and notes

This toolbox in the toolbar allows you to insert quickly the \label,
\cite, \ref, \footnote\... commands.

![Structure View Labels](images/tb_reference.webp)

Selecting "ref" from the toolbox (or the menu "LaTeX/Cross References") opens a dialog which lets you select a reference and inserts the complete code.
All other commands will be inserted with empty arguments.

![Inserting reference](images/insert_ref.webp)

The labels used in your documents are displayed in the "Structure View".
A right click on a label there allows you to insert it as a reference or with a reference command at the current cursor position.

![Inserting reference from structure view](images/insert_ref_fromStructure.webp)

Another option is to use the [auto completer](#referencebibid-completion).

### Finding reference use

The context menu on labels in the structure view (see above) offers "find usage".
This searches in all source files of the document (see [root file](background.md#about-documents-separated-into-several-files)) and finds the occurrence of that particular reference.
Here all the references may be changed by changing "Replace by" and clicking "Replace All".

![Find reference usage](images/findUsage.webp)

```{note}
If references in hidden documents are changed, they will be saved automatically when a compilation run is started. Otherwise you will be asked if you want to save when closing TeXstudio or closing all files which belong to that document.
```


## Inserting math formulas

The math part of the "Central" toolbar allows you to insert the most common mathematical
forms (\frac, \sqrt\... commands), the "Math" toolbar allows entering delimiter tags like \left and \right.

![Math part of Central Toolbar](images/tb_central_math.webp)  ![Math Delimiter Toolbar](images/tb_math.webp)

You can toggle the "in-line math" environment with the "\$..\$"
button in the "Central" toolbar (`Ctrl+Shift+M`) or in the "Math" menu.
The "display math - [\...]" environment is only available in the menu (or via shortcut `Alt+Shift+M`).

The "Symbols panel" in the side panel offers the insertion of hundreds of mathematical symbols and special characters.
The list can be sorted by categories like "all", "greek", "operators", etc.
You can also directly search for parts of the command.
A right click on the symbol allows you to declare it as favorite, insert the command or, if available, insert the Unicode character into the text.
TeXstudio keeps track of which symbols have been used here, so the most used will be listed as well.

![Symbol Panel](images/symbol_panel.webp)

You can also define the format of your mathematical text via the
"Math" menu.

For the "array" environments, a wizard (like the "Tabular" wizard)
is available in the "Wizard" menu. With this wizard, you can select
the environment: array, matrix, pmatrix\....

The cells can be edited directly.

![Array Wizard](images/wizard_array.webp)

## Auto Completion

### Command completion

Whenever you press `\` followed by a letter, a list of possible LaTeX
tags are shown. If you type additional
letters, the list is filtered, so that only the tags starting with the
already written text are shown. If the list contains words which all
start with the same letter combination, you can press `Tab` to complete
all common letters. If there are no more common letter to complete in the list, `Tab`
selects this one to do the completion, like `Enter`. This behavior is
similar to tab completion in bash shells. You can also press `Ctrl+Space`
to open this completer whenever you want.

![open completer](images/completer.webp)

If a tag has different options, a short descriptive text is inserted
into your text, telling you the meaning of each option. You can press
`Ctrl+Left`, `Ctrl+Right` to select all positions.

If you change a command by completing a new command, only the command
name is substituted. The same is true for environments, where the
environment is changed in the `\begin`- and `\end`-command.

The completer has several operation modes which are shown in the tabs
below the command list. You can switch to the next mode by pressing `Shift+Space`.

-   Typical: list only typical commands and filter out rather unusual
    commands.
-   Most used: list only commands which have already been used in the
    completer by the user. This is empty if txs has not been used before.
-   Fuzzy: search the command in a fuzzy way. The command needs to
    contain all given letters in the same order though with an arbitrary
    number of letters between them. E.g. `\bf` lists, among others,
    \\**b**egin{**f**igure}
-   All: list all known commands.

### Text completion

Furthermore normal text can be completed by starting to type a word and
pressing `Ctrl+Space`. All appropriate words in the current document are
used as possible suggestions.

![text completion](images/completer_text.webp)

### Environment completion

If an environment is to be inserted, typing in the beginning of the
environment name and pressing `Ctrl+Alt+Space` gives suggestions for
adequate environments which are inserted completely with
`\begin{env}...\end{env}`.

```{tab} Entering env-name
![env completing before](images/completer_env_before.webp)
```

```{tab} Completing env-name
![env completing after pressing keys](images/completer_env.webp)
```

### Reference/BibID completion

When entering reference commands, the completer offers those commands prefilled with potential references.

If a reference is changed or the command offers to enter several references, the completer can suggest available references.

It works the same for *BibIDs*.

```{tab} Reference command completion
![completing reference command](images/completer_ref.webp)
```

```{tab} Reference completion
![completing references](images/completer_reference.webp)
```

### KeyVal completion

TeXstudio knows the possible keys and values for a number of commands.
The completer opens automatically when entering keys or pressing `,` to start the next key.
It also treats lengths specifically to offer only these when appropriate.

```{tab} Complete key
![KeyVal completion](images/completer_keys.webp)
```

```{tab} Complete length value
![KeyVal completion](images/completer_length.webp)
```

### Filename completion

TeXstudio can also complete filenames, mainly for `\include`- and `\includegraphics`-commands.

If the completer selection is on an image file, that image is previewed as a tooltip.

```{tab} File name completion
![completing filename](images/completer_filename.webp)
```

```{tab} File name completion with preview
![completing filename preview](images/completer_filename_preview.webp)
```

### User tags completion

And finally, user tags can be assigned an abbreviation which can also be
used with completion. Just type in the start of the abbreviation and
start the completion with `Ctrl+Space`. The abbreviation should show up in
the completion list, especially marked with "abbreviation (Usertag)".
They can be defined in the [personal macros](advanced.md#personal-macros).
The abbreviation may start with a backslash (`\`) allowing autostart of the completer.

```{tab} Abbreviation
![completing user tag](images/completer_usertag_text.webp)
```

```{tab} Abbreviation starting with backslash
![completing user tag with backslash](images/completer_usertag.webp)
```

### User constructs completion

TeXstudio remembers used mathematical expressions (user constructs) which are likely reused and provides them in the completer.
These constructs are of the form
1) `\symbol_`*something*
2) `\mathcmd{`*something*`}`

This feature can be disabled, see [configuration](configuration.md#configuring-the-autocompletion).

## Spell check

TeXstudio checks the spelling as you type.
Right-click on the word to
open a menu with a list of possible corrections. In this context menu
you can also add the word to the ignore list.

![Spelling error](images/spelling_error.webp)

```{note}
If your dictionary is very
large (\> 5MB), opening the context menu and showing possible
suggestions can take some seconds. If you don't need the suggestion,
you can press Shift while right-clicking and don't have to wait.
```

The active language is shown at the bottom of the main window.
You can directly select a different language by clicking on the language code, see [also](configuration.md#configuring-the-spell-checker).

![active language](images/active_language.webp)

```{note}
More languages may be available in the configuration dialog, as txs filters the available languages here to a predefined set plus all previously used languages.
```

The spell checking dialog, which can be opened from the menu *Tools/Check Spelling..* or with `CTRL+:`,
allows searching for these underlined spelling mistakes starting from the current cursor position.

It scrolls and selects the next misspelled word and offers suggestions to correct it. You may choose one of the suggestions, type something on your own in the `replace with` field or choose to ignore it.
`Adding` means to permanently add the found word as correct in the spell checker. The `Show User Words` button allows checking that list and also removing mistakenly added words.

![Spell checking dialog](images/speller_dialog.webp)

## Syntax check

TeXstudio tries to determine if a command is correct by an internal list of valid commands.
It also tries to understand command context to some degree, so it can see that math commands outside a math environment are not correct.

![Syntax error](images/syntax_error.webp)

A tooltip on the error marking states the reason why txs thinks that there is an error.

The supported error types are:

-   Unrecognized commands
-   Commands outside the proper environment, especially math commands
-   Missing `\begin`/`\end` commands
-   Unrecognized key/value in some key/value options, e.g. `\includegraphics[*keyval option*]...`
-   Mismatch in defined/realized column number in tabular-like environments

![Syntax error with tool tip](images/syntax_error_tooltip.webp)

```{caution}
LaTeX commands and especially LaTeX syntax are too complex to successfully check them completely.
Marked errors are probably real errors except in special environments, but that does **not** guarantee an error-free document.
However, the syntax marking may help to find issues significantly, especially in tabular environments.
```

## Thesaurus

TeXstudio has integrated a simple thesaurus. OpenOffice 2.x databases
are used for this. By placing the cursor on a word and activating the
thesaurus (`Ctrl+Shift+F8` or Edit/Thesaurus), it tries to find synonyms
for this word. Please be patient if you start the thesaurus for the first
time since loading the database just occurs then and can take a few
moments.

![Thesaurus](images/thesaurus.webp)

The first line to the left contains the word for which a synonym is
searched. The list below gives a list of word classes. These can be
chosen to reduce the number of suggestions. The column to the right
contains the list of suggested synonyms. A selected word from this list
appears in the first line to the right as a proposition for replacement of
the text. This word can be changed manually. It is also used to do
further investigations for words and their synonyms which "start with"
or "contain" that word. With "lookup" it can be directly used to
look for a synonym for that word.

The thesaurus can be selected in the [configuration](configuration.md#configuring-the-thesaurus).

## Searching in the document

As any editor, TeXstudio offers to search (and replace) text within an open file.
### Searching text
The search is performed in a search panel below the actual text, activated either with `Ctrl+F` or Edit/Searching/Find. Options can be chosen by enabling/disabling the option next to the search text box.

| Icon | function |
| ---- | -------- |
| ![](../../../images-ng/colibre/down.svg) | find next |
| ![](../../../images-ng/colibre/up.svg)   | find previous |
| ![](../../../images-ng/colibre/count.svg)   | count matches |
| ![](../../../images-ng/colibre/case.svg) | select case sensitivity (activated, case sensitive) |
| ![](../../../images-ng/colibre/word.svg)   | find only complete words |
| ![](../../../images-ng/colibre/regex.svg)   | use regular expression, see below |
| ![](../../../images-ng/colibre/highlight.svg)   | highlight all matches |
| ![](../../../images-ng/colibre/cursor.svg)   | start search from cursor/start of document |
| ![](../../../images-ng/colibre/selection.svg)   | limit search to previously selected text |
| ![](../../../images-ng/colibre/all.svg)   | filter search results like 'all', 'math', 'non-math', etc. |
| ![](../../../images-ng/colibre/extend.svg)   | extended search, see [here](#extended-search) |

Regular expressions follow Perl regex syntax, see also [Perl's regular expression documentation](http://perldoc.perl.org/perlre.html) and [Perl's regular expression tutorial](http://perldoc.perl.org/perlretut.html).

### Replacing text
The search panel extends to offer a replacement when pressing `Ctrl+R` or Edit/Searching/Replace.

| Icon | function |
| ---- | -------- |
| ![](../../../images-ng/colibre/replacedown.svg) | replace and find next |
| ![](../../../images-ng/colibre/replaceup.svg)   | replace and find previous |
| ![](../../../images-ng/colibre/replaceall.svg)   | replace all remaining matches |
| ![](../../../images-ng/colibre/prompt.svg) | ask every time before replacing |
| ![](../../../images-ng/colibre/escape.svg)   | use escaped number to insert found groups, see Perl regex above |

![search panel](images/searchpanel.webp)

### Extended search
The extended search feature allows you to search within all files associated with a document.
The search word is updated when pressing "+" again on the search panel. "Update search" searches with the given search word again through all specified files.
The drop-down menu allows searching within a "Project", i.e. all files belonging to one document, "All Docs", i.e. all open documents in TeXstudio, or a single "Current Doc".

The option "Files on disk" searches all the text in TeX files in the same folder as the current document. The folder and the file filter can be changed.

In the list of search results, a double-click on a match jumps to the location in the file. Hovering over an entry previews the applied replacements. The matches can be selected/deselected to limit the results which are replaced by the replacement text by pressing "Replace all".

![extended search pane](images/extendedSearch.webp)

## Handling large projects
This section describes what support TXS provides for larger projects.

Large projects usually are split into several included files.
In order to speed up compilation, the package [subfiles](https://www.ctan.org/pkg/subfiles) offers compilation of the current document only. TXS automatically loads all included files, so that it can provide proposals for user commands, labels and bibitems. To speed up reloading a project, TXS caches all files, meaning it writes this information to disk. When reloading that project, all loaded but not open (hidden) sub-files are just opened from the cached information which speeds up the reloading significantly. Obviously this only works when restoring a previously opened project; the initial opening may take a bit longer, see [also](background.md#about-documents-separated-into-several-files).

## File Explorer
In the sidepanel, a file explorer can be shown which shows all files in the same directory as the current editor file.
Files can be opened by double-click. 
Drag and drop of images opens the image wizard, drag and drop of a tex file puts "\include{filename}" at the current cursor position.

## Collaborative Editing (Pair programming)

TeXstudio allows collaborative editing on documents. Collaborative editing means that a second person on a different computer can access the files of a shared folder after being told a special access code. The other computer can contact your computer, download all files of that folder and start browsing and editing these files as well.
You will see the other person's cursor movement as well as any changes instantly.

### Inviting collaborators
Here you need to start a host server by clicking "Tools/Start sharing folders".
It will take the folder of the current file to set a folder to share.

```{caution}
Please be aware that **all** files in that folder will be visible and accessible by your collaborator!
```

Once the server is successfully started, a symbol in the panel will appear to notify you.

![Server connected](images/ethersync_status_panel.webp)

The tooltip on that icon will tell you the folder which is used for sharing as well as the current access code. The context menu (right-click) on the icon offers to copy the code into the clipboard.
This access code in the form of `4-alpha-button` needs to be communicated to the collaborator for them to access this folder (as long as the host server is running).

![Copy access code](images/ethersync_status_panel_copyCode.webp)

Once they connect to any of those files, TeXstudio gets notified. If the file is open in your TeXstudio, their cursor will appear as a blue cursor. Any changes will directly appear in your file as well.
So will your cursor position and changes appear in their editor.

Once the connection is closed ("Tools/Disconnect from collaboration" or TeXstudio is closed), the changes will not be synchronized any more and neither their changes nor yours are exchanged.

### Joining collaboration

In order to join another user for collaboration, an access code is needed.
If that has been communicated, connect to the host user with "Tools/Connect to other user for collaboration".

TeXstudio asks for the access code and connects to the other user.
If that was successful, the status panel (see [above](#inviting-collaborators)) will turn green.
The data will be copied into your collaboration folder, see [configuration](configuration.md#configuring-collaboration).
You can open any file there and you will see the cursor as well as any changes from any other connected editors instantly.

The connection is closed when you disconnect from collaboration ("Tools/Disconnect from collaboration" or close TeXstudio).

## Special Commands

### Delete word/command/environment

With the shortcut Alt+Del, the word under the cursor is deleted. If it
is a command, the command is deleted including opening and closing
braces. E.g. `\textbf{text}` leaves `text`. If it is an environment,
the enclosing `\begin`/`\end` are removed.
In case matching delimiters are highlighted like `()`, both are removed.

### Rename environment

If you place the cursor on an environment name, after a moment a
mirror cursor is activated on the environment name which allows
synchronous change of the environment name in the \begin and
\end command. So if you want to change a
`\begin{tabular}...\end{tabular}` construction to
`\begin{tabularx}...\end{tabularx}`, place the text cursor on
`tabular`, wait for a second and then, after the mirror cursor
appears, change `tabular` to `tabularx`.

```{note}
You can also double-click on the environment name to activate the mirror cursor.
```

### Close delimiter or environment

With the shortcut Alt+Return, the last open delimiter (e.g. `{`) or the last open environment will be closed by inserting the corresponding text at the cursor position (e.g. `}` in case of an open brace or `\end{...}` in case of an open environment).

### Cut Buffer

If you select something and then start to type in a command and complete
it, the selection is put in as the first argument. E.g. you have a `text`,
select it and start typing `\textbf`, a command which is completed. The
resulting text is `\textbf{text}`.

### Block cursor

TeXstudio supports block cursors (or multiple cursors).
Cursors can be added by `Ctrl+Alt`+left click.
Alternatively pressing `Ctrl+Alt+Up/Down` also adds block cursors.
The cursors can jointly move, add and remove text and select characters.
Pressing `Esc` or clicking into the text ends the block cursor mode.

![block cursor](images/blockCursor.webp)

By clicking `Ctrl+Shift`+left click a block from the current cursor to the mouse position is selected.

![block cursor with selection](images/blockCursor_selection.webp)

## Working with Many Documents

### Tabs and Document Switching
Each tab provides a context menu:

![Context menu of a tab showing the actions](images/tabContextMenu.webp) 

A tooltip on a tab shows the full file path of the document.

### Document Lists with Filters
TeXstudio offers filterable lists for navigating many documents:

- *Open Documents:* Menu `View / List Of Open Documents`  
- *Recent Files:* Menu `File / Open Recent / File List`

  Recent entries can be removed via the context menu.

The filter supports multiple words; all must appear in a matching entry.

*Examples:*  
Filter `chapter intro` shows only entries containing both words.

Following filters search for `filename.tex` and add line or column numbers:

- `filename.tex:120` : opens selected file at line 120  
- `filename.tex:120;5` : opens selected file at line 120, column 5  

![Filterable file list with filter field and example entries.](images/fileList.webp) 

## Working with Views

### Opening a Second View
A split view can be created via the tab context menu using `Move to Other View`.
If no second view exists, it is created automatically.

```{note}
A document can only be shown in one view at a time.
```

When the last document in a view is closed, the empty view is removed automatically.

![Two views visible, each with its own tab bar.](images/splitScreen.webp) 

### Arranging Views
The two views can be arranged:

- side by side with `Split Horizontally`
- one above the other with `Split Vertically`

These actions are available in the tab context menu.

### Adjusting the Splitter
A splitter separates the two views. It can be:

- dragged to resize the views
- double‑clicked to reset to equal size
