-- liquibase formatted sql
-- changeset HALO:1764246490391 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_mq_query_data.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_mq_query_data.sql:null:d0e5d2260266ee6bc032df670b2b16fbe697125b:create

create or replace procedure halo.gom_get_mq_query_data (
    p_selected_query  in number default null,
    p_master_id       in number,
    p_selected_level  in varchar2,
    p_meddra_version  in number default null,
    p_meddra_language in varchar2 default null,
    p_return_clob     out clob
) as

    l_clob            clob;
    l_clob_meddra     clob;
    l_meddra_version  number := nvl(p_meddra_version,
                                   gom_get_common_profile_value('Dictionaries', 'MedDRA version'));
    l_meddra_language varchar2(3) := nvl(p_meddra_language, 'EN');
    l_query_type      varchar2(100);
begin
    dbms_lob.createtemporary(l_clob, false);
    dbms_lob.createtemporary(l_clob_meddra, false);

    -- Get collections
    if nvl(p_selected_level, 'MQ') in ( 'SOC', 'HLGT', 'HLT', 'PT' ) then
        select
            xmlelement(
                "Grid",
                xmlelement(
                    "Body",
                    xmlelement(
                        b,
                        gom_get_meddra_xml_structure(l_meddra_version,
                                                     l_meddra_language,
                                                     nvl(p_selected_query, p_master_id),
                                                     p_selected_level,
                                                     1,
                                                     1)
                    )
                )
            ).getclobval()
        into l_clob_meddra
        from
            dual;

    else
        begin
            select
                xmlelement(
                    "Grid",
                    xmlelement(
                        "Body",
                        xmlelement(
                            b,
                            xmlagg(xmlelement(
                                i,
                                   xmlattributes(
                                       -- Level 1
                                    t1.lvl as l,
                                   t1.code as c,
                                   nvl(
                                        case
                                            when t1.lvl = 'SOC'  then
                                                (
                                                    select
                                                        soc_name
                                                    from
                                                        meddra_full
                                                    where
                                                            meddra_version = l_meddra_version
                                                        and language_code = l_meddra_language
                                                        and t1.code = soc_code
                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                )
                                            when t1.lvl = 'HLGT' then
                                                (
                                                    select
                                                        hlgt_name
                                                    from
                                                        meddra_full
                                                    where
                                                            meddra_version = l_meddra_version
                                                        and language_code = l_meddra_language
                                                        and hlgt_code = t1.code
                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                )
                                            when t1.lvl = 'HLT'  then
                                                (
                                                    select
                                                        hlt_name
                                                    from
                                                        meddra_full
                                                    where
                                                            meddra_version = l_meddra_version
                                                        and language_code = l_meddra_language
                                                        and hlt_code = t1.code
                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                )
                                            when t1.lvl = 'PT'   then
                                                (
                                                    select
                                                        pt_name
                                                    from
                                                        meddra_full
                                                    where
                                                            meddra_version = l_meddra_version
                                                        and language_code = l_meddra_language
                                                        and pt_code = t1.code
                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                )
                                            when t1.lvl = 'LLT'  then
                                                (
                                                    select
                                                        llt_name
                                                    from
                                                        meddra_full
                                                    where
                                                            meddra_version = l_meddra_version
                                                        and language_code = l_meddra_language
                                                        and llt_code = t1.code
                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                )
                                            when t1.lvl = 'SMQ'  then
                                                (
                                                    select
                                                        smq_name
                                                    from
                                                        meddra_smq_list
                                                    where
                                                            language_code = l_meddra_language
                                                        and meddra_version = l_meddra_version
                                                        and smq_code =(
                                                            select
                                                                substr(source_system_ref,
                                                                       instr(source_system_ref, '-', -1) + 1,
                                                                       length(source_system_ref))
                                                            from
                                                                gom_process_master
                                                            where
                                                                    master_id = t1.code
                                                                and current_revision = 1
                                                        )
                                                )
                                        end,
                                        replace(t1.name, '"', '')) as s,
                                   t1.path as p,
                                   t1.category as "Cat",
                                   t1.scope as sc,
                                   null as o,
                                   t1.weight as "weight",
                                   case
                                       when t1.hierarchy = '0' then
                                                null
                                       else
                                           t1.hierarchy
                                   end
                                    as h,
                                   case
                                            when t1.lvl = 'PT'  then
                                                'PT'
                                            when t1.lvl = 'LLT' then
                                                'LLT'
                                            else
                                                'Node'
                                   end
                                    as "Def",
                                   case
                                       when t1.lvl = 'LLT' then
                                                '0'
                                       else
                                           '1'
                                   end
                                    as "CanSelect",
                                   null as t
                                ),

                                    -- MedDRA 
                                   case
                                       when t1.lvl in('SOC', 'HLGT', 'HLT') then
                                            gom_get_meddra_xml_structure(p_meddra_version, p_meddra_language, t1.code, t1.lvl, 0,
                                                                         1)
                                   end,
                                   (
                                    select
                                        xmlagg(xmlelement(
                                            i,
                                               xmlattributes(
                                                    -- Level 2
                                                x.term_level as l,
                                               x.code as c,
                                               nvl(
                                                    case
                                                        when x.term_level = 'SOC'  then
                                                            (
                                                                select
                                                                    soc_name
                                                                from
                                                                    meddra_full
                                                                where
                                                                        meddra_version = l_meddra_version
                                                                    and language_code = l_meddra_language
                                                                    and x.code = soc_code
                                                                fetch first 1 rows only /* We just translate - not finding specific items */
                                                            )
                                                        when x.term_level = 'HLGT' then
                                                            (
                                                                select
                                                                    hlgt_name
                                                                from
                                                                    meddra_full
                                                                where
                                                                        meddra_version = l_meddra_version
                                                                    and language_code = l_meddra_language
                                                                    and hlgt_code = x.code
                                                                fetch first 1 rows only /* We just translate - not finding specific items */
                                                            )
                                                        when x.term_level = 'HLT'  then
                                                            (
                                                                select
                                                                    hlt_name
                                                                from
                                                                    meddra_full
                                                                where
                                                                        meddra_version = l_meddra_version
                                                                    and language_code = l_meddra_language
                                                                    and hlt_code = x.code
                                                                fetch first 1 rows only /* We just translate - not finding specific items */
                                                            )
                                                        when x.term_level = 'PT'   then
                                                            (
                                                                select
                                                                    pt_name
                                                                from
                                                                    meddra_full
                                                                where
                                                                        meddra_version = l_meddra_version
                                                                    and language_code = l_meddra_language
                                                                    and pt_code = x.code
                                                                fetch first 1 rows only /* We just translate - not finding specific items */
                                                            )
                                                        when x.term_level = 'LLT'  then
                                                            (
                                                                select
                                                                    llt_name
                                                                from
                                                                    meddra_full
                                                                where
                                                                        meddra_version = l_meddra_version
                                                                    and language_code = l_meddra_language
                                                                    and llt_code = x.code
                                                                fetch first 1 rows only /* We just translate - not finding specific items */
                                                            )
                                                        when x.term_level = 'SMQ'  then
                                                            (
                                                                select
                                                                    smq_name
                                                                from
                                                                    meddra_smq_list
                                                                where
                                                                        language_code = l_meddra_language
                                                                    and meddra_version = l_meddra_version
                                                                    and smq_code =(
                                                                        select
                                                                            substr(source_system_ref,
                                                                                   instr(source_system_ref, '-', -1) + 1,
                                                                                   length(source_system_ref))
                                                                        from
                                                                            gom_process_master
                                                                        where
                                                                                master_id = x.code
                                                                            and current_revision = 1
                                                                    )
                                                            )
                                                    end,
                                                    replace(x.term_name, '"', '')) as s,
                                               x.path as p,
                                               x.category as "Cat",
                                               null as sc,
                                               x.scope as o,
                                               x.weight as "weight",
                                               case
                                                   when x.term_level in('LLT', 'PT') then
                                                            null
                                                   else
                                                       (
                                                                select
                                                                    sub.child_num_3
                                                                from
                                                                         gom_process_master ms
                                                                    join gom_process_child sub on sub.child_id = ms.master_id
                                                                                                  and sub.child_revision = ms.revision
                                                                                                  and ms.master_id = x.code
                                                                                                  and page_id = 291
                                                                                                  and ms.current_revision = 1
                                                            )
                                               end
                                                as h,
                                               case
                                                        when x.term_level = 'PT' then
                                                            'PT'
                                                        when t1.lvl = 'LLT'      then
                                                            'LLT'
                                                        else
                                                            'Node'
                                               end
                                                as "Def",
                                               case
                                                   when x.term_level = 'LLT' then
                                                            '0'
                                                   else
                                                       '1'
                                               end
                                                as "CanSelect",
                                               x.selection_type as t
                                            ),   
                                                           -- MedDRA 
                                               case
                                                   when x.term_level in('SOC', 'HLGT', 'HLT') then
                                                        gom_get_meddra_xml_structure(p_meddra_version, p_meddra_language, x.code, x.term_level
                                                        , 0,
                                                                                     1)
                                               end, 

                                                           -- SMQs 
                                               (
                                                select
                                                    xmlagg(xmlelement(
                                                        i,
                                                           xmlattributes(
																-- Level 3
                                                            x2.term_level as l,
                                                           x2.code as c,
                                                           nvl(
                                                                case
                                                                    when x2.term_level = 'SOC'  then
                                                                        (
                                                                            select
                                                                                soc_name
                                                                            from
                                                                                meddra_full
                                                                            where
                                                                                    meddra_version = l_meddra_version
                                                                                and language_code = l_meddra_language
                                                                                and x2.code = soc_code
                                                                            fetch first 1 rows only /* We just translate - not finding specific items */
                                                                        )
                                                                    when x2.term_level = 'HLGT' then
                                                                        (
                                                                            select
                                                                                hlgt_name
                                                                            from
                                                                                meddra_full
                                                                            where
                                                                                    meddra_version = l_meddra_version
                                                                                and language_code = l_meddra_language
                                                                                and hlgt_code = x2.code
                                                                            fetch first 1 rows only /* We just translate - not finding specific items */
                                                                        )
                                                                    when x2.term_level = 'HLT'  then
                                                                        (
                                                                            select
                                                                                hlt_name
                                                                            from
                                                                                meddra_full
                                                                            where
                                                                                    meddra_version = l_meddra_version
                                                                                and language_code = l_meddra_language
                                                                                and hlt_code = x2.code
                                                                            fetch first 1 rows only /* We just translate - not finding specific items */
                                                                        )
                                                                    when x2.term_level = 'PT'   then
                                                                        (
                                                                            select
                                                                                pt_name
                                                                            from
                                                                                meddra_full
                                                                            where
                                                                                    meddra_version = l_meddra_version
                                                                                and language_code = l_meddra_language
                                                                                and pt_code = x2.code
                                                                            fetch first 1 rows only /* We just translate - not finding specific items */
                                                                        )
                                                                    when x2.term_level = 'LLT'  then
                                                                        (
                                                                            select
                                                                                llt_name
                                                                            from
                                                                                meddra_full
                                                                            where
                                                                                    meddra_version = l_meddra_version
                                                                                and language_code = l_meddra_language
                                                                                and llt_code = x2.code
                                                                            fetch first 1 rows only /* We just translate - not finding specific items */
                                                                        )
                                                                    when x2.term_level = 'SMQ'  then
                                                                        (
                                                                            select
                                                                                smq_name
                                                                            from
                                                                                meddra_smq_list
                                                                            where
                                                                                    language_code = l_meddra_language
                                                                                and meddra_version = l_meddra_version
                                                                                and smq_code =(
                                                                                    select
                                                                                        substr(source_system_ref,
                                                                                               instr(source_system_ref, '-', -1) + 1,
                                                                                               length(source_system_ref))
                                                                                    from
                                                                                        gom_process_master
                                                                                    where
                                                                                            master_id = x2.code
                                                                                        and current_revision = 1
                                                                                )
                                                                        )
                                                                end,
                                                                replace(x2.term_name, '"', '')) as s,
                                                           x2.path as p,
                                                           x2.category as "Cat",
                                                           null as sc,
                                                           x2.scope as o,
                                                           x2.weight as "weight",
                                                           case
                                                               when x2.term_level in('LLT', 'PT') then
                                                                        null
                                                               else
                                                                   (
                                                                            select
                                                                                sub.child_num_3
                                                                            from
                                                                                     gom_process_master ms
                                                                                join gom_process_child sub on sub.child_id = ms.master_id
                                                                                                              and sub.child_revision = ms.revision
                                                                                                              and ms.master_id = x2.code
                                                                                                              and page_id = 291
                                                                                                              and ms.current_revision = 1
                                                                        )
                                                           end
                                                            as h,
                                                           case
                                                                    when x2.term_level = 'PT' then
                                                                        'PT'
                                                                    when t1.lvl = 'LLT'       then
                                                                        'LLT'
                                                                    else
                                                                        'Node'
                                                           end
                                                            as "Def",
                                                           case
                                                               when x2.term_level = 'LLT' then
                                                                        '0'
                                                               else
                                                                   '1'
                                                           end
                                                            as "CanSelect",
                                                           x2.selection_type as t
                                                        ),

                                                                   -- MedDRA 
                                                           case
                                                               when x2.term_level in('SOC', 'HLGT', 'HLT') then
                                                                    gom_get_meddra_xml_structure(p_meddra_version, p_meddra_language,
                                                                    x2.code, x2.term_level, 0,
                                                                                                 1)
                                                           end, 

                                                                   -- SMQs 
                                                           (
                                                            select
                                                                xmlagg(xmlelement(
                                                                    i,
                                                                       xmlattributes(
                                                                            -- Level 4
                                                                        x3.term_level as l,
                                                                       x3.code as c,
                                                                       nvl(
                                                                            case
                                                                                when x3.term_level = 'SOC'  then
                                                                                    (
                                                                                        select
                                                                                            soc_name
                                                                                        from
                                                                                            meddra_full
                                                                                        where
                                                                                                meddra_version = l_meddra_version
                                                                                            and language_code = l_meddra_language
                                                                                            and x3.code = soc_code
                                                                                        fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                    )
                                                                                when x3.term_level = 'HLGT' then
                                                                                    (
                                                                                        select
                                                                                            hlgt_name
                                                                                        from
                                                                                            meddra_full
                                                                                        where
                                                                                                meddra_version = l_meddra_version
                                                                                            and language_code = l_meddra_language
                                                                                            and hlgt_code = x3.code
                                                                                        fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                    )
                                                                                when x3.term_level = 'HLT'  then
                                                                                    (
                                                                                        select
                                                                                            hlt_name
                                                                                        from
                                                                                            meddra_full
                                                                                        where
                                                                                                meddra_version = l_meddra_version
                                                                                            and language_code = l_meddra_language
                                                                                            and hlt_code = x3.code
                                                                                        fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                    )
                                                                                when x3.term_level = 'PT'   then
                                                                                    (
                                                                                        select
                                                                                            pt_name
                                                                                        from
                                                                                            meddra_full
                                                                                        where
                                                                                                meddra_version = l_meddra_version
                                                                                            and language_code = l_meddra_language
                                                                                            and pt_code = x3.code
                                                                                        fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                    )
                                                                                when x3.term_level = 'LLT'  then
                                                                                    (
                                                                                        select
                                                                                            llt_name
                                                                                        from
                                                                                            meddra_full
                                                                                        where
                                                                                                meddra_version = l_meddra_version
                                                                                            and language_code = l_meddra_language
                                                                                            and llt_code = x3.code
                                                                                        fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                    )
                                                                                when x3.term_level = 'SMQ'  then
                                                                                    (
                                                                                        select
                                                                                            smq_name
                                                                                        from
                                                                                            meddra_smq_list
                                                                                        where
                                                                                                language_code = l_meddra_language
                                                                                            and meddra_version = l_meddra_version
                                                                                            and smq_code =(
                                                                                                select
                                                                                                    substr(source_system_ref,
                                                                                                           instr(source_system_ref, '-'
                                                                                                           , -1) + 1,
                                                                                                           length(source_system_ref))
                                                                                                from
                                                                                                    gom_process_master
                                                                                                where
                                                                                                        master_id = x3.code
                                                                                                    and current_revision = 1
                                                                                            )
                                                                                    )
                                                                            end,
                                                                            replace(x3.term_name, '"', '')) as s,
                                                                       x3.path as p,
                                                                       x3.category as "Cat",
                                                                       null as sc,
                                                                       x3.scope as o,
                                                                       x3.weight as "weight",
                                                                       case
                                                                           when x3.term_level in('LLT', 'PT') then
                                                                                    null
                                                                           else
                                                                               (
                                                                                        select
                                                                                            sub.child_num_3
                                                                                        from
                                                                                                 gom_process_master ms
                                                                                            join gom_process_child sub on sub.child_id = ms.master_id
                                                                                                                          and sub.child_revision = ms.revision
                                                                                                                          and ms.master_id = x3.code
                                                                                                                          and page_id = 291
                                                                                                                          and ms.current_revision = 1
                                                                                    )
                                                                       end
                                                                        as h,
                                                                       case
                                                                                when x3.term_level = 'PT' then
                                                                                    'PT'
                                                                                when t1.lvl = 'LLT'       then
                                                                                    'LLT'
                                                                                else
                                                                                    'Node'
                                                                       end
                                                                        as "Def",
                                                                       case
                                                                           when x3.term_level = 'LLT' then
                                                                                    '0'
                                                                           else
                                                                               '1'
                                                                       end
                                                                        as "CanSelect",
                                                                       x3.selection_type as t
                                                                    ),

                                                                               -- MedDRA 
                                                                       case
                                                                           when x3.term_level in('SOC', 'HLGT', 'HLT') then
                                                                                gom_get_meddra_xml_structure(p_meddra_version, p_meddra_language
                                                                                , x3.code, x3.term_level, 0,
                                                                                                             1)
                                                                       end,
                                                                               -- SMQs 
                                                                       (
                                                                        select
                                                                            xmlagg(xmlelement(
                                                                                i,
                                                                                   xmlattributes(
                                                                                        -- Level 5
                                                                                    x4.term_level as l,
                                                                                   x4.code as c,
                                                                                   nvl(
                                                                                        case
                                                                                            when x4.term_level = 'SOC'  then
                                                                                                (
                                                                                                    select
                                                                                                        soc_name
                                                                                                    from
                                                                                                        meddra_full
                                                                                                    where
                                                                                                            meddra_version = l_meddra_version
                                                                                                        and language_code = l_meddra_language
                                                                                                        and x4.code = soc_code
                                                                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                                )
                                                                                            when x4.term_level = 'HLGT' then
                                                                                                (
                                                                                                    select
                                                                                                        hlgt_name
                                                                                                    from
                                                                                                        meddra_full
                                                                                                    where
                                                                                                            meddra_version = l_meddra_version
                                                                                                        and language_code = l_meddra_language
                                                                                                        and hlgt_code = x4.code
                                                                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                                )
                                                                                            when x4.term_level = 'HLT'  then
                                                                                                (
                                                                                                    select
                                                                                                        hlt_name
                                                                                                    from
                                                                                                        meddra_full
                                                                                                    where
                                                                                                            meddra_version = l_meddra_version
                                                                                                        and language_code = l_meddra_language
                                                                                                        and hlt_code = x4.code
                                                                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                                )
                                                                                            when x4.term_level = 'PT'   then
                                                                                                (
                                                                                                    select
                                                                                                        pt_name
                                                                                                    from
                                                                                                        meddra_full
                                                                                                    where
                                                                                                            meddra_version = l_meddra_version
                                                                                                        and language_code = l_meddra_language
                                                                                                        and pt_code = x4.code
                                                                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                                )
                                                                                            when x4.term_level = 'LLT'  then
                                                                                                (
                                                                                                    select
                                                                                                        llt_name
                                                                                                    from
                                                                                                        meddra_full
                                                                                                    where
                                                                                                            meddra_version = l_meddra_version
                                                                                                        and language_code = l_meddra_language
                                                                                                        and llt_code = x4.code
                                                                                                    fetch first 1 rows only /* We just translate - not finding specific items */
                                                                                                )
                                                                                            when x4.term_level = 'SMQ'  then
                                                                                                (
                                                                                                    select
                                                                                                        smq_name
                                                                                                    from
                                                                                                        meddra_smq_list
                                                                                                    where
                                                                                                            language_code = l_meddra_language
                                                                                                        and meddra_version = l_meddra_version
                                                                                                        and smq_code =(
                                                                                                            select
                                                                                                                substr(source_system_ref
                                                                                                                ,
                                                                                                                       instr(source_system_ref
                                                                                                                       , '-', -1) + 1
                                                                                                                       ,
                                                                                                                       length(source_system_ref
                                                                                                                       ))
                                                                                                            from
                                                                                                                gom_process_master
                                                                                                            where
                                                                                                                    master_id = x4.code
                                                                                                                and current_revision = 1
                                                                                                        )
                                                                                                )
                                                                                        end,
                                                                                        replace(x4.term_name, '"', '')) as s,
                                                                                   x4.path as p,
                                                                                   x4.category as "Cat",
                                                                                   null as sc,
                                                                                   x4.scope as o,
                                                                                   x4.weight as "weight",
                                                                                   case
                                                                                       when x4.term_level in('LLT', 'PT') then
                                                                                                null
                                                                                       else
                                                                                           (
                                                                                                    select
                                                                                                        sub.child_num_3
                                                                                                    from
                                                                                                             gom_process_master ms
                                                                                                        join gom_process_child sub on
                                                                                                        sub.child_id = ms.master_id
                                                                                                                                      and
                                                                                                                                      sub.child_revision = ms.revision
                                                                                                                                      and
                                                                                                                                      ms.master_id = x4.code
                                                                                                                                      and
                                                                                                                                      page_id = 291
                                                                                                                                      and
                                                                                                                                      ms.current_revision = 1
                                                                                                )
                                                                                   end
                                                                                    as h,
                                                                                   case
                                                                                            when x4.term_level = 'PT' then
                                                                                                'PT'
                                                                                            when t1.lvl = 'LLT'       then
                                                                                                'LLT'
                                                                                            else
                                                                                                'Node'
                                                                                   end
                                                                                    as "Def",
                                                                                   case
                                                                                       when x4.term_level = 'LLT' then
                                                                                                '0'
                                                                                       else
                                                                                           '1'
                                                                                   end
                                                                                    as "CanSelect",
                                                                                   x4.selection_type as t
                                                                                )
                                                                            ))
                                                                        from
                                                                                 gom_process_master m4
                                                                            join term_level_x_collection x4 on x4.collection_id = m4.master_id
                                                                                                               and x4.collection_revision = m4.revision
                                                                        where
                                                                                m4.current_revision = 1
                                                                            and m4.master_id = x3.code
                                                                            and x4.scope != decode(x3.scope, 3, 1, -1) /* If "parent" is child narrow (3) then do not include terms included as Broad (1) */
                                                                    )
                                                                ))
                                                            from
                                                                     gom_process_master m3
                                                                join term_level_x_collection x3 on x3.collection_id = m3.master_id
                                                                                                   and x3.collection_revision = m3.revision
                                                            where
                                                                    m3.current_revision = 1
                                                                and m3.master_id = x2.code
                                                                and x3.scope != decode(x2.scope, 3, 1, -1) /* If "parent" is child narrow (3) then do not include terms included as Broad (1) */
                                                        )
                                                    ))
                                                from
                                                         gom_process_master m2
                                                    join term_level_x_collection x2 on x2.collection_id = m2.master_id
                                                                                       and x2.collection_revision = m2.revision
                                                where
                                                        m2.current_revision = 1
                                                    and m2.master_id = x.code
                                                    and x2.scope != decode(x.scope, 3, 1, -1) /* If "parent" is child narrow (3) then do not include terms included as Broad (1) */
                                            )
                                        ))
                                    from
                                             gom_process_master m
                                        join term_level_x_collection x on x.collection_id = m.master_id
                                                                          and x.collection_revision = m.revision
                                    where
                                            m.current_revision = 1
                                        and m.master_id = t1.code
                                        and m.revision = t1.revision
                                )
                            )) end
                        )
                    )
                ).getclobval()
            into l_clob_meddra
            from
                (
                    select
                        m.master_id                            as code,
                        m.revision                             as revision,
                        nvl(m.master_title, c.child_char255_2) as name,
                        nvl((
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 102840
                                and lv_numval1 = c.child_num_9
                        ), 'MQ')                               as lvl,
                        c.child_num_3                          as hierarchy,
                        null                                   as category,
                        c.child_num_11                         as scope,
                        null                                   as weight,
                        null                                   as path
                    from
                             gom_process_master m
                        join gom_process_child c on c.child_id = m.master_id
                                                    and c.child_revision = m.revision
                                                    and c.page_id = 291
                    where
                            nvl(m.master_deactivated, 0) = 0
                        and m.current_revision = 1
                        and master_id = nvl(p_selected_query, p_master_id)
                ) t1;

        exception
            when others then
                l_clob_meddra := null;
        end;
    end if;

    dbms_lob.append(l_clob,
                    to_clob('<textarea hidden id="P234_DATA_GRID_CMQ_DETAILS">'));
    dbms_lob.append(l_clob, l_clob_meddra);
    dbms_lob.append(l_clob,
                    to_clob('</textarea>'));
    p_return_clob := l_clob;
end gom_get_mq_query_data;
/

