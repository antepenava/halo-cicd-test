-- liquibase formatted sql
-- changeset HALO:1764246498718 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_meddra_browser_refresh_dictionary_html_short.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_meddra_browser_refresh_dictionary_html_short.sql:null:6548587c5b97c94cae1f2b8a65795ee9a9331bab:create

create or replace procedure halo.gom_meddra_browser_refresh_dictionary_html_short (
    p_version     in number,
    p_language    in varchar2,
    p_include_llt in number
)
/* 
------------------------------------------------  
Purpose:  Creates the static meddra browser format required by the MedDRA collection builder / browser (Page 810)
          This version populates DATA (CLOB) with the the condensed HTML.
Changes:
   2025-04-11 GK: Implemented look at the PT_PARENTS_COUNT column and added uni-axial and multi-axial distinction
   2024-12-23 DAL: Restored parameter p_Include_LLT and exclusion filter.
   2024-11-25 DAL: Imported into MEDDRA_LOAD_ROOT and formatted!
   08-11-2023 PSP, Created (preliminary / POC version only )
-- Pre.req: GRANT read, update, insert on HALODB.GOM_MEDDRA_DICT_XML_FULL to HALO, HALO 5
--          2024-06-10 PSP, Updated hardcoded entity ID which was erroneously added as "2" https://insife.atlassian.net/browse/HLP-9427   
--          2024-06-24 PSP, https://insife.atlassian.net/browse/HLP-9206 (merged)
------------------------------------------------  
*/ as

    v_language   varchar2(20 char) := upper(trim(p_language));
    v_result_raw clob;
    v_result     clob;

-- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log('LABELLING', 'HALO', null, 'GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML', p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

-- *************************************************** MAIN PROCEDURE ***************************************************
begin
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'BEGIN');

   -- Build XML
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT',
              'Building HTML into GOM_MEDDRA_DICT_XML_FULL for Version='
              || to_char(p_version)
              || ', Language="'
              || v_language
              || '"...');

    select
        xmlelement(
            "Grid",
            xmlelement(
                "Par",
                xmlelement(
                    p,
                    xmlattributes(
                        'P1' as "Name",
                        'L,C,Def,P,S' as "List"
                    )
                ),
                xmlelement(
                    p,
                    xmlattributes(
                        'P2' as "Name",
                        'C,Def,Color,CFilterValue,P,L,S,T' as "List"
                    )
                )
            ),
            xmlelement(
                "Body",
                xmlelement(
                    b,
                    xmlagg(xmlelement(
                        i,
                           '@P1@'
                           || soc.lvl
                           || '@'
                           || soc.soc_code
                           || '@Node'
                           || '@'
                           || soc.path
                           || '@'
                           || replace(soc.soc_name, '"', ''),
                           (
                            select
                                xmlagg(xmlelement(
                                    i,
                                       '@P1@'
                                       || hlgt.lvl
                                       || '@'
                                       || hlgt.hlgt_code
                                       || '@Node'
                                       || '@'
                                       || soc.soc_code
                                       || '@'
                                       || replace(hlgt.hlgt_name, '"', ''),
                                       (
                                        select
                                            xmlagg(xmlelement(
                                                i,
                                                   '@P1@HLT@'
                                                   || hlt.hlt_code
                                                   || '@Node'
                                                   || '@'
                                                   || soc.soc_code
                                                   || '@'
                                                   || replace(hlt.hlt_name, '"', ''),
                                                   (
                                                    select
                                                        xmlagg(xmlelement(
                                                            i,
                                                               '@P2@'
                                                               || pt.pt_code
                                                               || '@PT'
                                                               || '@'
                                                               ||
                                                               case
                                                                   when pt.primary_soc_flag = 1 then
                                                                        '#F8FFF3'
                                                                   else
                                                                       '#FCE9E0'
                                                               end
                                                               || '@'
                                                               ||
                                                               case
                                                                   when pt.primary_soc_flag = 1 then
                                                                            case
                                                                                when pt.pt_parents_count = 1 then
                                                                                    'Uni-axial primary'
                                                                                else
                                                                                    'Multi-axial primary'
                                                                            end
                                                                   else
                                                                       'Secondary'
                                                               end
                                                               || '@'
                                                               || soc.soc_code
                                                               || '@PT@'
                                                               || replace(pt.pt_name, '"', '')
                                                               || '@'
                                                               ||
                                                               case
                                                                   when pt.primary_soc_flag = 1 then
                                                                            case
                                                                                when pt.pt_parents_count = 1 then
                                                                                    'Uni-axial primary'
                                                                                else
                                                                                    'Multi-axial primary'
                                                                            end
                                                                   else
                                                                       'Secondary'
                                                               end,
                                                         /* Enable to include LLT level */
                                                         --/*,
                                                               (
                                                                select
                                                                    xmlagg(xmlelement(
                                                                        i,
                                                                           xmlattributes(
                                                                            'LLT' as l,
                                                                           soc.soc_code as p,
                                                                           llt.llt_code as c,
                                                                           replace(llt.llt_name, '"', '') as s
                                                                        )
                                                                    ))
                                                                from
                                                                    (
                                                               -- L5: LLT
                                                                        select distinct
                                                                            llt.llt_code,
                                                                            llt.llt_name
                                                                        from
                                                                            meddra_full llt
                                                                        where
                                                                                llt.meddra_version = p_version
                                                                            and llt.language_code = v_language
                                                                            and llt.pt_code = pt.pt_code
                                                                            and llt.llt_deprecated_flag = 0
                                                                            and p_include_llt = 1
                                                                        order by
                                                                            llt.llt_name asc
                                                                    ) llt
                                                            )
                                                         --*/
                                                        ))
                                                    from
                                                        (
                                                   -- L4: PT
                                                            select distinct
                                                                pt.hlt_code,
                                                                pt.hlt_name,
                                                                pt.pt_code,
                                                                pt.pt_name,
                                                                pt.primary_soc_flag,
                                                                pt.pt_parents_count
                                                            from
                                                                meddra_full pt
                                                            where
                                                                    pt.meddra_version = p_version
                                                                and pt.language_code = v_language
                                                                and pt.hlt_code = hlt.hlt_code
                                                                and pt.llt_deprecated_flag = 0
                                                                and pt.soc_name = soc.soc_name
                                                            order by
                                                                pt.pt_name asc
                                                        ) pt
                                                )
                                            ))
                                        from
                                            (
                                       -- L3: HLT
                                                select distinct
                                                    hlt.hlt_code,
                                                    hlt.hlt_name
                                                from
                                                    meddra_full hlt
                                                where
                                                        hlt.meddra_version = p_version
                                                    and hlt.language_code = v_language
                                                    and hlt.hlgt_code = hlgt.hlgt_code
                                                    and hlgt.lvl = 'HLGT'
                                                    and hlt.llt_deprecated_flag = 0
                                                order by
                                                    hlt.hlt_name asc
                                            ) hlt
                                    )
                                ))
                            from
                                (
                           -- L2: HLGT  
                                    select distinct
                                        hlgt.hlgt_code as hlgt_code,
                                        hlgt.hlgt_name as hlgt_name,
                                        'HLGT'         as lvl
                                    from
                                        meddra_full hlgt
                                    where
                                            hlgt.meddra_version = p_version
                                        and hlgt.language_code = v_language
                                        and hlgt.soc_code = soc.soc_code
                                        and hlgt.llt_deprecated_flag = 0
                                    order by
                                        hlgt.hlgt_name asc
                                ) hlgt
                        )
                    ))
                )
            )
        ).getclobval()
    into v_result_raw
    from
        (
      -- L1: SOC
            select
                'SOC'      as lvl,
                t.soc_code as soc_code,
                t.soc_code as path,
                t.soc_name as soc_name
      --FROM  MEDDRA_FULL T
            from
                meddra_soc_term t
            where
                    t.meddra_version = p_version
                and t.language_code = v_language
      --AND   T.LLT_DEPRECATED_FLAG = 0
            order by
                t.soc_name asc
        ) soc;

    log_info('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT',
             'Building HTML into GOM_MEDDRA_DICT_XML_FULL for Version='
             || to_char(p_version)
             || ', Language="'
             || v_language
             || '"...   ...done!');

   -- Escape characters
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'Escaping HMTL Characters...');
    v_result := v_result_raw;
    v_result := replace(v_result, '"', '&quot;');
    v_result := replace(v_result, '<', '&lt;');
    v_result := replace(v_result, '>', '&gt;');
    v_result := replace(v_result, '/', '&#x2F;');
    v_result := replace(v_result, '''', '&#x27;');
    log_info('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'Escaping HMTL Characters...   ...done!');

   -- Write RESULTS
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'Merging results into GOM_MEDDRA_DICT_XML_FULL...');
    merge into gom_meddra_dict_xml_full tgt
    using (
        select
            p_version         as meddra_version,
            v_language        as language,
            v_result_raw      as data_raw,
            v_result          as data_short,
            current_timestamp as last_modified_date
        from
            dual
    ) src on ( ( src.meddra_version = tgt.version )
               and ( src.language = tgt.language ) )
    when matched then update
    set tgt.data_raw = src.data_raw,
        tgt.data = src.data_short
         --TGT.LAST_MODIFIED_DATE = SRC.LAST_MODIFIED_DATE
    when not matched then
    insert (
        tgt.gom_meddra_dict_xml_full_id,
        tgt.version,
        tgt.language,
        tgt.data_raw,
        tgt.data,
        tgt.data_long )
    values
        ( halo.seq_gom_meddra_dict_xml_full_pk.nextval,
          src.meddra_version,
          src.language,
          src.data_raw,
          src.data_short,
          empty_clob );

    commit;
    log_info('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'Merging results into GOM_MEDDRA_DICT_XML_FULL...   ...done!');
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT', 'END');
exception
    when others then
        log_error('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT',
                  'Error building SHORT HTML: '
                  || sqlerrm
                  || chr(13)
                  || chr(10)
                  || dbms_utility.format_error_backtrace());
end gom_meddra_browser_refresh_dictionary_html_short;
/

