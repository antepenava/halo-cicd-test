-- liquibase formatted sql
-- changeset HALO:1764324884449 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\treegrid_referential_api.sql
-- sqlcl_snapshot src/database/halo/package_bodies/treegrid_referential_api.sql:null:036164d4f2a16dab8617061b8c3f159360890eaa:create

create or replace package body halo.treegrid_referential_api as
/******************************************************************************
   NAME:       TREEGRID_REFERENTIAL_API
   PURPOSE:    Export of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.5        2025/09/18  lomaxd     10. HLP-15227: Fix TREEGRID_SAFE_STR function for strings > 3996 characters containing @ (at).  Made input CLOB.
   2.4        2025/09/09  lomaxd     9. Collections are now associated with WHODD C3 Version, not SDG Version.
   2.3        2025/09/08  lomaxd     8. HLP-15136 / HLP-14880: Show members for collection version (Product / Collection names fix).
   2.2        2025/07/22  lomaxd     7. HLP-14035: Fixed column shift bug, by adding TREEGRID_SAFE_STR.
   2.1        2025/07/17  lomaxd     6. HLP-13984: Fixed broken TreeGrid - missing Drugs, performance etc.
   2.0        2025/05/21  lomaxd     5. HLP-12439: Reworked ATC Services to support searching by ATC Name / Drug Name.
   1.2        2025/05/06  lomaxd     4. HLP-12931: Added p_WHODD_Version parameter for multi-version support.
   1.1        2025/04/02  lomaxd     3. HLP-12847: Add Scope in TreeGrid.
   1.01       2025/03/27  lomaxd     2. Changed UNION ALL to UNION to avoid returning dups.
   1.0        2025/01/23  lomaxd     1. Created this package.
******************************************************************************/

    v_instance_seq_num number;

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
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

   -- *************************************************** HELPER FUNCTIONS ***************************************************

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
        halo.master.recompile_me;
        halo.whodd_load.recompile_me;
    end recompile_me;

    function treegrid_safe_str (
        p_input in clob
    ) return varchar2 is
        v_tmp    clob;
        v_result varchar2(4000 char);
    begin
        v_tmp := p_input;
        v_tmp := replace(v_tmp, '@', ' at ');
        v_tmp := regexp_replace(v_tmp, '\s+', ' ');
        v_tmp := trim(v_tmp);
        if length(v_tmp) > k_max_text_length then
            v_result := substr(v_tmp, 1, k_max_text_length);
        else
            v_result := v_tmp;
        end if;

        return v_result;
    end treegrid_safe_str;

    function get_instance_num return number is
    begin
        v_instance_seq_num := nvl(v_instance_seq_num, 0) + 1;
        return v_instance_seq_num;
    end get_instance_num;

    function get_atc_code_level (
        p_atc_code in varchar2
    ) return number is
        v_result number;
    begin

      -- Determine the level of the ATC Code
        if p_atc_code is not null then
            v_result :=
                case length(p_atc_code)
                    when 1 then
                        1
                    when 3 then
                        2
                    when 4 then
                        3
                    when 5 then
                        4
                end;
        end if;

        return v_result;
    exception
        when others then
            log_error('GET_ATC_CODE_LEVEL',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_atc_code_level;

    function get_child_count_by_atc (
        p_atc_code          in varchar2,
        p_atc_name_pattern  in varchar2,
        p_drug_name_pattern in varchar2,
        p_level             in number,
        p_whodd_version     in varchar2,
        p_lang_code         in varchar2
    ) return number is

        v_atc_code          varchar2(100 char) := nvl(
            upper(trim(p_atc_code)),
            'ZZZ'
        );
        v_atc_name_pattern  varchar2(100 char) := nvl(
            upper(trim(p_atc_name_pattern)),
            '%'
        );
        v_drug_name_pattern varchar2(100 char) := nvl(
            upper(trim(p_drug_name_pattern)),
            '%'
        );
        v_level             number;
        v_whodd_version     varchar2(100 char);
        v_whodd_version_id  number;
        v_lang_code         varchar2(100 char) := nvl(p_lang_code, k_default_language);
        v_result            number;
    begin
      --LOG_DEBUG ('GET_CHILD_COUNT_BY_ATC', 'BEGIN for p_ATC_Code=' || p_ATC_Code || ', p_ATC_Name_Pattern=' || p_ATC_Name_Pattern || ', p_Drug_Name_Pattern=' || p_Drug_Name_Pattern || ', p_Level=' || p_Level || ', p_WHODD_Version=' || p_WHODD_Version || ', p_Lang_Code=' || p_Lang_Code);

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;

      -- Determine the level of the ATC Code
        v_level := coalesce(p_level,
                            get_atc_code_level(v_atc_code),
                            1);
        begin

         -- Node is level 4 or lower - get counts of Products
            if v_level >= 4 then

            -- Get count of child products
                if
                    ( v_drug_name_pattern is not null )
                    and ( v_drug_name_pattern <> '%' )
                then
               -- With Drug Filter
                    select
                        count(1)
                    into v_result
                    from
                             whodd_c_thg_grp tg
                        join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                    and tg.whodd_c_version_id = mp.whodd_c_version_id
                    where
                            tg.atc_code = v_atc_code
                        and tg.whodd_c_version_id = v_whodd_version_id
                        and mp.seq_num2 = '001'
                        and mp.generic = 'Y'
                        and mp.drug_name like v_drug_name_pattern escape '\';

                else
               -- Without Drug Filter
                    select
                        count(1)
                    into v_result
                    from
                             whodd_c_thg_grp tg
                        join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                    and tg.whodd_c_version_id = mp.whodd_c_version_id
                    where
                            tg.atc_code = v_atc_code
                        and tg.whodd_c_version_id = v_whodd_version_id
                        and mp.seq_num2 = '001'
                        and mp.generic = 'Y';

                end if;

         -- Node is level 3 or higher - get counts of ATCs only
            else

            -- Get count of child ATC Codes
                if
                    ( v_atc_name_pattern is not null )
                    and ( v_atc_name_pattern <> '%' )
                then
               -- With ATC Name filter
                    select
                        count(1)
                    into v_result
                    from
                        whodd_c_atc a
                    where
                            nvl(a.parent_atc_code, '0') = v_atc_code
                        and a.whodd_c_version_id = v_whodd_version_id
                        and a.atc_text like v_atc_name_pattern escape '\';

                else
               -- Without ATC Name filter
                    select
                        count(1)
                    into v_result
                    from
                        whodd_c_atc a
                    where
                            nvl(a.parent_atc_code, '0') = v_atc_code
                        and a.whodd_c_version_id = v_whodd_version_id;

                end if;
            end if;
        exception
            when others then
                log_error('GET_CHILD_COUNT_BY_ATC',
                          'Unhandled error: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        return v_result;
        log_debug('GET_CHILD_COUNT_BY_ATC', 'END');
    exception
        when others then
            log_error('GET_CHILD_COUNT_BY_ATC',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_child_count_by_atc;

   -- ****************************************************** MAIN CODE: Drugs by ATC  ******************************************************

   -- 1. Fetch ATC tree normal - child nodes on demand by code
    function get_drug_recs_by_atc (
        p_atc_code      in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is

        v_lang_code        varchar2(100 char) := nvl(p_lang_code, k_default_language);
        v_whodd_version    varchar2(100 char) := p_whodd_version;
        v_whodd_version_id number;
        v_atc_level        number;
        v_result           xmltype;
    begin
        log_debug('GET_DRUG_RECS_BY_ATC', 'BEGIN for p_ATC_Code='
                                          || p_atc_code
                                          || ', p_WHODD_Version='
                                          || p_whodd_version
                                          || ', p_Lang_Code='
                                          || p_lang_code);

      -- Determine the level of the ATC Code
        v_atc_level := nvl(
            get_atc_code_level(p_atc_code),
            1
        );

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;

      -- Check for base case:  ATCs are levels 1-3.  Level 4 ATC shall return Drugs as children.
        if v_atc_level < 4 then

         -- Generate XML for an ATC Node with child ATC Nodes
            log_debug('GET_DRUG_RECS_BY_ATC',
                      'Scenario #1.  For ATC Level ' || to_char(v_atc_level));
            select
            --ATC Levels 1-3 --> ATC Level + 1
                xmlagg(
               -- P1 = 'Def,id,Count,C,ATC,L,P,H,S'
                xmlelement(
                    i,
                     --'@P1@Node@' || A.ATC_CODE || '@1@' || A.ATC_CODE || '@' || A.ATC_LEVEL || '@' || A.PARENT_ATC_CODE || '@' || A.ATC_TEXT
                       '@P1'
                       ||   -- Parameter set
                        '@Node'
                       ||   -- CDef
                        '@'
                       || a.atc_code
                       ||   -- id (becomes parentID in GET request to expand node)
                        '@'
                       || nvl(
                        get_child_count_by_atc(
                            p_atc_code          => a.atc_code,
                            p_atc_name_pattern  => null,
                            p_drug_name_pattern => null,
                            p_level             => v_atc_level + 1,
                            p_whodd_version     => v_whodd_version,
                            p_lang_code         => a.language_code
                        ),
                        1
                    )
                       ||   -- Count
                        '@'
                       || a.atc_code
                       ||   -- C = Code
                        '@'
                       || a.atc_code
                       ||   -- ATC = ATC Code for common grid
                        '@'
                       || a.atc_level
                       ||   -- L = Level 
                        '@'
                       || a.parent_atc_code
                       ||   -- P = Parent
                        '@'
                       || a.parent_atc_code
                       ||   -- H = Hierarchy
                        '@'
                       || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                        p_input      => a.atc_text,
                        p_max_length => k_trim_title_length
                    )))   -- S = Text to show
                     -- See https://insife.atlassian.net/browse/HLP-12439: Irene wants to see Drugs ONLY under ATC Level 4 (pseudo-ATC Level 5).
                     --   -- BEGIN Drugs Lx
                     --   (
                     --      SELECT
                     --         -- ATC Level 4 --> Child products ("Level 5")
                     --         XMLAgg
                     --         (
                     --            -- P2 = 'Def,id,Count,C,DC,L,P,H,S,O,style'
                     --            XMLElement
                     --            (
                     --               "I",
                     --               '@P2' ||   -- Parameter set
                     --               '@Node' ||   -- CDef
                     --               '@WHO~C' || SRC.DRUG_CODE_L3 || '~I' || TO_CHAR(GET_INSTANCE_NUM) ||   -- id (becomes parentID in GET request to expand node)
                     --               '@0' ||   -- Count
                     --               '@' || SRC.DRUG_CODE_L3 ||   -- C = Code
                     --               '@' || SRC.DRUG_CODE_L3 ||   -- DC = Drug Code
                     --               '@5' ||   -- L = Level
                     --               '@' || SRC.ATC_CODE ||   -- P = Parent
                     --               '@' || SRC.ATC_CODE || '/' || SRC.DRUG_CODE_L3 ||   -- H = Hierarchy (Path)
                     --               '@' || HALO_DB_UTIL.SGML_ENCODE(p_Input => SRC.DRUG_NAME) ||   -- S = Text to show
                     --               '@' || SRC.OFF_ATC_CODE ||   -- O = Official flag
                     --               '@background-color:#F8FFF3'   -- style
                     --            )
                     --            ORDER BY SRC.DRUG_NAME
                     --         ) AS EGGS_EMMELLE
                     --      FROM
                     --      (
                     --         -- Just get the principal names of the Generics only (as per Insight browser)
                     --         SELECT /*+ ORDERED */ TG.ATC_CODE, MIN(MP.MED_PROD_ID) AS MED_PROD_ID, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME) AS DRUG_NAME, TG.OFF_ATC_CODE, COUNT(1)
                     --         FROM   WHODD_C_THG_GRP TG
                     --         JOIN   WHODD_C_MED_PROD MP ON TG.MED_PROD_ID = MP.MED_PROD_ID AND TG.WHODD_C_VERSION_ID = MP.WHODD_C_VERSION_ID
                     --         WHERE  TG.ATC_CODE = NVL(A.ATC_CODE, '0')
                     --         AND    MP.SEQ_NUM2 = '001'
                     --         AND    MP.GENERIC = 'Y'
                     --         AND    TG.WHODD_C_VERSION_ID = v_WHODD_Version_ID
                     --         GROUP BY TG.ATC_CODE, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME), TG.OFF_ATC_CODE
                     --      ) SRC
                     --   )
                     --   -- END Drugs Lx
                )
                    order by
                        a.atc_code
                ) as eggs_emmelle
            into v_result
            from
                whodd_c_atc a
            where
                    nvl(a.parent_atc_code, '0') = nvl(p_atc_code, '0')
                and a.whodd_c_version_id = v_whodd_version_id;

        else

         -- Generate XML for an ATC Node Level 4 with child Drug nodes
            log_debug('GET_DRUG_RECS_BY_ATC',
                      'Scenario #2 for ATC Level ' || to_char(v_atc_level));
            select
            -- ATC Level 4 --> Child products ("Level 5")
                xmlagg(
               -- P2 = 'Def,id,Count,C,DC,L,P,H,S,O,style'
                xmlelement(
                    i,
                       '@P2'
                       ||   -- Parameter set
                        '@Node'
                       ||   -- CDef
                        '@WHO~C'
                       || src.drug_code_l3
                       || '~I'
                       || to_char(get_instance_num)
                       ||   -- id (becomes parentID in GET request to expand node)
                        '@0'
                       ||   -- Count
                        '@'
                       || src.drug_code_l3
                       ||   -- C = Code
                        '@'
                       || src.drug_code_l3
                       ||   -- DC = Drug Code
                        '@5'
                       ||   -- L = Level
                        '@'
                       || src.atc_code
                       ||   -- P = Parent
                        '@'
                       || src.atc_code
                       || '/'
                       || src.drug_code_l3
                       ||   -- H = Hierarchy (Path)
                        '@'
                       || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                        p_input      => src.drug_name,
                        p_max_length => k_trim_title_length
                    ))
                       ||   -- S = Text to show
                        '@'
                       || src.off_atc_code
                       ||   -- O = Official flag
                        '@background-color:#F8FFF3'   -- style
                )
                    order by
                        src.drug_name
                ) as eggs_emmelle
            into v_result
            from
                (
            -- Just get the principal names of the Generics only (as per Insight browser)
                    select /*+ ORDERED */
                        tg.atc_code,
                        min(mp.med_prod_id) as med_prod_id,
                        mp.drug_code_l3,
                        upper(mp.drug_name) as drug_name,
                        tg.off_atc_code,
                        count(1)
                    from
                             whodd_c_thg_grp tg
                        join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                    and tg.whodd_c_version_id = mp.whodd_c_version_id
                    where
                            tg.atc_code = nvl(p_atc_code, '0')
                        and mp.seq_num2 = '001'
                        and mp.generic = 'Y'
                        and tg.whodd_c_version_id = v_whodd_version_id
                    group by
                        tg.atc_code,
                        mp.drug_code_l3,
                        upper(mp.drug_name),
                        tg.off_atc_code
                ) src;

        end if;

        log_debug('GET_DRUG_RECS_BY_ATC', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_DRUG_RECS_BY_ATC',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_drug_recs_by_atc;

    function get_param_defs return xmltype is
        v_result xmltype;
    begin
        select
            xmlelement(
                "Par",
            -- P1 = 'Def,id,Count,C,ATC,L,P,H,S'
            -- P2 = 'Def,id,Count,C,DC,L,P,H,S,O,style'
            -- P3 = 'Def,id,Count,C,DC,S,style'
            -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                xmlelement(
                    p,
                    xmlattributes(
                        'P1' as "Name",
                        k_treegrid_paramset_p1 as "List"
                    )
                ),
                xmlelement(
                    p,
                    xmlattributes(
                        'P2' as "Name",
                        k_treegrid_paramset_p2 as "List"
                    )
                ),
                xmlelement(
                    p,
                    xmlattributes(
                        'P3' as "Name",
                        k_treegrid_paramset_p3 as "List"
                    )
                ),
                xmlelement(
                    p,
                    xmlattributes(
                        'P4' as "Name",
                        k_treegrid_paramset_p4 as "List"
                    )
                )
            )
        into v_result
        from
            dual;

        return v_result;
    exception
        when others then
            log_error('GET_PARAM_DEFS',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_param_defs;

   -- ****************************************************** MAIN CODE: Drugs by ATC  ******************************************************

   -- New in Halo 6.2
   -- Search ATCs the ATC hierarchy by name (ORIGINAL)
    function get_atc_drug_recs_by_atc_name (
        p_atc_name      in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is

        v_atc_name         varchar2(2000 char) := upper(trim(p_atc_name));
        v_atc_name_pattern varchar2(2000 char);
        v_search_mode      varchar2(2000 char) := nvl(
            upper(trim(p_search_mode)),
            '%'
        );
        v_whodd_version    varchar2(2000 char);
        v_whodd_version_id number;
        v_lang_code        varchar2(100 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result           xmltype;
      -- Search Modes are:
      -- =   Equals
      -- >   Begins
      -- <   End
      -- %   LIKE
      -- $   Domain Contains - Irene doesn't want it
    begin
        log_debug('GET_ATC_DRUG_RECS_BY_ATC_NAME',
                  'BEGIN for p_ATC_Name='
                  || p_atc_name
                  || ', p_Search_Mode='
                  || p_search_mode
                  || ', p_WHODD_Version='
                  || to_char(p_whodd_version)
                  || ', p_Lang_Code='
                  || p_lang_code);

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;

      -- Filter by name.  Do not run query without filter!
        if v_atc_name is not null then

         -- Make sure search mode is valid
            if v_search_mode not in ( '=', '>', '<', '%' ) then
                log_warn('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'Invalid p_Search_Mode='
                                                          || p_search_mode
                                                          || ', resetting to % (LIKE)');
                v_search_mode := '%';
            end if;        

         -- Replace wildcard % for LIKE operations
            if v_search_mode in ( '>', '<', '%' ) then
                v_atc_name := replace(v_atc_name, '%', '\%');
            end if;

         -- Generate XML for ATCs list by name
            case v_search_mode
                when '=' then
               -- Equals
                    v_atc_name_pattern := v_atc_name;
                when '>' then
               -- Begins
                    v_atc_name_pattern := v_atc_name || '%';
                when '<' then
               -- Ends
                    v_atc_name_pattern := '%' || v_atc_name;
                when '%' then
               -- Contains
                    v_atc_name_pattern := '%'
                                          || v_atc_name
                                          || '%';
                when '$' then
               -- Domain Index not supported
                    null;
                else
                    log_error('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'Invalid v_Search_Mode='
                                                               || v_search_mode
                                                               || ', not searching!');
            end case;

            if v_atc_name_pattern is not null then

            -- Filter by Drug Name
                log_debug('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'Searching for ATCs by name: '
                                                           || v_atc_name
                                                           || ' (using index), with pattern: '
                                                           || v_atc_name_pattern);

            -- Generate XML for an ATC Node with child ATC Nodes
                with q as (
               -- 1. The original ATC Name search; which includes the ancestor ATCs.
                    select /*+ INDEX(A,IDX_WHODD_C_ATC_CODE_ATC_CODE_VER_E) */ distinct
                        a.atc_code,
                        a.atc_level,
                        a.atc_text,
                        a.parent_atc_code
                    from
                        whodd_c_atc a
                    where
                        a.whodd_c_version_id = v_whodd_version_id
                    connect by nocycle prior a.parent_atc_code = a.atc_code
                                       and prior a.whodd_c_version_id = a.whodd_c_version_id
               --START WITH A.ATC_TEXT LIKE '%ANTIINFLAMMATORY%'
               --START WITH A.ATC_TEXT LIKE '%OBESITY%'
               --START WITH UPPER(A.ATC_TEXT) LIKE v_ATC_Name_Pattern ESCAPE '\'
                                        start with a.atc_code in (
                        select /*+ INDEX(A,IDX_WHODD_C_ATC_CODE_ATC_TEXT_VER_E) */
                            a2.atc_code
                        from
                            whodd_c_atc a2
                        where
                            ( 1 = 1 )
                            and upper(a2.atc_text) like v_atc_name_pattern escape '\'
                  --AND    CONTAINS(A2.ATC_TEXT, v_ATC_Name_Pattern) > 0  
                            and a2.whodd_c_version_id = v_whodd_version_id
                    )
               --ORDER BY A.ATC_CODE
                )
            --ATC Level 1
                select
                    xmlagg(
                  -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                    xmlelement(
                        i,
                        --'@P1@Node@' || A1.ATC_CODE || '@1@' || A1.ATC_CODE || '@' || A1.ATC_LEVEL || '@' || A1.PARENT_ATC_CODE || '@' || A1.ATC_TEXT
                           '@P1'
                           ||   -- Parameter set
                            '@Node'
                           ||   -- CDef
                            '@'
                           || a1.atc_code
                           ||   -- id (becomes parentID in GET request to expand node)
                            '@'
                           || nvl(
                            get_child_count_by_atc(
                                p_atc_code          => a1.atc_code,
                                p_atc_name_pattern  => v_atc_name_pattern,
                                p_drug_name_pattern => null,
                                p_level             => a1.atc_level,
                                p_whodd_version     => v_whodd_version,
                                p_lang_code         => a1.language_code
                            ),
                            1
                        )
                           ||   -- Count
                            '@'
                           || a1.atc_code
                           ||   -- C = Code
                            '@'
                           || a1.atc_code
                           ||   -- ATC = ATC Code for common grid
                            '@'
                           || a1.atc_level
                           ||   -- L = Level 
                            '@'
                           || a1.parent_atc_code
                           ||   -- P = Parent
                            '@'
                           || a1.parent_atc_code
                           ||   -- H = Hierarchy
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => a1.atc_text,
                            p_max_length => k_trim_title_length
                        ))),   -- Q = Text to show
                        -- ATC Level 2
                           (
                            select
                                xmlagg(
                                 -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                xmlelement(
                                    i,
                                       --'@P1@Node@' || A2.ATC_CODE || '@1@' || A2.ATC_CODE || '@' || A2.ATC_LEVEL || '@' || A2.PARENT_ATC_CODE || '@' || A2.ATC_TEXT
                                       '@P1'
                                       ||   -- Parameter set
                                        '@Node'
                                       ||   -- CDef
                                        '@'
                                       || a2.atc_code
                                       ||   -- id (becomes parentID in GET request to expand node)
                                        '@'
                                       || nvl(
                                        get_child_count_by_atc(
                                            p_atc_code          => a2.atc_code,
                                            p_atc_name_pattern  => v_atc_name_pattern,
                                            p_drug_name_pattern => null,
                                            p_level             => a2.atc_level,
                                            p_whodd_version     => v_whodd_version,
                                            p_lang_code         => a2.language_code
                                        ),
                                        1
                                    )
                                       ||   -- Count
                                        '@'
                                       || a2.atc_code
                                       ||   -- C = Code
                                        '@'
                                       || a2.atc_code
                                       ||   -- ATC = ATC Code for common grid
                                        '@'
                                       || a2.atc_level
                                       ||   -- L = Level 
                                        '@'
                                       || a2.parent_atc_code
                                       ||   -- P = Parent
                                        '@'
                                       || a2.parent_atc_code
                                       ||   -- H = Hierarchy
                                        '@'
                                       || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                        p_input      => a2.atc_text,
                                        p_max_length => k_trim_title_length
                                    ))),   -- Q = Text to show
                                       -- ATC Level 3
                                       (
                                        select
                                            xmlagg(
                                                -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                            xmlelement(
                                                i,
                                                      --'@P1@Node@' || A3.ATC_CODE || '@1@' || A3.ATC_CODE || '@' || A3.ATC_LEVEL || '@' || A3.PARENT_ATC_CODE || '@' || A3.ATC_TEXT
                                                   '@P1'
                                                   ||   -- Parameter set
                                                    '@Node'
                                                   ||   -- CDef
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- id (becomes parentID in GET request to expand node)
                                                    '@'
                                                   || nvl(
                                                    get_child_count_by_atc(
                                                        p_atc_code          => a3.atc_code,
                                                        p_atc_name_pattern  => v_atc_name_pattern,
                                                        p_drug_name_pattern => null,
                                                        p_level             => a3.atc_level,
                                                        p_whodd_version     => v_whodd_version,
                                                        p_lang_code         => a3.language_code
                                                    ),
                                                    1
                                                )
                                                   ||   -- Count
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- C = Code
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- ATC = ATC Code for common grid
                                                    '@'
                                                   || a3.atc_level
                                                   ||   -- L = Level 
                                                    '@'
                                                   || a3.parent_atc_code
                                                   ||   -- P = Parent
                                                    '@'
                                                   || a3.parent_atc_code
                                                   ||   -- H = Hierarchy
                                                    '@'
                                                   || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis
                                                   (
                                                    p_input      => a3.atc_text,
                                                    p_max_length => k_trim_title_length
                                                ))),   -- Q = Text to show
                                                      -- ATC Level 4
                                                   (
                                                    select
                                                        xmlagg(
                                                               -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                                        xmlelement(
                                                            i,
                                                                     --'@P1@Node@' || A4.ATC_CODE || '@1@' || A4.ATC_CODE || '@' || A4.ATC_LEVEL || '@' || A4.PARENT_ATC_CODE || '@' || A4.ATC_TEXT
                                                               '@P1'
                                                               ||   -- Parameter set
                                                                '@Node'
                                                               ||   -- CDef
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- id (becomes parentID in GET request to expand node)
                                                                '@'
                                                               || nvl(
                                                                get_child_count_by_atc(
                                                                    p_atc_code          => a4.atc_code,
                                                                    p_atc_name_pattern  => v_atc_name_pattern,
                                                                    p_drug_name_pattern => null,
                                                                    p_level             => a4.atc_level,
                                                                    p_whodd_version     => v_whodd_version,
                                                                    p_lang_code         => a4.language_code
                                                                ),
                                                                1
                                                            )
                                                               ||   -- Count
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- C = Code
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- ATC = ATC Code for common grid
                                                                '@'
                                                               || a4.atc_level
                                                               ||   -- L = Level 
                                                                '@'
                                                               || a4.parent_atc_code
                                                               ||   -- P = Parent
                                                                '@'
                                                               || a4.parent_atc_code
                                                               ||   -- H = Hierarchy
                                                                '@'
                                                               || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis
                                                               (
                                                                p_input      => a4.atc_text,
                                                                p_max_length => k_trim_title_length
                                                            ))),   -- Q = Text to show
                                                                     -- ATC Level 5 would be Drugs - Include all Drugs for matching ATCs as L5
                                                                     -- BEGIN Drugs L5
                                                               (
                                                                select
                                                                           -- ATC Level 4 --> Child products ("Level 5")
                                                                    xmlagg(
                                                                              -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                                                    xmlelement(
                                                                        i,
                                                                           '@P4'
                                                                           ||   -- Parameter set
                                                                            '@Node'
                                                                           ||   -- CDef
                                                                            '@WHO~C'
                                                                           || prd.drug_code_l3
                                                                           || '~I'
                                                                           || to_char(get_instance_num)
                                                                           ||   -- id (becomes parentID in GET request to expand node)
                                                                            '@0'
                                                                           ||   -- Count
                                                                            '@'
                                                                           || prd.drug_code_l3
                                                                           ||   -- C = Code for display
                                                                            '@'
                                                                           ||   -- MID = Master ID
                                                                            '@'
                                                                           || prd.drug_code_l3
                                                                           ||   -- DC = Drug Code
                                                                            '@'
                                                                           ||   -- ATC = ATC Code
                                                                            '@5'
                                                                           ||   -- L = Level
                                                                            '@'
                                                                           || prd.atc_code
                                                                           ||   -- P = Parent
                                                                            '@'
                                                                           || prd.atc_code
                                                                           || '/'
                                                                           || prd.drug_code_l3
                                                                           ||   -- H = Hierarchy (Path)
                                                                            '@'
                                                                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis
                                                                           (
                                                                            p_input      => prd.drug_name,
                                                                            p_max_length => k_trim_title_length
                                                                        )))
                                                                           ||   -- S = Text to show
                                                                            '@'
                                                                           ||   -- STip = Tooltip Text to show
                                                                            '@'
                                                                           ||   -- T = Collection [custom] Type
                                                                                 -- HLP-12847: Add Scope in TreeGrid
                                                                            '@'
                                                                           ||   -- SC = Scope
                                                                            '@'
                                                                           || to_char(0)
                                                                           ||   -- SCCanEdit = Scope Can Edit Flag
                                                                            '@'
                                                                           || prd.atc_code   -- SO = Sort Order
                                                                    )
                                                                        order by
                                                                            prd.drug_name
                                                                    ) as eggs_emmelle
                                                                from
                                                                    (
                                                                           -- Just get the principal names of the Generics only (as per Insight browser)
                                                                        select /*+ ORDERED */
                                                                            tg.atc_code,
                                                                            min(mp.med_prod_id) as med_prod_id,
                                                                            mp.drug_code_l3,
                                                                            upper(mp.drug_name) as drug_name,
                                                                            tg.off_atc_code
                                                                        from
                                                                                 whodd_c_thg_grp tg
                                                                            join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                                                                        and tg.whodd_c_version_id = mp.whodd_c_version_id
                                                                        where
                                                                                tg.atc_code = nvl(a4.atc_code, '0')
                                                                            and mp.seq_num2 = '001'
                                                                            and mp.generic = 'Y'
                                                                            and tg.whodd_c_version_id = v_whodd_version_id
                                                                        group by
                                                                            tg.atc_code,
                                                                            mp.drug_code_l3,
                                                                            upper(mp.drug_name),
                                                                            tg.off_atc_code
                                                                    ) prd
                                                            )
                                                                     -- END Drugs L5
                                                        )
                                                            order by
                                                                a4.atc_code
                                                        ) as eggs_emmelle4
                                                    from
                                                        whodd_c_atc a4
                                                    where
                                                            a4.parent_atc_code = a3.atc_code
                                                        and a4.atc_level = 4
                                                        and a4.whodd_c_version_id = v_whodd_version_id
                                                        and exists(
                                                            select
                                                                1
                                                            from
                                                                q
                                                            where
                                                                q.atc_code = a4.atc_code
                                                        )
                                                )
                                            )
                                                order by
                                                    a3.atc_code
                                            ) as eggs_emmelle3
                                        from
                                            whodd_c_atc a3
                                        where
                                                a3.parent_atc_code = a2.atc_code
                                            and a3.atc_level = 3
                                            and a3.whodd_c_version_id = v_whodd_version_id
                                            and exists(
                                                select
                                                    1
                                                from
                                                    q
                                                where
                                                    q.atc_code = a3.atc_code
                                            )
                                    )
                                )
                                    order by
                                        a2.atc_code
                                ) as eggs_emmelle2
                            from
                                whodd_c_atc a2
                            where
                                    a2.parent_atc_code = a1.atc_code
                                and a2.atc_level = 2
                                and a2.whodd_c_version_id = v_whodd_version_id
                                and exists(
                                    select
                                        1
                                    from
                                        q
                                    where
                                        q.atc_code = a2.atc_code
                                )
                        )
                    )
                        order by
                            a1.atc_code
                    ) as eggs_emmelle
                into v_result
                from
                    whodd_c_atc a1
                where
                        a1.atc_level = 1
                    and a1.whodd_c_version_id = v_whodd_version_id
                    and exists (
                        select
                            1
                        from
                            q
                        where
                            q.atc_code = a1.atc_code
                    );

            else
                log_debug('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'v_ATC_Name_Pattern IS NULL!');
            end if;

        else
            log_debug('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'v_ATC_Name IS NULL!');
        end if;

        log_debug('GET_ATC_DRUG_RECS_BY_ATC_NAME', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_ATC_DRUG_RECS_BY_ATC_NAME',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_atc_drug_recs_by_atc_name;

   -- NEW ONE TO SEARCH DRUGS BELOW

   -- New in Halo 6.2
   -- Search DRUGS in the the ATC hierarchy by name (Irene mode)
    function get_atc_drug_recs_by_drug_name (
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is

        v_drug_name         varchar2(2000 char) := upper(trim(p_drug_name));
        v_drug_name_pattern varchar2(2000 char);
        v_search_mode       varchar2(2000 char) := nvl(
            upper(trim(p_search_mode)),
            '%'
        );
        v_whodd_version     varchar2(100 char) := p_whodd_version;
        v_lang_code         varchar2(100 char) := nvl(p_lang_code, k_default_language);
        v_whodd_version_id  number;
        v_result            xmltype;
      -- Search Modes are:
      -- =   Equals
      -- >   Begins
      -- <   End
      -- %   LIKE
      -- $   Domain Contains - Irene doesn't want it
    begin
        log_debug('GET_ATC_DRUG_RECS_BY_DRUG_NAME', 'BEGIN for p_Drug_Name='
                                                    || p_drug_name
                                                    || ', p_Search_Mode='
                                                    || p_search_mode
                                                    || ', p_WHODD_Version='
                                                    || p_whodd_version
                                                    || ', p_Lang_Code='
                                                    || p_lang_code);

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;

      -- Filter by name.  Do not run query without filter!
        if v_drug_name is not null then

         -- Make sure search mode is valid
            if v_search_mode not in ( '=', '>', '<', '%' ) then
                log_warn('GET_ATC_DRUG_RECS_BY_DRUG_NAME', 'Invalid p_Search_Mode='
                                                           || p_search_mode
                                                           || ', resetting to % (LIKE)');
                v_search_mode := '%';
            end if;        

         -- Replace wildcard % for LIKE operations
            if v_search_mode in ( '>', '<', '%' ) then
                v_drug_name := replace(v_drug_name, '%', '\%');
            end if;

         -- Filter by Drug Name
            log_debug('GET_ATC_DRUG_RECS_BY_DRUG_NAME', 'Searching for ATCs by name: '
                                                        || v_drug_name
                                                        || ' (using index)');

         -- Generate XML for ATCs list by name
            case v_search_mode
                when '=' then
               -- Equals
                    v_drug_name_pattern := v_drug_name;
                when '>' then
               -- Begins
                    v_drug_name_pattern := v_drug_name || '%';
                when '<' then
               -- Ends
                    v_drug_name_pattern := '%' || v_drug_name;
                when '%' then
               -- Contains
                    v_drug_name_pattern := '%'
                                           || v_drug_name
                                           || '%';
                when '$' then
               -- Domain Index not supported
                    null;
                else
                    log_error('GET_ATC_DRUG_RECS_BY_DRUG_NAME', 'Invalid v_Search_Mode='
                                                                || v_search_mode
                                                                || ', not searching!');
            end case;

            if v_drug_name_pattern is not null then

            -- Generate XML for an ATC Node with child ATC Nodes
                with prd_atcs as (
               -- 2. Find Products matching the term, and get their parent ATCs.
                    select /*+ ORDERED INDEX(MP,IDX_WHODD_C_MED_PROD_DRUG_NAME_LANG_E) */ distinct
                        tg.atc_code   -- Normal Index version
               --SELECT /*+ ORDERED INDEX(MP,CIDX_WHODD_C_MED_PROD_DRUG_NAME) */ DISTINCT TG.ATC_CODE   -- Domain Index version
                    from
                             whodd_c_med_prod mp
                        join whodd_c_thg_grp tg on mp.med_prod_id = tg.med_prod_id
                                                   and mp.whodd_c_version_id = tg.whodd_c_version_id
                        join whodd_c_atc     a on tg.atc_code = a.atc_code
                                              and tg.whodd_c_version_id = a.whodd_c_version_id
                    where
                        ( 1 = 1 )
               --AND    UPPER(MP.DRUG_NAME) LIKE '%OBESITY%'
                        and upper(mp.drug_name) like v_drug_name_pattern escape '\'   -- Normal Index version
               --AND    CONTAINS(MP.DRUG_NAME, v_Drug_Name_Pattern) > 0   -- Domain Index version   -- HLP-12439: Performance issues
               --AND    CONTAINS(MP.DRUG_NAME, 'INFLAMMATION') > 0
                        and mp.whodd_c_version_id = v_whodd_version_id
                        and mp.seq_num2 = '001'
                        and mp.generic = 'Y'
                        and a.atc_level = 4   -- See HLP-12439: Irene wants to see Drugs ONLY under ATC Level 4 (pseudo-ATC Level 5).
                ), q as (
               -- 3. Get the ancestor ATCs for (2) above.
                    select /*+ INDEX(A,IDX_WHODD_C_ATC_CODE_ATC_CODE_VER_E) */ distinct
                        a.atc_code,
                        a.atc_level,
                        a.atc_text,
                        a.parent_atc_code
                    from
                        whodd_c_atc a
                    where
                        a.whodd_c_version_id = v_whodd_version_id
                    connect by nocycle prior a.parent_atc_code = a.atc_code
                                       and prior a.whodd_c_version_id = a.whodd_c_version_id start with a.atc_code in (
                        select
                            p.atc_code
                        from
                            prd_atcs p
                    )
                )
            --ATC Level 1
                select
                    xmlagg(
                  -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                    xmlelement(
                        i,
                        --'@P1@Node@' || A1.ATC_CODE || '@1@' || A1.ATC_CODE || '@' || A1.ATC_LEVEL || '@' || A1.PARENT_ATC_CODE || '@' || A1.ATC_TEXT
                           '@P1'
                           ||   -- Parameter set
                            '@Node'
                           ||   -- CDef
                            '@'
                           || a1.atc_code
                           ||   -- id (becomes parentID in GET request to expand node)
                            '@'
                           || nvl(
                            get_child_count_by_atc(
                                p_atc_code          => a1.atc_code,
                                p_atc_name_pattern  => null,
                                p_drug_name_pattern => v_drug_name_pattern,
                                p_level             => a1.atc_level,
                                p_whodd_version     => v_whodd_version,
                                p_lang_code         => a1.language_code
                            ),
                            1
                        )
                           ||   -- Count
                            '@'
                           || a1.atc_code
                           ||   -- C = Code
                            '@'
                           || a1.atc_code
                           ||   -- ATC = ATC Code for common grid
                            '@'
                           || a1.atc_level
                           ||   -- L = Level 
                            '@'
                           || a1.parent_atc_code
                           ||   -- P = Parent
                            '@'
                           || a1.parent_atc_code
                           ||   -- H = Hierarchy
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => a1.atc_text,
                            p_max_length => k_trim_title_length
                        ))),   -- Q = Text to show
                        -- See https://insife.atlassian.net/browse/HLP-12439: Irene does not want to see Drugs under ATC Level 1
                        --   -- BEGIN Drugs L2
                        --   (
                        --      SELECT
                        --         -- ATC Level 1 --> Child products ("Level 2")
                        --         XMLAgg
                        --         (
                        --            -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        --            XMLElement
                        --            (
                        --               "I",
                        --               '@P4' ||   -- Parameter set
                        --               '@Node' ||   -- CDef
                        --               '@WHO~C' || PRD.DRUG_CODE_L3 || '~I' || TO_CHAR(GET_INSTANCE_NUM) ||   -- id (becomes parentID in GET request to expand node)
                        --               '@0' ||   -- Count
                        --               '@' || PRD.DRUG_CODE_L3 ||   -- C = Code for display
                        --               '@' ||   -- MID = Master ID
                        --               '@' || PRD.DRUG_CODE_L3 ||   -- DC = Drug Code
                        --               '@' ||   -- ATC = ATC Code
                        --               '@5' ||   -- L = Level
                        --               '@' || PRD.ATC_CODE ||   -- P = Parent
                        --               '@' || PRD.ATC_CODE || '/' || PRD.DRUG_CODE_L3 ||   -- H = Hierarchy (Path)
                        --               '@' || HALO_DB_UTIL.SGML_ENCODE(p_Input => PRD.DRUG_NAME) ||   -- S = Text to show
                        --               '@' ||   -- STip = Tooltip Text to show
                        --               '@' ||   -- T = Collection [custom] Type
                        --               -- HLP-12847: Add Scope in TreeGrid
                        --               '@' ||   -- SC = Scope
                        --               '@' || to_char(0) ||   -- SCCanEdit = Scope Can Edit Flag
                        --               '@' || PRD.ATC_CODE   -- SO = Sort Order
                        --            )
                        --            ORDER BY PRD.DRUG_NAME
                        --         ) AS EGGS_EMMELLE
                        --      FROM
                        --      (
                        --         -- Just get the principal names of the Generics only (as per Insight browser)
                        --         SELECT /*+ ORDERED */ TG.ATC_CODE, MIN(MP.MED_PROD_ID) AS MED_PROD_ID, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME) AS DRUG_NAME, TG.OFF_ATC_CODE
                        --         FROM   WHODD_C_THG_GRP TG
                        --         JOIN   WHODD_C_MED_PROD MP ON TG.MED_PROD_ID = MP.MED_PROD_ID AND TG.WHODD_C_VERSION_ID = MP.WHODD_C_VERSION_ID
                        --         WHERE  TG.ATC_CODE = NVL(A1.ATC_CODE, '0')
                        --         AND    UPPER(MP.DRUG_NAME) LIKE v_Drug_Name_Pattern ESCAPE '\'
                        --         AND    MP.SEQ_NUM2 = '001'
                        --         AND    MP.GENERIC = 'Y'
                        --         AND    TG.WHODD_C_VERSION_ID = v_WHODD_Version_ID
                        --         GROUP BY TG.ATC_CODE, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME), TG.OFF_ATC_CODE
                        --      ) PRD
                        --   ),
                        --   -- END Drugs L2
                        -- ATC Level 2
                           (
                            select
                                xmlagg(
                                 -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                xmlelement(
                                    i,
                                       --'@P1@Node@' || A2.ATC_CODE || '@1@' || A2.ATC_CODE || '@' || A2.ATC_LEVEL || '@' || A2.PARENT_ATC_CODE || '@' || A2.ATC_TEXT
                                       '@P1'
                                       ||   -- Parameter set
                                        '@Node'
                                       ||   -- CDef
                                        '@'
                                       || a2.atc_code
                                       ||   -- id (becomes parentID in GET request to expand node)
                                        '@'
                                       || nvl(
                                        get_child_count_by_atc(
                                            p_atc_code          => a2.atc_code,
                                            p_atc_name_pattern  => null,
                                            p_drug_name_pattern => v_drug_name_pattern,
                                            p_level             => a2.atc_level,
                                            p_whodd_version     => v_whodd_version,
                                            p_lang_code         => a2.language_code
                                        ),
                                        1
                                    )
                                       ||   -- Count
                                        '@'
                                       || a2.atc_code
                                       ||   -- C = Code
                                        '@'
                                       || a2.atc_code
                                       ||   -- ATC = ATC Code for common grid
                                        '@'
                                       || a2.atc_level
                                       ||   -- L = Level 
                                        '@'
                                       || a2.parent_atc_code
                                       ||   -- P = Parent
                                        '@'
                                       || a2.parent_atc_code
                                       ||   -- H = Hierarchy
                                        '@'
                                       || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                        p_input      => a2.atc_text,
                                        p_max_length => k_trim_title_length
                                    ))),   -- Q = Text to show
                                       -- See https://insife.atlassian.net/browse/HLP-12439: Irene does not want to see Drugs under ATC Level 2
                                       --   -- BEGIN Drugs L3
                                       --   (
                                       --      SELECT
                                       --         -- ATC Level 2 --> Child products ("Level 3")
                                       --         XMLAgg
                                       --         (
                                       --            -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                       --            XMLElement
                                       --            (
                                       --               "I",
                                       --               '@P4' ||   -- Parameter set
                                       --               '@Node' ||   -- CDef
                                       --               '@WHO~C' || PRD.DRUG_CODE_L3 || '~I' || TO_CHAR(GET_INSTANCE_NUM) ||   -- id (becomes parentID in GET request to expand node)
                                       --               '@0' ||   -- Count
                                       --               '@' || PRD.DRUG_CODE_L3 ||   -- C = Code for display
                                       --               '@' ||   -- MID = Master ID
                                       --               '@' || PRD.DRUG_CODE_L3 ||   -- DC = Drug Code
                                       --               '@' ||   -- ATC = ATC Code
                                       --               '@5' ||   -- L = Level
                                       --               '@' || PRD.ATC_CODE ||   -- P = Parent
                                       --               '@' || PRD.ATC_CODE || '/' || PRD.DRUG_CODE_L3 ||   -- H = Hierarchy (Path)
                                       --               '@' || HALO_DB_UTIL.SGML_ENCODE(p_Input => PRD.DRUG_NAME) ||   -- S = Text to show
                                       --               '@' ||   -- STip = Tooltip Text to show
                                       --               '@' ||   -- T = Collection [custom] Type
                                       --               -- HLP-12847: Add Scope in TreeGrid
                                       --               '@' ||   -- SC = Scope
                                       --               '@' || to_char(0) ||   -- SCCanEdit = Scope Can Edit Flag
                                       --               '@' || PRD.ATC_CODE   -- SO = Sort Order
                                       --            )
                                       --            ORDER BY PRD.DRUG_NAME
                                       --         ) AS EGGS_EMMELLE
                                       --      FROM
                                       --      (
                                       --         -- Just get the principal names of the Generics only (as per Insight browser)
                                       --         SELECT /*+ ORDERED */ TG.ATC_CODE, MIN(MP.MED_PROD_ID) AS MED_PROD_ID, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME) AS DRUG_NAME, TG.OFF_ATC_CODE
                                       --         FROM   WHODD_C_THG_GRP TG
                                       --         JOIN   WHODD_C_MED_PROD MP ON TG.MED_PROD_ID = MP.MED_PROD_ID AND TG.WHODD_C_VERSION_ID = MP.WHODD_C_VERSION_ID
                                       --         WHERE  TG.ATC_CODE = NVL(A2.ATC_CODE, '0')
                                       --         AND    UPPER(MP.DRUG_NAME) LIKE v_Drug_Name_Pattern ESCAPE '\'
                                       --         AND    MP.SEQ_NUM2 = '001'
                                       --         AND    MP.GENERIC = 'Y'
                                       --         AND    TG.WHODD_C_VERSION_ID = v_WHODD_Version_ID
                                       --         GROUP BY TG.ATC_CODE, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME), TG.OFF_ATC_CODE
                                       --      ) PRD
                                       --   ),
                                       --   -- END Drugs L3
                                       -- ATC Level 3
                                       (
                                        select
                                            xmlagg(
                                                -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                            xmlelement(
                                                i,
                                                      --'@P1@Node@' || A3.ATC_CODE || '@1@' || A3.ATC_CODE || '@' || A3.ATC_LEVEL || '@' || A3.PARENT_ATC_CODE || '@' || A3.ATC_TEXT
                                                   '@P1'
                                                   ||   -- Parameter set
                                                    '@Node'
                                                   ||   -- CDef
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- id (becomes parentID in GET request to expand node)
                                                    '@'
                                                   || nvl(
                                                    get_child_count_by_atc(
                                                        p_atc_code          => a3.atc_code,
                                                        p_atc_name_pattern  => null,
                                                        p_drug_name_pattern => v_drug_name_pattern,
                                                        p_level             => a3.atc_level,
                                                        p_whodd_version     => v_whodd_version,
                                                        p_lang_code         => a3.language_code
                                                    ),
                                                    1
                                                )
                                                   ||   -- Count
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- C = Code
                                                    '@'
                                                   || a3.atc_code
                                                   ||   -- ATC = ATC Code for common grid
                                                    '@'
                                                   || a3.atc_level
                                                   ||   -- L = Level 
                                                    '@'
                                                   || a3.parent_atc_code
                                                   ||   -- P = Parent
                                                    '@'
                                                   || a3.parent_atc_code
                                                   ||   -- H = Hierarchy
                                                    '@'
                                                   || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis
                                                   (
                                                    p_input      => a3.atc_text,
                                                    p_max_length => k_trim_title_length
                                                ))),   -- Q = Text to show
                                                      -- See https://insife.atlassian.net/browse/HLP-12439: Irene does not want to see Drugs under ATC Level 3
                                                      --   -- BEGIN Drugs L4
                                                      --   (
                                                      --      SELECT
                                                      --         -- ATC Level 3 --> Child products ("Level 4")
                                                      --         XMLAgg
                                                      --         (
                                                      --            -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                                      --            XMLElement
                                                      --            (
                                                      --               "I",
                                                      --               '@P4' ||   -- Parameter set
                                                      --               '@Node' ||   -- CDef
                                                      --               '@WHO~C' || PRD.DRUG_CODE_L3 || '~I' || TO_CHAR(GET_INSTANCE_NUM) ||   -- id (becomes parentID in GET request to expand node)
                                                      --               '@0' ||   -- Count
                                                      --               '@' || PRD.DRUG_CODE_L3 ||   -- C = Code for display
                                                      --               '@' ||   -- MID = Master ID
                                                      --               '@' || PRD.DRUG_CODE_L3 ||   -- DC = Drug Code
                                                      --               '@' ||   -- ATC = ATC Code
                                                      --               '@5' ||   -- L = Level
                                                      --               '@' || PRD.ATC_CODE ||   -- P = Parent
                                                      --               '@' || PRD.ATC_CODE || '/' || PRD.DRUG_CODE_L3 ||   -- H = Hierarchy (Path)
                                                      --               '@' || HALO_DB_UTIL.SGML_ENCODE(p_Input => PRD.DRUG_NAME) ||   -- S = Text to show
                                                      --               '@' ||   -- STip = Tooltip Text to show
                                                      --               '@' ||   -- T = Collection [custom] Type
                                                      --               -- HLP-12847: Add Scope in TreeGrid
                                                      --               '@' ||   -- SC = Scope
                                                      --               '@' || to_char(0) ||   -- SCCanEdit = Scope Can Edit Flag
                                                      --               '@' || PRD.ATC_CODE   -- SO = Sort Order
                                                      --            )
                                                      --            ORDER BY PRD.DRUG_NAME
                                                      --         ) AS EGGS_EMMELLE
                                                      --      FROM
                                                      --      (
                                                      --         -- Just get the principal names of the Generics only (as per Insight browser)
                                                      --         SELECT /*+ ORDERED */ TG.ATC_CODE, MIN(MP.MED_PROD_ID) AS MED_PROD_ID, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME) AS DRUG_NAME, TG.OFF_ATC_CODE
                                                      --         FROM   WHODD_C_THG_GRP TG
                                                      --         JOIN   WHODD_C_MED_PROD MP ON TG.MED_PROD_ID = MP.MED_PROD_ID AND TG.WHODD_C_VERSION_ID = MP.WHODD_C_VERSION_ID
                                                      --         WHERE  TG.ATC_CODE = NVL(A3.ATC_CODE, '0')
                                                      --         AND    UPPER(MP.DRUG_NAME) LIKE v_Drug_Name_Pattern ESCAPE '\'
                                                      --         AND    MP.SEQ_NUM2 = '001'
                                                      --         AND    MP.GENERIC = 'Y'
                                                      --         AND    TG.WHODD_C_VERSION_ID = v_WHODD_Version_ID
                                                      --         GROUP BY TG.ATC_CODE, MP.DRUG_CODE_L3, UPPER(MP.DRUG_NAME), TG.OFF_ATC_CODE
                                                      --      ) PRD
                                                      --   ),
                                                      --   -- END Drugs L4
                                                      -- ATC Level 4
                                                   (
                                                    select
                                                        xmlagg(
                                                               -- P1 = 'Def,id,Count,C,ATC,L,P,H,Q'
                                                        xmlelement(
                                                            i,
                                                                     --'@P1@Node@' || A4.ATC_CODE || '@1@' || A4.ATC_CODE || '@' || A4.ATC_LEVEL || '@' || A4.PARENT_ATC_CODE || '@' || A4.ATC_TEXT
                                                               '@P1'
                                                               ||   -- Parameter set
                                                                '@Node'
                                                               ||   -- CDef
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- id (becomes parentID in GET request to expand node)
                                                                     --'@' || NVL(GET_CHILD_COUNT_BY_ATC (p_ATC_Code => A4.ATC_CODE, p_ATC_Name_Pattern => NULL, p_Drug_Name_Pattern => v_Drug_Name_Pattern, p_Level => A4.ATC_LEVEL, p_WHODD_Version => v_WHODD_Version, p_Lang_Code => A4.LANGUAGE_CODE), 1) ||   -- Count
                                                                '@2'
                                                               ||   -- Count dummy
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- C = Code
                                                                '@'
                                                               || a4.atc_code
                                                               ||   -- ATC = ATC Code for common grid
                                                                '@'
                                                               || a4.atc_level
                                                               ||   -- L = Level 
                                                                '@'
                                                               || a4.parent_atc_code
                                                               ||   -- P = Parent
                                                                '@'
                                                               || a4.parent_atc_code
                                                               ||   -- H = Hierarchy
                                                                '@'
                                                               || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis
                                                               (
                                                                p_input      => a4.atc_text,
                                                                p_max_length => k_trim_title_length
                                                            ))),   -- Q = Text to show
                                                                     -- ATC Level 5 --> Drugs
                                                                     -- BEGIN Drugs L5
                                                               (
                                                                select
                                                                           -- ATC Level 4 --> Child products ("Level 5")
                                                                    xmlagg(
                                                                              -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                                                    xmlelement(
                                                                        i,
                                                                           '@P4'
                                                                           ||   -- Parameter set
                                                                            '@Node'
                                                                           ||   -- CDef
                                                                            '@WHO~C'
                                                                           || prd.drug_code_l3
                                                                           || '~I'
                                                                           || to_char(get_instance_num)
                                                                           ||   -- id (becomes parentID in GET request to expand node)
                                                                            '@0'
                                                                           ||   -- Count
                                                                            '@'
                                                                           || prd.drug_code_l3
                                                                           ||   -- C = Code for display
                                                                            '@'
                                                                           ||   -- MID = Master ID
                                                                            '@'
                                                                           || prd.drug_code_l3
                                                                           ||   -- DC = Drug Code
                                                                            '@'
                                                                           ||   -- ATC = ATC Code
                                                                            '@5'
                                                                           ||   -- L = Level
                                                                            '@'
                                                                           || prd.atc_code
                                                                           ||   -- P = Parent
                                                                            '@'
                                                                           || prd.atc_code
                                                                           || '/'
                                                                           || prd.drug_code_l3
                                                                           ||   -- H = Hierarchy (Path)
                                                                            '@'
                                                                           || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis
                                                                           (
                                                                            p_input      => prd.drug_name,
                                                                            p_max_length => k_trim_title_length
                                                                        ))
                                                                           ||   -- S = Text to show
                                                                            '@'
                                                                           ||   -- STip = Tooltip Text to show
                                                                            '@'
                                                                           ||   -- T = Collection [custom] Type
                                                                                 -- HLP-12847: Add Scope in TreeGrid
                                                                            '@'
                                                                           ||   -- SC = Scope
                                                                            '@'
                                                                           || to_char(0)
                                                                           ||   -- SCCanEdit = Scope Can Edit Flag
                                                                            '@'
                                                                           || prd.atc_code   -- SO = Sort Order
                                                                    )
                                                                        order by
                                                                            prd.drug_name
                                                                    ) as eggs_emmelle
                                                                from
                                                                    (
                                                                           -- Just get the principal names of the Generics only (as per Insight browser)
                                                                        select /*+ ORDERED */
                                                                            tg.atc_code,
                                                                            min(mp.med_prod_id) as med_prod_id,
                                                                            mp.drug_code_l3,
                                                                            upper(mp.drug_name) as drug_name,
                                                                            tg.off_atc_code
                                                                        from
                                                                                 whodd_c_thg_grp tg
                                                                            join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                                                                        and tg.whodd_c_version_id = mp.whodd_c_version_id
                                                                        where
                                                                                tg.atc_code = nvl(a4.atc_code, '0')
                                                                            and upper(mp.drug_name) like v_drug_name_pattern escape '\'
                                                                            and mp.seq_num2 = '001'
                                                                            and mp.generic = 'Y'
                                                                            and tg.whodd_c_version_id = v_whodd_version_id
                                                                        group by
                                                                            tg.atc_code,
                                                                            mp.drug_code_l3,
                                                                            upper(mp.drug_name),
                                                                            tg.off_atc_code
                                                                    ) prd
                                                            )
                                                                     -- END Drugs L5
                                                        )
                                                            order by
                                                                a4.atc_code
                                                        ) as eggs_emmelle4
                                                    from
                                                        whodd_c_atc a4
                                                    where
                                                            a4.parent_atc_code = a3.atc_code
                                                        and a4.atc_level = 4
                                                        and a4.whodd_c_version_id = v_whodd_version_id
                                                        and exists(
                                                            select
                                                                1
                                                            from
                                                                q
                                                            where
                                                                q.atc_code = a4.atc_code
                                                        )
                                                )
                                            )
                                                order by
                                                    a3.atc_code
                                            ) as eggs_emmelle3
                                        from
                                            whodd_c_atc a3
                                        where
                                                a3.parent_atc_code = a2.atc_code
                                            and a3.atc_level = 3
                                            and a3.whodd_c_version_id = v_whodd_version_id
                                            and exists(
                                                select
                                                    1
                                                from
                                                    q
                                                where
                                                    q.atc_code = a3.atc_code
                                            )
                                    )
                                )
                                    order by
                                        a2.atc_code
                                ) as eggs_emmelle2
                            from
                                whodd_c_atc a2
                            where
                                    a2.parent_atc_code = a1.atc_code
                                and a2.atc_level = 2
                                and a2.whodd_c_version_id = v_whodd_version_id
                                and exists(
                                    select
                                        1
                                    from
                                        q
                                    where
                                        q.atc_code = a2.atc_code
                                )
                        )
                    )
                        order by
                            a1.atc_code
                    ) as eggs_emmelle
                into v_result
                from
                    whodd_c_atc a1
                where
                        a1.atc_level = 1
                    and a1.whodd_c_version_id = v_whodd_version_id
                    and exists (
                        select
                            1
                        from
                            q
                        where
                            q.atc_code = a1.atc_code
                    );

            end if;

        end if;

        log_debug('GET_ATC_DRUG_RECS_BY_DRUG_NAME', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_ATC_DRUG_RECS_BY_DRUG_NAME',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_atc_drug_recs_by_drug_name;

   -- Shared Wrapper for GET_DRUG_RECS_BY_ATC + GET_ATC_DRUG_RECS_BY_ATC_NAME + GET_ATC_DRUG_RECS_BY_DRUG_NAME to add TreeGrid parameters XML
   -- Shared for fetch by code or name
    function get_drugs_by_atc_api (
        p_atc_code      in varchar2,
        p_atc_name      in varchar2,
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DRUGS_BY_ATC_API', 'BEGIN for p_ATC_Code='
                                          || p_atc_code
                                          || ', p_ATC_Name='
                                          || p_atc_name
                                          || ', p_Drug_Name='
                                          || p_drug_name
                                          || ', p_Search_Mode='
                                          || p_search_mode
                                          || ', p_WHODD_Version='
                                          || p_whodd_version
                                          || ', p_Lang_Code='
                                          || p_lang_code);

        select
            xmlelement(
                "Grid",
                get_param_defs,
                xmlelement(
                    "Body",
                    xmlelement(
                        b,
                            case
                                when p_atc_name is null
                                     and p_drug_name is null then
                        -- 1. ORIGINAL behavior:  Get all ATCs.  Fetch child nodes on demand by Code.
                        -- The search term on the UI is blank.
                                    get_drug_recs_by_atc(
                                        p_atc_code      => p_atc_code,
                                        p_whodd_version => p_whodd_version,
                                        p_lang_code     => p_lang_code
                                    )
                                when p_atc_name is not null
                                     and p_drug_name is null then
                        -- 2. Semi-original behavior:  Get ATCs by Name.  This matches ATCs, not Drugs.  All Drugs are returned under all nodes.
                        -- Search term is present, and switch is set to search ATCs.
                                    get_atc_drug_recs_by_atc_name(
                                        p_atc_name      => p_atc_name,
                                        p_search_mode   => p_search_mode,
                                        p_whodd_version => p_whodd_version,
                                        p_lang_code     => p_lang_code
                                    )
                                when p_atc_name is null
                                     and p_drug_name is not null then
                        -- 3. Fetch ATC ancestor tree, based on searching *Drugs* by name (NEW behavior).  This matches Drugs, not ATCs.   (Irene mode)
                        -- Search term is present, and switch is set to search Drugs.
                                    get_atc_drug_recs_by_drug_name(
                                        p_drug_name     => p_drug_name,
                                        p_search_mode   => p_search_mode,
                                        p_whodd_version => p_whodd_version,
                                        p_lang_code     => p_lang_code
                                    )
                                else
                        -- Scenario not allowed
                                    null
                            end
                    )
                )
            )
        into v_result
        from
            dual;

        log_debug('GET_DRUGS_BY_ATC_API', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_DRUGS_BY_ATC_API',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_drugs_by_atc_api;

   -- ****************************************************** MAIN CODE: Get Detail / hierarchy / drugs by ATC/SDG  ******************************************************

    function get_item_detail (
        p_code           in varchar2,
        p_include_parent in number,
        p_selection_type in varchar2,
        p_whodd_version  in varchar2,
        p_lang_code      in varchar2
    ) return xmltype is

        v_code                 varchar2(100 char) := upper(trim(p_code));
        v_include_parent       number := nvl(p_include_parent, 0);
        v_selection_type       varchar2(100 char) := upper(trim(p_selection_type));
        v_type                 varchar2(100 char);
        v_whodd_version        varchar2(100 char) := p_whodd_version;
        v_whodd_version_id     number;
        v_whodd_sdg_version_id number;
        v_lang_code            varchar2(100 char) := nvl(p_lang_code, k_default_language);
        v_atc_level            number;
        v_master_id            number;
        v_result               xmltype;
    begin
        log_debug('GET_ITEM_DETAIL', 'BEGIN for p_Code='
                                     || p_code
                                     || ', p_Include_Parent='
                                     || p_include_parent
                                     || ', p_Selection_Type='
                                     || p_selection_type
                                     || ', p_WHODD_Version='
                                     || p_whodd_version
                                     || ', p_Lang_Code='
                                     || p_lang_code);

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;
      
      -- Lookup SDG Version ID for SDG lookups
        v_whodd_sdg_version_id := whodd_load.convert_c3_ver_id_to_sdg_ver_id(p_version_id => v_whodd_version_id);

      -- Fish out the type
        if v_code is not null then

         -- Try 1st 3 chars (should be)
            v_type := regexp_substr(v_code, '^([A-Z]{3})', 1, 1);
            if length(v_type) = 3 then
                v_code := substr(v_code, 4);
            end if;

            if v_type in ( 'MID', 'WHO', 'ATC' ) then
                log_debug('GET_ITEM_DETAIL', 'Code Type was NULL.  Assuming v_Type='
                                             || v_type
                                             || ', and v_Code='
                                             || v_code
                                             || ' because of expected prefix.');
            else
                v_type := null;

            -- Fallback
                if halo_db_util.is_number(v_code) then
                    v_type := 'MID';
                    log_warn('GET_ITEM_DETAIL', 'Code Type was NULL.  Assuming v_Code='
                                                || v_code
                                                || ' is a Master ID.');
                else
                    v_type := 'ATC';
                    log_warn('GET_ITEM_DETAIL', 'Code Type was NULL.  Assuming v_Code='
                                                || v_code
                                                || ' is an ATC Code.');
                end if;

            end if;

        end if;

      -- Extract Code (Ignore instance)
        if instr(v_code, '~C') > 0 then
            v_code := regexp_substr(v_code, '(~C[A-Z0-9]+)', 1, 1);
            v_code := replace(v_code, '~C', '');
        end if;

        log_debug('GET_ITEM_DETAIL', 'Code extracted was: ' || v_code);

      -- Generate XML for an SDG Node with child SDG Nodes
        case
            when v_type in ( 'MID', 'CDG', 'SDG', 'COL' ) then
                v_master_id := halo_db_util.get_number(v_code);
                log_debug('GET_ITEM_DETAIL', 'Master ID extracted was: ' || v_code);
                if v_include_parent = 1 then
               -- Simply return this collection only without children
               -- This is to show this collection as the root initially in the Selected item details tab.
                    log_debug('GET_ITEM_DETAIL', 'Scenario #1.  Fetching collection having Type='
                                                 || v_type
                                                 || ' and MASTER_ID='
                                                 || v_code);
                    select
                  -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        xmlelement(
                            i,
                            '@P4'
                            ||   -- Parameter set
                             '@Node'
                            ||   -- CDef
                             '@MID~C'
                            || to_char(gpm.master_id)
                            || '~I'
                            || to_char(get_instance_num)
                            ||   -- id (becomes parentID in GET request to expand node)
                             '@1'
                            ||   -- Count
                             '@'
                            || nvl(gpm.source_system_ref,
                                   'CDG-' || to_char(gpm.master_id))
                            ||   -- C = Code for display
                             '@'
                            || gpm.master_id
                            ||   -- MID = Master ID
                             '@'
                            ||   -- DC = Drug Code
                             '@'
                            ||   -- ATC = ATC Code
                             '@'
                            ||   -- L = Level
                             '@'
                            || gpm.source_system_ref
                            ||   -- P = Parent
                             '@'
                            || gpm.source_system_ref
                            ||   -- H = Hierarchy (Path)
                             '@'
                            || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                p_input      => gpm.master_title,
                                p_max_length => k_trim_title_length
                            )))
                            ||   -- S = Text to show
                             '@'
                            || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                p_input      => regexp_replace(gpm.master_description, k_strip_sdg_descriptions, ''),
                                p_max_length => k_trim_desc_length
                            )))
                            ||   -- STip = Tooltip = Master Description of SDG   -- HLP-12558: Strip common text.
                            (
                                select
                                    min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date
                                    desc, lk.lv_createtime desc)
                                from
                                         gom_lv lk
                                    join gom_process_child gpc2 on gpm.master_id = gpc2.child_id
                                                                   and gpm.revision = gpc2.child_revision
                                where
                                        lk.lv_refid = k_col_type_lv_ref_id
                                    and lk.lv_numval1 = gpc.child_num_9
                            )
                            ||   -- T = Collection [custom] Type
                     -- HLP-12847: Add Scope in TreeGrid
                             '@'
                            || gpc.child_num_11
                            ||   -- SC = Scope
                             '@'
                            || to_char(0)
                            ||   -- SCCanEdit = Scope Can Edit Flag
                             '@'
                            || to_char(
                                case
                                    when gpm.source_system_ref like 'SDG-%' escape '\' then
                                        1
                                    else
                                        2
                                end
                            )   -- SO = Sort Order
                        ) as eggs_emmelle
                    into v_result
                    from
                        gom_process_master gpm  -- Container collection API is called on
                        left join gom_process_child  gpc on gpm.master_id = gpc.child_id
                                                           and gpm.revision = gpc.child_revision
                    where
                            gpm.master_id = v_master_id
                        and gpm.current_revision = 1
                        and nvl(gpm.local_language_code, k_default_language) = v_lang_code;

                else
               -- Get children of code requested
                    log_debug('GET_ITEM_DETAIL', 'Scenario #2.  Fetching child members of collection having Type='
                                                 || v_type
                                                 || ' and MASTER_ID='
                                                 || v_code);
                    select
                        xmlagg(
                     -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        xmlelement(
                            i,
                               '@P4'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@'
                               || src2.ident
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@'
                               || to_char(src2.cnt)
                               ||   -- Count
                                '@'
                               || src2.code
                               ||   -- C = Code for display
                                '@'
                               || src2.master_id
                               ||   -- MID = Master ID
                                '@'
                               || src2.drug_code
                               ||   -- DC = Drug Code
                                '@'
                               || src2.atc_code
                               ||   -- ATC = ATC Code
                                '@'
                               || src2.atc_level
                               ||   -- L = Level
                                '@'
                               || src2.par
                               ||   -- P = Parent
                                '@'
                               || src2.hier
                               ||   -- H = Hierarchy (Path)
                                '@'
                               || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                p_input      => src2.term_text,
                                p_max_length => k_trim_title_length
                            )))
                               ||   -- S = Text to show
                                '@'
                               || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                p_input      => regexp_replace(src2.tooltip, k_strip_sdg_descriptions, ''),
                                p_max_length => k_trim_desc_length
                            )))
                               ||   -- STip = Tooltip = Master Description of SDG   -- HLP-12558: Strip common text.
                                '@'
                               || treegrid_safe_str(src2.collection_type),   -- T = Collection [custom] Type
                        -- HLP-12847: Add Scope in TreeGrid
                               '@'
                               || src2.scope
                               ||   -- SC = Scope
                                '@'
                               || to_char(0)
                               ||   -- SCCanEdit = Scope Can Edit Flag
                                '@'
                               || src2.sort_order   -- SO = Sort Order
                        )
                            order by
                                src2.term_text
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                            select
                                src.ident,  -- id (becomes parentID in GET request to expand node)
                                src.cnt,  -- Count
                                src.code,  -- C = Code for display
                                src.master_id,   -- MID = Master ID
                                src.drug_code,   -- DC = Drug Code
                                src.atc_code,   -- ATC = ATC Code
                                src.atc_level,   -- L = Level
                                src.par,  -- P = Parent
                                src.hier,  -- H = Hierarchy (Path)
                                src.term_text,  -- S = Text to show
                                src.tooltip,   -- STip = Tooltip = Master Description of SDG
                                src.collection_type,   -- T = Collection [custom] Type
                     -- HLP-12847: Add Scope in TreeGrid
                                src.scope,   -- SC = Scope
                                row_number()
                                over(
                                    order by
                                        src.type_sort_order, src.term_text
                                ) as sort_order   -- SO = Sort Order
                            from
                                (
                     -- Fetch child member collections
                     -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                    select
                        --GPM_COL.MASTER_ID, GPM_COL.REVISION, GPM_COL.LOCAL_LANGUAGE_CODE,
                        --GPM_MEM.MASTER_ID, GPM_MEM.REVISION, GPM_MEM.LOCAL_LANGUAGE_CODE, GPC_MEM.CHILD_CHAR255_12,
                        --MEM.REVISION,
                                        'MID~C'
                                        || to_char(mem.master_id)
                                        || '~I'
                                        || to_char(get_instance_num)          as ident,   -- id
                                        1                                     as cnt,   -- Count
                                        nvl(mem.source_system_ref,
                                            'CDG-' || to_char(mem.master_id)) as code,   -- C = Code for display
                                        x.member_collection_master_id         as master_id,   -- MID = Master ID
                                        null                                  as drug_code,   -- DC = Drug Code
                                        null                                  as atc_code,   -- ATC = ATC Code
                                        null                                  as atc_level,   -- L = Level
                                        gpm_col.source_system_ref             as par,  -- P = Parent
                                        gpm_col.source_system_ref             as hier,  -- H = Hierarchy (Path)
                                        mem.master_title                      as term_text,  -- S = Text to show
                                        mem.master_description                as tooltip,   -- STip = Tooltip = Master Description of SDG   -- HLP-12558: Strip common text.
                                        (
                                            select
                                                min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first
                                                , lk.last_modified_date desc, lk.lv_createtime desc)
                                            from
                                                     gom_lv lk
                                                join gom_process_child gpc2 on gpm_col.master_id = gpc2.child_id
                                                                               and gpm_col.revision = gpc2.child_revision
                                            where
                                                    lk.lv_refid = k_col_type_lv_ref_id
                                                and lk.lv_numval1 = gpc2.child_num_9
                                        )                                     as collection_type,   -- T = Collection [custom] Type
                            -- HLP-12847: Add Scope in TreeGrid
                                        x.scope,   -- SC = Scope
                                        case
                                            when mem.source_system_ref like 'SDG-%' escape '\' then
                                                1
                                            else
                                                2
                                        end                                   as type_sort_order   -- SO = Sort Order
                                    from
                                             gom_process_master gpm_col  -- Container collection API is called on
                                        join gom_collection_x_prd x on gpm_col.master_id = x.master_id
                                                                       and gpm_col.revision = x.revision  -- Container collections members
                                        join (
                        -- Get the latest approved revision of the Collection (SDG) of the specified SDG Version
                                            select
                                                gpm_mem.master_id,
                           --MAX(GPM_MEM.REVISION) AS REVISION,
                                                min(gpm_mem.revision) keep(dense_rank first order by gpm_mem.revision desc)           as
                                                revision,
                                                min(gpm_mem.source_system_ref) keep(dense_rank first order by gpm_mem.revision desc)  as
                                                source_system_ref,
                                                min(gpm_mem.master_title) keep(dense_rank first order by gpm_mem.revision desc)       as
                                                master_title,
                                                min(gpm_mem.master_description) keep(dense_rank first order by gpm_mem.revision desc) as
                                                master_description
                                            from
                                                     gom_process_master gpm_mem
                                                join gom_process_child gpc_mem on gpm_mem.master_id = gpc_mem.child_id
                                                                                  and gpm_mem.revision = gpc_mem.child_revision
                                                                                  and gpc_mem.page_id = whodd_load.k_metadata_page_id
                                                join whodd_c_version   v on gpc_mem.child_char255_12 = v.short_version
                                            where
                                                    v.whodd_c_version_id = v_whodd_version_id
                                                and gpm_mem.master_approved_revision = 1
                                            group by
                                                gpm_mem.master_id
                                        )                    mem on x.member_collection_master_id = mem.master_id    -- Container collections member collections (child collection/group)
                                    where
                                            gpm_col.master_id = v_master_id
                                        and gpm_col.current_revision = 1
                     --AND    GPM_MEM.CURRENT_REVISION = 1
                                        and x.member_collection_master_id is not null
                                        and nvl(x.selection_type, '0') = nvl(v_selection_type,
                                                                             nvl(x.selection_type, '0'))
                                    union
                     -- Fetch child member Drugs
                     -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                    select
                                        'WHO~C'
                                        || x.who_drug_code
                                        || '~I'
                                        || to_char(get_instance_num) as ident,   -- id
                                        0                            as cnt,   -- Count
                                        x.who_drug_code              as code,   -- C = Code for display
                                        null                         as master_id,   -- MID = Master ID
                                        x.who_drug_code              as drug_code,   -- DC = Drug Code
                                        null                         as atc_code,   -- ATC = ATC Code
                                        null                         as atc_level,   -- L = Level
                                        gpm_col.source_system_ref    as par,  -- P = Parent
                                        gpm_col.source_system_ref    as hier,  -- H = Hierarchy (Path)
                                        upper(mp.drug_name)          as term_text,  -- S = Text to show
                                        null                         as tooltip,   -- STip = Tooltip = Master Description of SDG
                                        null                         as collection_type,   -- T = Collection [custom] Type
                            -- HLP-12847: Add Scope in TreeGrid
                                        x.scope,   -- SC = Scope
                                        4                            as type_sort_order   -- SO = Sort Order
                                    from
                                             gom_process_master gpm_col  -- Container collection API is called on
                                        join gom_collection_x_prd x on gpm_col.master_id = x.master_id
                                                                       and gpm_col.revision = x.revision  -- Container collections members
                                        join whodd_c_med_prod     mp on x.who_drug_code = mp.drug_code_l3
                                    where
                                            gpm_col.master_id = v_master_id
                                        and gpm_col.current_revision = 1
                                        and x.who_drug_code is not null
                                        and mp.generic = 'Y'
                                        and mp.seq_num2 = '001'
                                        and mp.whodd_c_version_id = v_whodd_version_id
                                        and nvl(x.selection_type, '0') = nvl(v_selection_type,
                                                                             nvl(x.selection_type, '0'))
                     --AND    NVL(GPM_COL.LOCAL_LANGUAGE_CODE, k_DEFAULT_LANGUAGE) = v_Lang_Code   -- Not needed
                                    union
                     -- Fetch child member ATCs
                     -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                                    select
                                        'ATC~C'
                                        || x.atc_code
                                        || '~I'
                                        || to_char(get_instance_num) as ident,   -- id
                                        1                            as cnt,   -- Count
                                        x.atc_code                   as code,   -- C = Code for display
                                        null                         as master_id,   -- MID = Master ID
                                        null                         as drug_code,   -- DC = Drug Code
                                        x.atc_code                   as atc_code,   -- ATC = ATC Code
                                        a.atc_level                  as atc_level,   -- L = Level
                                        gpm_col.source_system_ref    as par,  -- P = Parent
                                        gpm_col.source_system_ref    as hier,  -- H = Hierarchy (Path)
                                        upper(a.atc_text)            as term_text,  -- S = Text to show
                                        null                         as tooltip,   -- STip = Tooltip = Master Description of SDG
                                        null                         as collection_type,   -- T = Collection [custom] Type
                            -- HLP-12847: Add Scope in TreeGrid
                                        x.scope,   -- SC = Scope
                                        3                            as type_sort_order   -- SO = Sort Order
                                    from
                                             gom_process_master gpm_col  -- Container collection API is called on
                                        join gom_collection_x_prd x on gpm_col.master_id = x.master_id
                                                                       and gpm_col.revision = x.revision  -- Container collections members
                                        join whodd_c_atc          a on x.atc_code = a.atc_code
                                    where
                                            gpm_col.master_id = v_master_id
                                        and gpm_col.current_revision = 1
                                        and x.atc_code is not null
                                        and a.whodd_c_version_id = v_whodd_version_id
                                        and nvl(x.selection_type, '0') = nvl(v_selection_type,
                                                                             nvl(x.selection_type, '0'))
                     --AND    NVL(GPM_COL.LOCAL_LANGUAGE_CODE, k_DEFAULT_LANGUAGE) = v_Lang_Code   -- Not needed
                                ) src
                        ) src2;

                end if;

            when v_type = 'WHO' then

            -- Used only when the selection is a single Drug
                log_debug('GET_ITEM_DETAIL', 'Scenario #3.  Fetch Drug having v_Code=' || v_code);
                select
                    xmlagg(
                  -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                    xmlelement(
                        i,
                           '@P4'
                           ||   -- Parameter set
                            '@Node'
                           ||   -- CDef
                            '@'
                           || src.ident
                           ||   -- id (becomes parentID in GET request to expand node)
                            '@'
                           || to_char(src.cnt)
                           ||   -- Count
                            '@'
                           || src.code
                           ||   -- C = Code for display
                            '@'
                           || src.master_id
                           ||   -- MID = Master ID
                            '@'
                           || src.drug_code
                           ||   -- DC = Drug Code
                            '@'
                           || src.atc_code
                           ||   -- ATC = ATC Code
                            '@'
                           || src.atc_level
                           ||   -- L = Level
                            '@'
                           || src.par
                           ||   -- P = Parent
                            '@'
                           || src.hier
                           ||   -- H = Hierarchy (Path)
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => src.term_text,
                            p_max_length => k_trim_title_length
                        )))
                           ||   -- S = Text to show
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => regexp_replace(src.tooltip, k_strip_sdg_descriptions, ''),
                            p_max_length => k_trim_desc_length
                        )))
                           ||   -- STip = Tooltip = Master Description of SDG   -- HLP-12558: Strip common text.
                            '@'
                           || src.col_type
                           ||   -- T = Collection [custom] Type
                     -- HLP-12847: Add Scope in TreeGrid
                            '@'
                           || src.scope,   -- SC = Scope
                           '@'
                           || to_char(0)
                           ||   -- SCCanEdit = Scope Can Edit Flag
                            '@'
                           || src.sort_order   -- SO = Sort Order
                    )
                        order by
                            src.drug_code
                    ) as eggs_emmelle
                into v_result
                from
                    (
               -- Fetch member Drug by code
               -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        select
                            'WHO~C'
                            || mp.drug_code_l3
                            || '~I'
                            || to_char(get_instance_num) as ident,  -- id (becomes parentID in GET request to expand node)
                            0                            as cnt,  -- Count
                            mp.drug_code_l3              as code,  -- C = Code for display
                            null                         as master_id,   -- MID = Master ID
                            mp.drug_code_l3              as drug_code,   -- DC = Drug Code
                            null                         as atc_code,   -- ATC = ATC Code
                            null                         as atc_level,   -- L = Level
                            null                         as par,  -- P = Parent
                            null                         as hier,  -- H = Hierarchy (Path)
                            upper(mp.drug_name)          as term_text,  -- S = Text to show
                            null                         as tooltip,   -- STip = Tooltip = Master Description of SDG
                            null                         as col_type,   -- T = Collection [custom] Type
                      -- HLP-12847: Add Scope in TreeGrid
                            null                         as scope,   -- SC = Scope
                            upper(mp.drug_name)          as sort_order   -- SO = Sort Order
                        from
                            whodd_c_med_prod mp
                        where
                                mp.drug_code_l3 = to_char(v_code)
                            and mp.generic = 'Y'
                            and mp.seq_num2 = '001'
                            and mp.whodd_c_version_id = v_whodd_version_id
                    ) src;

            when v_type = 'ATC' then
                if v_include_parent = 1 then

               -- Simply return this ATC record only
                    log_debug('GET_ITEM_DETAIL', 'Scenario #4.  Fetching parent ATC='
                                                 || v_code
                                                 || ' (With parent!)');
                    select
                  --ATC Levels 1-3 --> ATC Level + 1
                        xmlagg(
                     -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        xmlelement(
                            i,
                           --'@P4@Node@' || A.ATC_CODE || '@1@' || A.ATC_CODE || '@' || A.ATC_LEVEL || '@' || A.PARENT_ATC_CODE || '@' || A.ATC_TEXT
                               '@P4'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@ATC~C'
                               || a.atc_code
                               || '~I'
                               || to_char(get_instance_num)
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@'
                               || nvl(
                                get_child_count_by_atc(
                                    p_atc_code          => a.atc_code,
                                    p_atc_name_pattern  => null,
                                    p_drug_name_pattern => null,
                                    p_level             => a.atc_level + 1,
                                    p_whodd_version     => v_whodd_version,
                                    p_lang_code         => a.language_code
                                ),
                                1
                            )
                               ||   -- Count
                                '@'
                               || a.atc_code
                               ||   -- C = Code for display
                                '@'
                               ||   -- MID = Master ID
                                '@'
                               ||   -- DC = Drug Code
                                '@'
                               || a.atc_code
                               ||  -- ATC = ATC Code
                                '@'
                               || a.atc_level
                               ||   -- L = Level 
                                '@'
                               || a.parent_atc_code
                               ||   -- P = Parent
                                '@'
                               || a.parent_atc_code
                               ||   -- H = Hierarchy
                                '@'
                               || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                p_input      => a.atc_text,
                                p_max_length => k_trim_title_length
                            )))
                               ||   -- S = Text to show
                                '@'
                               ||   -- STip = Tooltip Text to show
                                '@'
                               ||   -- T = Collection [custom] Type
                            -- HLP-12847: Add Scope in TreeGrid
                                '@'
                               ||   -- SC = Scope
                                '@'
                               || to_char(0)
                               ||   -- SCCanEdit = Scope Can Edit Flag
                                '@'
                               || a.atc_code   -- SO = Sort Order
                        )
                            order by
                                a.atc_code
                        ) as eggs_emmelle
                    into v_result
                    from
                        whodd_c_atc a
                    where
                            a.atc_code = v_code
                        and a.whodd_c_version_id = v_whodd_version_id;

                else

               -- Try to fix expansion of ATC in Selected Term Grid
                    log_debug('GET_ITEM_DETAIL', 'Scenario #4.  Fetching parent ATC='
                                                 || v_code
                                                 || ' (Without parent!)');

               -- Determine the level of the ATC Code
                    v_atc_level := nvl(
                        get_atc_code_level(v_code),
                        1
                    );

               -- Check for base case:  ATCs are levels 1-3.  Level 4 ATC shall return Drugs as children.
                    if v_atc_level < 4 then

                  -- Generate XML for an ATC Node with child ATC Nodes
                        log_debug('GET_ITEM_DETAIL',
                                  'Scenario #5.  Processing #1 for ATC Level ' || to_char(v_atc_level));
                        select
                     --ATC Levels 1-3 --> ATC Level + 1
                            xmlagg(
                        -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                            xmlelement(
                                i,
                              --'@P4@Node@' || A.ATC_CODE || '@1@' || A.ATC_CODE || '@' || A.ATC_LEVEL || '@' || A.PARENT_ATC_CODE || '@' || A.ATC_TEXT
                                   '@P4'
                                   ||   -- Parameter set
                                    '@Node'
                                   ||   -- CDef
                                    '@ATC~C'
                                   || a.atc_code
                                   || '~I'
                                   || to_char(get_instance_num)
                                   ||   -- id (becomes parentID in GET request to expand node)
                                    '@'
                                   || nvl(
                                    get_child_count_by_atc(
                                        p_atc_code          => a.atc_code,
                                        p_atc_name_pattern  => null,
                                        p_drug_name_pattern => null,
                                        p_level             => v_atc_level + 1,
                                        p_whodd_version     => v_whodd_version,
                                        p_lang_code         => a.language_code
                                    ),
                                    1
                                )
                                   ||   -- Count
                                    '@'
                                   || a.atc_code
                                   ||   -- C = Code for display
                                    '@'
                                   ||   -- MID = Master ID
                                    '@'
                                   ||   -- DC = Drug Code
                                    '@'
                                   || a.atc_code
                                   ||  -- ATC = ATC Code
                                    '@'
                                   || a.atc_level
                                   ||   -- L = Level 
                                    '@'
                                   || a.parent_atc_code
                                   ||   -- P = Parent
                                    '@'
                                   || a.parent_atc_code
                                   ||   -- H = Hierarchy
                                    '@'
                                   || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                    p_input      => a.atc_text,
                                    p_max_length => k_trim_title_length
                                )))
                                   ||   -- S = Text to show
                                    '@'
                                   ||   -- STip = Tooltip Text to show
                                    '@'
                                   ||   -- T = Collection [custom] Type
                              -- HLP-12847: Add Scope in TreeGrid
                                    '@'
                                   ||   -- SC = Scope
                                    '@'
                                   || to_char(0)
                                   ||   -- SCCanEdit = Scope Can Edit Flag
                                    '@'
                                   || a.atc_code   -- SO = Sort Order
                            )
                                order by
                                    a.atc_code
                            ) as eggs_emmelle
                        into v_result
                        from
                            whodd_c_atc a
                        where
                                nvl(a.parent_atc_code, '0') = nvl(v_code, '0')
                            and a.whodd_c_version_id = v_whodd_version_id;

                    else

                  -- Generate XML for an ATC Node Level 4 with child Drug nodes
                        log_debug('GET_ITEM_DETAIL',
                                  'Scenario #6.  Processing #2 for ATC Level ' || to_char(v_atc_level));
                        select
                     -- ATC Level 4 --> Child products ("Level 5")
                            xmlagg(
                        -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                            xmlelement(
                                i,
                                   '@P4'
                                   ||   -- Parameter set
                                    '@Node'
                                   ||   -- CDef
                                    '@WHO~C'
                                   || src.drug_code_l3
                                   || '~I'
                                   || to_char(get_instance_num)
                                   ||   -- id (becomes parentID in GET request to expand node)
                                    '@0'
                                   ||   -- Count
                                    '@'
                                   || src.drug_code_l3
                                   ||   -- C = Code for display
                                    '@'
                                   ||   -- MID = Master ID
                                    '@'
                                   || src.drug_code_l3
                                   ||   -- DC = Drug Code
                                    '@'
                                   ||   -- ATC = ATC Code
                                    '@5'
                                   ||   -- L = Level
                                    '@'
                                   || src.atc_code
                                   ||   -- P = Parent
                                    '@'
                                   || src.atc_code
                                   || '/'
                                   || src.drug_code_l3
                                   ||   -- H = Hierarchy (Path)
                                    '@'
                                   || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                                    p_input      => src.drug_name,
                                    p_max_length => k_trim_title_length
                                )))
                                   ||   -- S = Text to show
                                    '@'
                                   ||   -- STip = Tooltip Text to show
                                    '@'
                                   ||   -- T = Collection [custom] Type
                           -- HLP-12847: Add Scope in TreeGrid
                                    '@'
                                   ||   -- SC = Scope
                                    '@'
                                   || to_char(0)
                                   ||   -- SCCanEdit = Scope Can Edit Flag
                                    '@'
                                   || src.atc_code   -- SO = Sort Order
                            )
                                order by
                                    src.drug_code_l3
                            ) as eggs_emmelle
                        into v_result
                        from
                            (
                     -- Just get the principal names of the Generics only (as per Insight browser)
                                select /*+ ORDERED */
                                    tg.atc_code,
                                    min(mp.med_prod_id) as med_prod_id,
                                    mp.drug_code_l3,
                                    upper(mp.drug_name) as drug_name,
                                    tg.off_atc_code,
                                    count(1)
                                from
                                         whodd_c_thg_grp tg
                                    join whodd_c_med_prod mp on tg.med_prod_id = mp.med_prod_id
                                                                and tg.whodd_c_version_id = mp.whodd_c_version_id
                                where
                                        tg.atc_code = nvl(v_code, '0')
                                    and mp.seq_num2 = '001'
                                    and mp.generic = 'Y'
                                    and tg.whodd_c_version_id = v_whodd_version_id
                                group by
                                    tg.atc_code,
                                    mp.drug_code_l3,
                                    upper(mp.drug_name),
                                    tg.off_atc_code
                            ) src;

                    end if;

                end if;
            else
                log_debug('GET_ITEM_DETAIL', 'Scenario #7.  Fetching all collections (without code)...');
                select
                    xmlagg(
               -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                    xmlelement(
                        i,
                           '@P4'
                           ||   -- Parameter set
                            '@Node'
                           ||   -- CDef
                            '@'
                           || src.ident
                           ||   -- id (becomes parentID in GET request to expand node)
                            '@'
                           || to_char(src.cnt)
                           ||   -- Count
                            '@'
                           || src.code
                           ||   -- C = Code
                            '@'
                           || to_char(src.master_id)
                           ||   -- MID = Master ID
                            '@'
                           ||   -- DC = Drug Code
                            '@'
                           ||   -- ATC = ATC Code
                            '@'
                           ||   -- L = Level
                            '@'
                           || src.par
                           ||   -- P = Parent
                            '@'
                           || src.hier
                           ||   -- H = Hierarchy (path)
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => src.master_title,
                            p_max_length => k_trim_title_length
                        )))
                           ||   -- S = Text to show
                            '@'
                           || halo_db_util.sgml_encode(p_input => treegrid_safe_str(halo_db_util.trim_elipsis(
                            p_input      => src.tooltip,
                            p_max_length => k_trim_desc_length
                        )))
                           ||   -- STip = Tooltip = Master Description
                            '@'
                           || treegrid_safe_str(src.collection_type),   -- T = Collection [custom] Type
                  -- HLP-12847: Add Scope in TreeGrid
                           '@' || src.scope,   -- SC = Scope
                           '@'
                           || to_char(0)
                           ||   -- SCCanEdit = Scope Can Edit Flag
                            '@'
                           || src.type_sort_order   -- SO = Sort Order
                    )
                        order by
                            src.master_title
                    ) as eggs_emmelle
                into v_result
                from
                    (
            -- Fetch list of all collections
            -- P4 = 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO'
                        select
                            'MID~C'
                            || gpm.master_id
                            || '~I'
                            || to_char(get_instance_num)                                         as ident,   -- id
                            1                                                                    as cnt,   -- Count
                            nvl(gpm.source_system_ref,
                                'CDG-' || to_char(gpm.master_id))                                as code,   -- C = Code
                            gpm.master_id,   -- MID = Master ID
                            null                                                                 as par,   -- P = Parent
                            null                                                                 as hier,   -- H = Hierarchy (path)
                            gpm.master_title,   -- S = Text to show
                            regexp_replace(gpm.master_description, k_strip_sdg_descriptions, '') as tooltip,   -- STip = Tooltip = Master Description   -- HLP-12558: Strip common text.   -- HLP-14035: Fix column shift
                            (
                                select
                                    min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date
                                    desc, lk.lv_createtime desc)
                                from
                                         gom_lv lk
                                    join gom_process_child gpc on gpm.master_id = gpc.child_id
                                                                  and gpm.revision = gpc.child_revision
                                                                  and lk.lv_numval1 = gpc.child_num_9
                                where
                                    lk.lv_refid = k_col_type_lv_ref_id
                            )                                                                    as collection_type,   -- T = Type
               -- HLP-12847: Add Scope in TreeGrid
                            null                                                                 as scope,   -- SC = Scope
                            case
                                when gpm.source_system_ref like 'SDG-%' escape '\' then
                                    1
                                else
                                    2
                            end                                                                  as type_sort_order   -- SO = Sort Order
                        from
                            gom_process_master gpm
                        where
                            gpm.master_wf_id in ( k_wf_whodd_cdg_id, k_wf_whodd_sdg_id )
                            and gpm.master_coreprocess = k_cp_dictionaries_id
            --AND    GPM.SOURCE_SYSTEM_REF LIKE 'SDG-%' ESCAPE '\'
                            and gpm.current_revision = 1
                            and nvl(gpm.local_language_code, k_default_language) = v_lang_code
                    ) src;

        end case;

        log_debug('GET_ITEM_DETAIL', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_ITEM_DETAIL',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_item_detail;

   -- Wrapper for GET_ITEM_DETAIL to add TreeGrid parameters
    function get_item_detail_api (
        p_code           in varchar2,
        p_include_parent in number,
        p_selection_type in varchar2,
        p_whodd_version  in varchar2,
        p_lang_code      in varchar2
    ) return xmltype is

        v_lang_code varchar2(100 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    xmltype;
    begin
        log_debug('GET_ITEM_DETAIL_API', 'BEGIN for p_Code='
                                         || p_code
                                         || ', p_Include_Parent='
                                         || p_include_parent
                                         || ', p_Selection_Type='
                                         || p_selection_type
                                         || ', p_WHODD_Version='
                                         || p_whodd_version
                                         || ', p_Lang_Code='
                                         || p_lang_code);

        select
            xmlelement(
                "Grid",
                get_param_defs,
                xmlelement(
                    "Body",
                    xmlelement(
                        b,
                        get_item_detail(
                            p_code           => p_code,
                            p_include_parent => p_include_parent,
                            p_selection_type => p_selection_type,
                            p_whodd_version  => p_whodd_version,
                            p_lang_code      => v_lang_code
                        )
                    )
                )
            )
        into v_result
        from
            dual;

        log_debug('GET_ITEM_DETAIL_API', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_ITEM_DETAIL_API',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_item_detail_api;

   -- ****************************************************** MAIN CODE: Drugs by Name (Product Search)  ******************************************************

    function get_drug_recs_by_name (
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is

        v_drug_name         varchar2(2000 char) := upper(trim(p_drug_name));
        v_drug_name_pattern varchar2(2000 char);
        v_search_mode       varchar2(10 char) := nvl(
            upper(trim(p_search_mode)),
            '%'
        );
        v_whodd_version     varchar2(2000 char) := p_whodd_version;
        v_whodd_version_id  number;
        v_lang_code         varchar2(10 char) := nvl(p_lang_code, k_default_language);
        v_result            xmltype;
      -- Search Modes are:
      -- =   Equals
      -- >   Begins
      -- <   End
      -- %   LIKE
      -- $   Domain Contains - Irene doesn't want it
    begin
        log_debug('GET_DRUG_RECS_BY_NAME', 'BEGIN for p_Drug_Name='
                                           || p_drug_name
                                           || ', p_Search_Mode='
                                           || p_search_mode
                                           || ', p_WHODD_Version='
                                           || p_whodd_version
                                           || ', p_Lang_Code='
                                           || p_lang_code);

      -- Lookup version ID
        v_whodd_version := nvl(p_whodd_version,
                               whodd_load.get_current_whodd_c_version(v_lang_code));
        select
            max(v.whodd_c_version_id)
        into v_whodd_version_id
        from
            whodd_c_version v
        where
                v.short_version = v_whodd_version
            and v.language_code = v_lang_code;

      -- Filter by name.  Do not run query without filter!
        if v_drug_name is not null then

         -- Make sure search mode is valid
            if v_search_mode not in ( '=', '>', '<', '%' ) then
                log_warn('GET_DRUG_RECS_BY_NAME', 'Invalid p_Search_Mode='
                                                  || p_search_mode
                                                  || ', resetting to % (LIKE)');
                v_search_mode := '%';
            end if;        

         -- Replace wildcard % for LIKE operations
            if v_search_mode in ( '>', '<', '%' ) then
                v_drug_name := replace(v_drug_name, '%', '\%');
            end if;

         -- Filter by Drug Name
            log_debug('GET_DRUG_RECS_BY_NAME', 'Searching for Drugs by name: '
                                               || v_drug_name
                                               || ' (using index)');

         -- Generate XML for ATCs list by name
            case v_search_mode
                when '=' then
               -- Equals
                    v_drug_name_pattern := v_drug_name;
                when '>' then
               -- Begins
                    v_drug_name_pattern := v_drug_name || '%';
                when '<' then
               -- Ends
                    v_drug_name_pattern := '%' || v_drug_name;
                when '%' then
               -- Contains
                    v_drug_name_pattern := '%'
                                           || v_drug_name
                                           || '%';
                when '$' then
               -- Domain Index not supported
                    null;
                else
                    log_error('GET_DRUG_RECS_BY_NAME', 'Invalid v_Search_Mode='
                                                       || v_search_mode
                                                       || ', not searching!');
            end case;

         -- Filter by Drug Name
            log_debug('GET_DRUG_RECS_BY_NAME', 'Searching for Drugs by name: '
                                               || v_drug_name
                                               || ' (using index)');

         -- Generate XML for Drugs list by name
            case v_search_mode
                when '=' then
                    select
                        xmlagg(
                     -- P3 = 'Def,id,Count,C,DC,S,style'
                        xmlelement(
                            i,
                               '@P3'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@WHO'
                               || src.drug_code_l3
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@0'
                               ||   -- Count
                                '@'
                               || src.drug_code_l3
                               ||   -- C = Code
                                '@'
                               || src.drug_code_l3
                               ||   -- DC = Drug Code
                                '@'
                               || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                                p_input      => src.drug_name,
                                p_max_length => k_trim_title_length
                            ))
                               ||   -- S = Text to show
                                '@background-color:#F8FFF3'   -- style
                        )
                            order by
                                src.drug_name
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- Just get the principal names of the Generics only (as per Insight browser)
                            select
                                min(mp.med_prod_id) as med_prod_id,
                                mp.drug_code_l3,
                                upper(mp.drug_name) as drug_name
                            from
                                whodd_c_med_prod mp
                            where
                                    upper(mp.drug_name) = v_drug_name_pattern
                                and mp.seq_num2 = '001'
                                and mp.generic = 'Y'
                                and mp.whodd_c_version_id = v_whodd_version_id
                            group by
                                mp.drug_code_l3,
                                upper(mp.drug_name)
                        ) src;

                when '>' then
                    select
                        xmlagg(
                     -- P3 = 'Def,id,Count,C,DC,S,style'
                        xmlelement(
                            i,
                               '@P3'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@WHO'
                               || src.drug_code_l3
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@0'
                               ||   -- Count
                                '@'
                               || src.drug_code_l3
                               ||   -- C = Code
                                '@'
                               || src.drug_code_l3
                               ||   -- DC = Drug Code
                                '@'
                               || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                                p_input      => src.drug_name,
                                p_max_length => k_trim_title_length
                            ))
                               ||   -- S = Text to show
                                '@background-color:#F8FFF3'   -- style
                        )
                            order by
                                src.drug_name
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- Just get the principal names of the Generics only (as per Insight browser)
                            select
                                min(mp.med_prod_id) as med_prod_id,
                                mp.drug_code_l3,
                                upper(mp.drug_name) as drug_name
                            from
                                whodd_c_med_prod mp
                            where
                                upper(mp.drug_name) like v_drug_name_pattern escape '\'
                  --WHERE  CONTAINS(MP.DRUG_NAME, v_Drug_Name) > 0
                                and mp.seq_num2 = '001'
                                and mp.generic = 'Y'
                                and mp.whodd_c_version_id = v_whodd_version_id
                            group by
                                mp.drug_code_l3,
                                upper(mp.drug_name)
                        ) src;

                when '<' then
                    select
                        xmlagg(
                     -- P3 = 'Def,id,Count,C,DC,S,style'
                        xmlelement(
                            i,
                               '@P3'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@WHO'
                               || src.drug_code_l3
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@0'
                               ||   -- Count
                                '@'
                               || src.drug_code_l3
                               ||   -- C = Code
                                '@'
                               || src.drug_code_l3
                               ||   -- DC = Drug Code
                                '@'
                               || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                                p_input      => src.drug_name,
                                p_max_length => k_trim_title_length
                            ))
                               ||   -- S = Text to show
                                '@background-color:#F8FFF3'   -- style
                        )
                            order by
                                src.drug_name
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- Just get the principal names of the Generics only (as per Insight browser)
                            select
                                min(mp.med_prod_id) as med_prod_id,
                                mp.drug_code_l3,
                                upper(mp.drug_name) as drug_name
                            from
                                whodd_c_med_prod mp
                            where
                                upper(mp.drug_name) like v_drug_name_pattern escape '\'
                  --WHERE  CONTAINS(MP.DRUG_NAME, v_Drug_Name) > 0
                                and mp.seq_num2 = '001'
                                and mp.generic = 'Y'
                                and mp.whodd_c_version_id = v_whodd_version_id
                            group by
                                mp.drug_code_l3,
                                upper(mp.drug_name)
                        ) src;

                when '%' then
                    select
                        xmlagg(
                     -- P3 = 'Def,id,Count,C,DC,S,style'
                        xmlelement(
                            i,
                               '@P3'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@WHO'
                               || src.drug_code_l3
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@0'
                               ||   -- Count
                                '@'
                               || src.drug_code_l3
                               ||   -- C = Code
                                '@'
                               || src.drug_code_l3
                               ||   -- DC = Drug Code
                                '@'
                               || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                                p_input      => src.drug_name,
                                p_max_length => k_trim_title_length
                            ))
                               ||   -- S = Text to show
                                '@background-color:#F8FFF3'   -- style
                        )
                            order by
                                src.drug_name
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- Just get the principal names of the Generics only (as per Insight browser)
                            select
                                min(mp.med_prod_id) as med_prod_id,
                                mp.drug_code_l3,
                                upper(mp.drug_name) as drug_name
                            from
                                whodd_c_med_prod mp
                            where
                                upper(mp.drug_name) like v_drug_name_pattern || '%' escape '\'   -- Table scan full
                  --WHERE  CONTAINS(MP.DRUG_NAME, v_Drug_Name) > 0
                                and mp.seq_num2 = '001'
                                and mp.generic = 'Y'
                                and mp.whodd_c_version_id = v_whodd_version_id
                            group by
                                mp.drug_code_l3,
                                upper(mp.drug_name)
                        ) src;

                when '$' then
               -- Irene didn't want this, so the option was removed from the UI
                    select
                        xmlagg(
                     -- P3 = 'Def,id,Count,C,DC,S,style'
                        xmlelement(
                            i,
                               '@P3'
                               ||   -- Parameter set
                                '@Node'
                               ||   -- CDef
                                '@WHO'
                               || src.drug_code_l3
                               ||   -- id (becomes parentID in GET request to expand node)
                                '@0'
                               ||   -- Count
                                '@'
                               || src.drug_code_l3
                               ||   -- C = Code
                                '@'
                               || src.drug_code_l3
                               ||   -- DC = Drug Code
                                '@'
                               || halo_db_util.sgml_encode(p_input => halo_db_util.trim_elipsis(
                                p_input      => src.drug_name,
                                p_max_length => k_trim_title_length
                            ))
                               ||   -- S = Text to show
                                '@background-color:#F8FFF3'   -- style
                        )
                            order by
                                src.drug_name
                        ) as eggs_emmelle
                    into v_result
                    from
                        (
                  -- Just get the principal names of the Generics only (as per Insight browser)
                            select
                                min(mp.med_prod_id) as med_prod_id,
                                mp.drug_code_l3,
                                upper(mp.drug_name) as drug_name
                            from
                                whodd_c_med_prod mp
                            where
                                    contains(mp.drug_name, v_drug_name) > 0
                                and mp.seq_num2 = '001'
                                and mp.generic = 'Y'
                                and mp.whodd_c_version_id = v_whodd_version_id
                            group by
                                mp.drug_code_l3,
                                upper(mp.drug_name)
                        ) src;

                else
                    log_error('GET_DRUG_RECS_BY_NAME', 'Invalid v_Search_Mode='
                                                       || v_search_mode
                                                       || ', not searching!');
            end case;

        end if;

        log_debug('GET_DRUG_RECS_BY_NAME', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_DRUG_RECS_BY_NAME',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_drug_recs_by_name;

   -- Wrapper for GET_DRUG_RECS_BY_NAME to add TreeGrid parameters
    function get_drug_recs_by_name_api (
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype is

        v_lang_code varchar2(100 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language
        );
        v_result    xmltype;
    begin
        log_debug('GET_DRUG_RECS_BY_NAME_API', 'BEGIN for p_Drug_Name='
                                               || p_drug_name
                                               || ', p_Search_Mode='
                                               || p_search_mode
                                               || ', p_WHODD_Version='
                                               || p_whodd_version
                                               || ', p_Lang_Code='
                                               || p_lang_code);

        select
            xmlelement(
                "Grid",
                get_param_defs,
                xmlelement(
                    "Body",
                    xmlelement(
                        b,
                        get_drug_recs_by_name(
                            p_drug_name     => p_drug_name,
                            p_search_mode   => p_search_mode,
                            p_whodd_version => p_whodd_version,
                            p_lang_code     => v_lang_code
                        )
                    )
                )
            )
        into v_result
        from
            dual;

        log_debug('GET_DRUG_RECS_BY_NAME_API', 'END');
        return v_result;
    exception
        when others then
            log_error('GET_DRUG_RECS_BY_NAME_API',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_drug_recs_by_name_api;

   -- ****************************************************** SHARED API CODE  ******************************************************

   -- Principal version:  This is the single entry point from all of the real REST APIs.
    procedure api_process_request (
      -- In parameters
        p_xml_req_in        in clob,
        p_code_in           in varchar2,
        p_include_parent_in in number,
        p_selection_type_in in varchar2,
        p_drug_name_in      in varchar2,
        p_search_mode_in    in varchar2,
        p_whodd_version_in  in varchar2,
        p_lang_code_in      in varchar2,
        p_method_in         in varchar2,
      -- Out parameters
        p_ack_out           out clob,
        p_status_code_out   out number
    ) is
      -- This wrapper can do all of the [Upper] Trimming of input string parameters
        v_code           varchar2(500 char);
        v_include_parent number;
        v_selection_type varchar2(10 char);
        v_drug_name      varchar2(2000 char);
        v_search_mode    varchar2(10 char);
        v_lang_code      varchar2(500 char);
        v_whodd_version  varchar2(100 char);
        v_method         varchar2(200 char);
        v_req_xml        xmltype;
        v_ack            clob;
        v_sqlcode        number;
    begin
        log_debug('API_PROCESS_REQUEST', 'BEGIN p_Code_In='
                                         || p_code_in
                                         || ', p_Include_Parent_In='
                                         || p_include_parent_in
                                         || ', p_Selection_Type_In='
                                         || p_selection_type_in
                                         || ', p_Drug_Name_In='
                                         || p_drug_name_in
                                         || ', p_Search_Mode_In='
                                         || p_search_mode_in
                                         || ', p_WHODD_Version_In='
                                         || p_whodd_version_in
                                         || ', p_Lang_Code_In='
                                         || p_lang_code_in
                                         || ', p_Method_In='
                                         || p_method_in);

      -- Upper Trim input parameters
        v_code := upper(trim(p_code_in));
        v_include_parent := nvl(p_include_parent_in, 0);
        v_selection_type := upper(trim(p_selection_type_in));
        v_drug_name := upper(trim(p_drug_name_in));
        v_search_mode := upper(trim(p_search_mode_in));
        v_lang_code := nvl(
            upper(trim(p_lang_code_in)),
            k_default_language
        );
        v_whodd_version := trim(p_whodd_version_in);
        v_method := lower(trim(p_method_in));
        log_debug('API_PROCESS_REQUEST', 'BEGIN v_Code='
                                         || v_code
                                         || ', v_Include_Parent='
                                         || v_include_parent
                                         || ', v_Selection_Type='
                                         || v_selection_type
                                         || ', v_Drug_Name='
                                         || v_drug_name
                                         || ', v_Search_Mode='
                                         || v_search_mode
                                         || ', v_WHODD_Version='
                                         || v_whodd_version
                                         || ', v_Lang_Code='
                                         || v_lang_code
                                         || ', v_Method='
                                         || v_method);

      -- Check if XML provided
        if p_xml_req_in is not null then

         -- Capture the XML for debugging
            log_debug('API_PROCESS_REQUEST',
                      'POST XML Received p_XML_Req_In=' || to_char(p_xml_req_in));

         -- Parse XML
            v_req_xml := xmltype(p_xml_req_in);
            log_debug('API_PROCESS_REQUEST', 'POST XML Parsed OK.');

         -- If Code not explicitly passed; Extract the node ID (ATC Code) to get the children for, from the XML
            if v_code is null then
            -- Need SQL to use extract()
                select
                    to_char(extract(v_req_xml, '/Grid/Body/B/@id').getclobval())
                into v_code
                from
                    dual;

                log_debug('API_PROCESS_REQUEST', 'POST XML contains code: ' || v_code);
            end if;

        else
            log_debug('API_PROCESS_REQUEST', 'GET Request.  See BEGIN line for parameters.');
        end if;

        case v_method

         -- Fetch WHODD MPs by ATC (1st tab in WHODD Builder)
         -- Still used 2025-02-13 as GET+POST
            when 'treegriddata/fetchwhoddmpbyatc' then
            -- 1. Fetch ATC tree normal - child nodes on demand by code (DEFAULT SERVICE CALLED BY ATC GRID)
                log_debug('API_PROCESS_REQUEST', 'Scenario #1.  Calling GET_DRUGS_BY_ATC_API (Search ATC by code)...');
                v_ack := get_drugs_by_atc_api(
                    p_atc_code      => v_code,
                    p_atc_name      => null,
                    p_drug_name     => null,
                    p_search_mode   => null,
                    p_whodd_version => v_whodd_version,
                    p_lang_code     => v_lang_code
                ).getclobval();

                p_status_code_out := 200;
            when 'treegriddata/fetchwhoddmpbyatcname' then
            -- 2. Fetch ATC tree, searching ATCs by name (ORIGINAL behavior)
            -- Called for the bottom node in the ATC tree, when we try to fetch Drugs having a given name
                log_debug('API_PROCESS_REQUEST', 'Scenario #2.  Calling GET_DRUGS_BY_ATC_API (Search ATC by name)...');
                v_ack := get_drugs_by_atc_api(
                    p_atc_code      => null,
                    p_atc_name      => v_drug_name,
                    p_drug_name     => null,
                    p_search_mode   => v_search_mode,
                    p_whodd_version => v_whodd_version,
                    p_lang_code     => v_lang_code
                ).getclobval();

                p_status_code_out := 200;
            when 'treegriddata/fetchwhoddmpbyatcdrugname' then
            -- 3. Fetch ATC tree, searching Drugs under ATCs by name (NEW behavior)
                log_debug('API_PROCESS_REQUEST', 'Scenario #3.  Calling GET_DRUGS_BY_ATC_API (Search Drugs by name)...');
                v_ack := get_drugs_by_atc_api(
                    p_atc_code      => null,
                    p_atc_name      => null,
                    p_drug_name     => v_drug_name,
                    p_search_mode   => v_search_mode,
                    p_whodd_version => v_whodd_version,
                    p_lang_code     => v_lang_code
                ).getclobval();

                p_status_code_out := 200;

         -- Fetch Drug Collections (2nd tab in WHODD Builder)
         -- Still used 2025-02-13 as GET+POST
            when 'treegriddata/fetchwhoddmpbysdg' then
                log_debug('API_PROCESS_REQUEST', 'Scenario #4.  Calling GET_ITEM_DETAIL_API...');
                v_ack := get_item_detail_api(
                    p_code           => v_code,
                    p_include_parent => v_include_parent,
                    p_selection_type => null,
                    p_whodd_version  => v_whodd_version,
                    p_lang_code      => v_lang_code
                ).getclobval();

                p_status_code_out := 200;

         -- Fetch WHODD MPs by Name (3rd tab in WHODD Builder)
         -- Still used 2025-02-13 as GET
            when 'treegriddata/fetchwhoddmpbyname' then
                log_debug('API_PROCESS_REQUEST', 'Scenario #5.  Calling GET_DRUGS_BY_NAME_API...');
                v_ack := get_drug_recs_by_name_api(
                    p_drug_name     => v_drug_name,
                    p_search_mode   => v_search_mode,
                    p_whodd_version => v_whodd_version,
                    p_lang_code     => v_lang_code
                ).getclobval();

                p_status_code_out := 200;

         -- Fetch Selected Query recursively (1st + 3rd tab in WHODD Builder)
         -- Used by include/exclude pane
         -- Still used 2025-02-13 as GET+POST
         -- Seems to be used when the user clicks a node
            when 'treegriddata/fetchwhodddetail' then
                log_debug('API_PROCESS_REQUEST', 'Scenario #6.  Calling GET_ITEM_DETAIL_API...');
                v_ack := get_item_detail_api(
                    p_code           => v_code,
                    p_include_parent => v_include_parent,
                    p_selection_type => v_selection_type,
                    p_whodd_version  => v_whodd_version,
                    p_lang_code      => v_lang_code
                ).getclobval();

                p_status_code_out := 200;
            else
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => 'The API method invoked ('
                                 || p_method_in
                                 || ') is not recognized by TREEGRID_REFERENTIAL_API.  Cannot process the request.  Please report this to support@insife.com with details of your message.  We are sorry for any inconvenience caused.'
                );

                p_status_code_out := 400;
        end case;

      -- Request OK, Processed OK, but No Ack response was generated
        if
            ( p_status_code_out = 200 )
            and ( v_ack is null )
        then
            log_warn('API_PROCESS_REQUEST', 'Acknowledgement response was not produced!');
            p_status_code_out := 500;
            v_ack := halo_messaging.get_template_ack(
                p_status  => 'ERROR',
                p_code    => to_char(p_status_code_out),
                p_message => treegrid_referential_api.k_friendly_error_message
            );

        end if;

      -- Log XML Out?
        if k_debug_capture_xml_out then
            insert into gom_audit_clob (
                gom_audit_clob_id,
                field_label,
                field_value,
                update_user,
                update_time
            ) values ( gom_audit_clob_seq.nextval,
                       'TREEGRID_REFERENTIAL_API_result',
                       v_ack,
                       'HALO',
                       current_timestamp );

        end if;

      -- Return result
        p_ack_out := v_ack;
        log_debug('API_PROCESS_REQUEST',
                  'END.  Returned Ack of length='
                  || length(v_ack)
                  || ' Response: '
                  || substr(v_ack, 1, 1900));

    exception
        when others then
         -- Unhandled, unexpected exception!
            v_sqlcode := sqlcode;
            p_status_code_out := 500;
            log_error('API_PROCESS_REQUEST',
                      'Unhandled error: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            if treegrid_referential_api.k_debug_return_real_errors then
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => 'Unhandled error: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace()
                );
            else
                v_ack := halo_messaging.get_template_ack(
                    p_status  => 'ERROR',
                    p_code    => v_sqlcode,
                    p_message => treegrid_referential_api.k_friendly_error_message
                );
            end if;

            p_ack_out := v_ack;
    end api_process_request;

end treegrid_referential_api;
/

