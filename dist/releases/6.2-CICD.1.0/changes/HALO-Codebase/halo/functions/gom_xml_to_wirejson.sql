-- liquibase formatted sql
-- changeset HALO:1764246102532 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_xml_to_wirejson.sql
-- sqlcl_snapshot src/database/halo/functions/gom_xml_to_wirejson.sql:null:79d23360283af734cb00000f1343698a32bcc45a:create

create or replace function halo.gom_xml_to_wirejson (
    xmlstr in clob
) return clob as 
------------------------------------------------ 
-- Purpose:            Converts Katalon XML to WIREJSON format 
-- Input/Output:       xmlstr: XML formatted Katalon test script, returns: JSON formattet WIREJSON test script 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    l_xml     sys.xmltype;
    l_output  clob;
    l_prefix  varchar2(500) := '{"id": "",  "name": "wiki",  "url": "",  "tests": [{    "id": "",    "name": "",    "commands": [';
    l_postfix varchar2(500) := ']}]}';
    cursor xmlrows is
    select
            json_object(
                key 'command' is scripts."command",
                key 'target' is scripts."target",
                key 'value' is scripts."value"
            )
        action
    from
        (
            select
                script."command",
                script."target",
                script."value"
            from
                (
                    select
                        xmlstr
                    from
                        dual
                ) xmldoc,
                xmltable ( '/TestCase/selenese'
                        passing xmltype.createxml(xmldoc.xmlstr)
                    columns
                        "command" varchar2(500) path './command',
                        "target" varchar2(500) path './target',
                        "value" varchar2(500) path './value'
                ) script
        ) scripts;

begin
    l_output := l_output || l_prefix;
    for testrec in xmlrows loop
        l_output := l_output
                    || testrec.action
                    || ',';
    end loop;

    l_output := trim(trailing ',' from l_output);
    l_output := l_output || l_postfix;
    return l_output;
end gom_xml_to_wirejson;
/

