-- liquibase formatted sql
-- changeset HALO:1764246498385 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_meddra_browser_refresh_dictionary_html.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_meddra_browser_refresh_dictionary_html.sql:null:2f8cdd1587474f8ff93245dda073c5d4015628e9:create

create or replace procedure halo.gom_meddra_browser_refresh_dictionary_html (
    p_version     in number,
    p_language    in varchar2,
    p_include_llt in number
) as
/* 
------------------------------------------------  
Purpose:  Creates the static meddra browser format required by the MedDRA collection builder / browser (Page 810)
          This version populates DATA_LONG (CLOB) with the full fat HTML.
Changes:
   2025-04-11 GK: Implemented look at the PT_PARENTS_COUNT column and added uni-axial and multi-axial distinction
   2024-12-23 DAL: Restored parameter p_Include_LLT and exclusion filter.
   2024-11-25 DAL: Imported into MEDDRA_LOAD_ROOT and formatted!
   08-11-2023 PSP, Created (preliminary / POC version only )
   03-10-2024 PSP, Updated to store long format in dedicated column 

-- Pre.req: GRANT read, update, insert on HALODB.GOM_MEDDRA_DICT_XML_FULL to HALO, HALO 5
------------------------------------------------  
*/

    v_language varchar2(20 char) := upper(trim(p_language));
    v_result   clob;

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
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML', 'BEGIN');

   -- Build XML
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML',
              'Building HTML into GOM_MEDDRA_DICT_XML_FULL for Version='
              || to_char(p_version)
              || ', Language="'
              || v_language
              || '"...');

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
                            soc.lvl as l,
                           soc.soc_code as c,
                           'Node' as "Def",
                           soc.path as p,
                           replace(soc.soc_name, '"', '') as s
                        ),
                           (
                            select
                                xmlagg(xmlelement(
                                    i,
                                       xmlattributes(
                                        hlgt.lvl as l,
                                       hlgt.hlgt_code as c,
                                       'Node' as "Def",
                                       soc.soc_code as p,
                                       replace(hlgt.hlgt_name, '"', '') as s
                                    ),
                                       (
                                        select
                                            xmlagg(xmlelement(
                                                i,
                                                   xmlattributes(
                                                    'HLT' as l,
                                                   hlt.hlt_code as c,
                                                   'Node' as "Def",
                                                   soc.soc_code as p,
                                                   replace(hlt.hlt_name, '"', '') as s
                                                ),
                                                   (
                                                    select
                                                        xmlagg(xmlelement(
                                                            i,
                                                               xmlattributes(
                                                                pt.pt_code as c,
                                                               'PT' as "Def",
                                                               case
                                                                   when pt.primary_soc_flag = 1 then
                                                                            '#F8FFF3'
                                                                   else
                                                                       '#FCE9E0'
                                                               end
                                                                as "Color",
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
                                                                as "CFilterValue",
                                                               soc.soc_code as p,
                                                               'PT' as l,
                                                               replace(pt.pt_name, '"', '') as s
                                                            ),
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
                                                               -- Get Level 5: LLT
                                                                        select distinct
                                                                            llt.llt_code,
                                                                            llt.llt_name
                                                                        from
                                                                            meddra_full llt
                                                               --FROM   MEDDRA_LOW_LEVEL_TERM LLT
                                                                        where
                                                                                llt.meddra_version = p_version
                                                                            and llt.language_code = v_language
                                                                            and llt.pt_code = pt.pt_code
                                                                            and llt.llt_deprecated_flag = 0
                                                               --AND    NVL(LLT.LLT_CURRENCY, 'Y') = 'Y'
                                                                            and p_include_llt = 1
                                                                        order by
                                                                            llt.llt_name asc
                                                                    ) llt
                                                            )
                                                         --*/
                                                        ))
                                                    from
                                                        (
                                                   -- Get Level 4: PT
                                                            select distinct
                                                                pt.hlt_code,
                                                                pt.hlt_name,
                                                                pt.pt_code,
                                                                pt.pt_name,
                                                                pt.primary_soc_flag,
                                                                pt.pt_parents_count
                                                            from
                                                                meddra_full pt
                                                   --FROM  MEDDRA_PREF_TERM PT
                                                   --JOIN  MEDDRA_HLT_PREF_COMP X ON PT.PT_CODE = X.PT_CODE AND X.HLT_CODE = HLT.HLT_CODE
                                                            where
                                                                    pt.meddra_version = p_version
                                                                and pt.language_code = v_language
                                                                and pt.hlt_code = hlt.hlt_code
                                                                and pt.llt_deprecated_flag = 0
                                                                and pt.soc_name = soc.soc_name  -- DL: Why?
                                                            order by
                                                                pt.pt_name asc
                                                        ) pt
                                                )
                                            ))
                                        from
                                            (
                                       -- Get Level 3: HLT
                                                select distinct
                                                    hlt.hlt_code,
                                                    hlt.hlt_name
                                                from
                                                    meddra_full hlt
                                       --FROM   MEDDRA_HLT_PREF_TERM HLT
                                       --JOIN   MEDDRA_HLGT_HLT_COMP X ON HLT.HLT_CODE = X.HLT_CODE AND X.HLGT_CODE = HLGT.CODE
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
                           -- Get Level 2: HLGT  
                                    select distinct
                                        to_char(hlgt.hlgt_code) as hlgt_code,
                                        hlgt.hlgt_name          as hlgt_name,
                                        'HLGT'                  as lvl
                                    from
                                        meddra_full hlgt
                           --FROM  MEDDRA_HLGT_PREF_TERM HLGT
                           --JOIN  MEDDRA_SOC_HLGT_COMP X ON HLGT.HLGT_CODE = X.HLGT_CODE AND X.SOC_CODE = SOC.SOC_CODE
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
    into v_result
    from
        (
      -- Get Level 1: SOC
            select
                'SOC'      as lvl,
                f.soc_code as soc_code,
                f.soc_code as path,
                f.soc_name as soc_name
      --FROM  MEDDRA_FULL F
            from
                meddra_soc_term f
            where
                    f.meddra_version = p_version
                and f.language_code = v_language
      --AND   F.LLT_DEPRECATED_FLAG = 0
            order by
                f.soc_name asc
        ) soc;

    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML',
              'Building HTML into GOM_MEDDRA_DICT_XML_FULL for Version='
              || to_char(p_version)
              || ', Language="'
              || v_language
              || '"...   ...done!');

   -- Write RESULTS
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML', 'Merging results into GOM_MEDDRA_DICT_XML_FULL...');
    merge into gom_meddra_dict_xml_full tgt
    using (
        select
            p_version         as meddra_version,
            v_language        as language,
            v_result          as data_long,
            current_timestamp as last_modified_date
        from
            dual
    ) src on ( ( src.meddra_version = tgt.version )
               and ( src.language = tgt.language ) )
    when matched then update
    set tgt.data_long = src.data_long,
        tgt.last_modified_date = src.last_modified_date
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
          empty_clob,
          empty_clob,
          src.data_long );

    commit;
    log_info('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML', 'Merging results into GOM_MEDDRA_DICT_XML_FULL...   ...done!');
    log_debug('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML', 'END');
exception
    when others then
        log_error('GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML',
                  'Error building HTML: '
                  || sqlerrm
                  || chr(13)
                  || chr(10)
                  || dbms_utility.format_error_backtrace());
end gom_meddra_browser_refresh_dictionary_html;
/

