-- liquibase formatted sql
-- changeset HALO:1764243461340 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_format_word_text.sql
-- sqlcl_snapshot src/database/halo/functions/gom_format_word_text.sql:null:0fe9d022338723d3ec8964dad428cb7c53d75af2:create

create or replace function halo.gom_format_word_text (
    p_text         in clob,
    p_addparagraph number default 1
) return clob is 
------------------------------------------------ 
-- Purpose:            Converts Oracle PLSQL formatted text to word-compatible text. This is required for {@xxx} type parameters in DocXTemplater templates
-- Input/Output:        
--        p_text:         source text
-- Version:            1.0, 23-12-2020 (PSP) - HALO 2.3.2
--                     2.0, 07-06-2024 HLP-6748, added handling of nbsp; 
--                     2.1  31-07-2024 added handling for underline and italic

------------------------------------------------ 

    pre       varchar2(20) := '<w:p><w:r><w:t>';
    post      varchar2(20) := '</w:t></w:r></w:p>';
    linebreak varchar2(50) := '</w:t></w:r></w:p><w:p><w:r><w:t>';
    ambersand varchar2(20) := '&amp;';
    l_text    clob;
begin
    dbms_lob.createtemporary(l_text, false);
    l_text := p_text;
    l_text := trim(both chr(10) from l_text);
    l_text := trim(both chr(13) from l_text);
    l_text := replace(l_text, '\\', '/');
    l_text := replace(l_text, '\[', '[');
    l_text := replace(l_text, '\]', ']');
    l_text := replace(l_text, '\*', '*');
    l_text := replace(l_text, '"', '\"'); 
            --l_text := replace(l_text , '>', ')'); 
           -- l_text := replace(l_text , '&', ambersand); 
           -- l_text := replace(l_text , '>', '&gt;'); 
            --l_text := replace(l_text , '<', '('); 
            --l_text := replace(l_text , '<', '&lt;');
    l_text := replace(l_text, '\n', linebreak);
    l_text := replace(l_text,
                      chr(10),
                      linebreak);
    l_text := replace(l_text,
                      chr(13),
                      linebreak);
    l_text := replace(l_text,
                      chr(9),
                      '\t'); 
            -- l_text := replace(l_text , '&', ambersand); 
    l_text := replace(l_text, linebreak || linebreak, linebreak);
    l_text := replace(l_text, ';nbsp;', linebreak);
    l_text := replace(l_text, '**', '');
    l_text := replace(l_text, '~~', '');
    l_text := replace(l_text, '(u)', '');
    l_text := replace(l_text, '(/u)', '');
    if p_addparagraph = 1 then
        l_text := pre
                  || l_text
                  || post;
    end if;

    return l_text;
end;
/

