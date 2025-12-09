-- liquibase formatted sql
-- changeset HALO:1764324125162 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_meddra_xml_structure.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_meddra_xml_structure.sql:null:2b6961b89d940a72faa8e9f184bd31b72dbd9b9d:create

create or replace function halo.gom_get_meddra_xml_structure (
    p_version        in number,
    p_language       in varchar2,
    p_code           in varchar2,
    p_lvl            in varchar,
    p_include_parent in number default 0,
    p_include_llt    in number default 0
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns a part of the MedDRA XML structure used for the tree browser (page 223)
-- Input/Output:        
-- Version:            1.0, 2024-02-01
-- Changes:            1.0, Created (PSP) 
--                     2.0, 10-03-2024 PSP, Updated to use the data_long column 
--                     3.0, 14-03-2024 PSP, Flipped to use short treegrid format 
------------------------------------------------  
    l_clob   clob;
    l_parent varchar2(5) := '/I';
begin
    if p_include_parent = 1 then
        l_parent := null; -- Do skip one level if including parent;
    end if;
    if p_lvl = 'SOC' then
        select
            xmlserialize(content extract(
                xmltype((
                    select
                        data_long
                    from
                        gom_meddra_dict_xml_full
                    where
                            language = p_language
                        and version = p_version
                )),
                '/Grid/Body/B/I[@C="'
                || p_code
                || '"]'
                || l_parent
            ) as clob)
        into l_clob
        from
            dual;

    elsif p_lvl = 'HLGT' then
        select
            xmlserialize(content extract(
                xmltype((
                    select
                        data_long
                    from
                        gom_meddra_dict_xml_full
                    where
                            language = p_language
                        and version = p_version
                )),
                '/Grid/Body/B/I/I[@C="'
                || p_code
                || '"]'
                || l_parent
            ) as clob)
        into l_clob
        from
            dual;

    elsif p_lvl = 'HLT' then
        select
            xmlserialize(content extract(
                xmltype((
                    select
                        data_long
                    from
                        gom_meddra_dict_xml_full
                    where
                            language = p_language
                        and version = p_version
                )),
                '/Grid/Body/B/I/I/I[@C="'
                || p_code
                || '"]'
                || l_parent
            ) as clob)
        into l_clob
        from
            dual;
            
     -- Enable to include LLT level (Currently not used / supported)
    elsif
        p_lvl = 'PT'
        and p_include_llt = 1
    then
        select
            xmlserialize(content extract(
                xmltype((
                    select
                        data_long
                    from
                        gom_meddra_dict_xml_full
                    where
                            language = p_language
                        and version = p_version
                )),
                '/Grid/Body/B/I/I/I/I[@C="'
                || p_code
                || '"]'
                || l_parent
            ) as clob)
        into l_clob
        from
            dual;

    end if;

    return l_clob;
exception
    when others then
        return null;
end;
/

