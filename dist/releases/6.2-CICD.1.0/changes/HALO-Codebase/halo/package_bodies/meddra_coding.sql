-- liquibase formatted sql
-- changeset HALO:1764246264532 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\meddra_coding.sql
-- sqlcl_snapshot src/database/halo/package_bodies/meddra_coding.sql:null:23a0b65a0eb2b711b8b25d7d1d57d70149bcb5bc:create

create or replace package body halo.meddra_coding is
/******************************************************************************
   NAME:       MEDDRA_CODING
   PURPOSE:    Code MedDRA native terms in ICSRs.
   AUTHOR:     David Lomax, Peter Stroyer Pallesen
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.62       2025-10-04  lomaxd     36. HLP-15436: Fix use of LEAST/GREATEST to handle NULLs.
   3.61       2025-10-04  lomaxd     35. Added missing EXCEPTION handler for change in MEDDRA_LLT_CODE_MATCHES.
   3.6        2024-01-28  GK         34. HLP-11952: Conditioned MedDRA upversioning of the GOM_E2BR3_H_3_R table to only the case when the MedDRA version is empty
   3.5        2024-12-03  VK         33. HLP-11239: Fix performance issue with MEDDRA_LLT_CODE_MATCHES
   3.4        2024-12-03  VK         33. HLP-11240: translate Local term to english from the meddra dictionary if english field is blank
   3.3        2024-10-23  lomaxd     32. Added MEDDRA_PATH_MATCHES to validate combination of codes.
   3.2        2024-10-18  lomaxd     31. MedDRA local coding.
   3.1		  2024-09-12  CSP        30. HLP-9174/CUST-528: Backported configuration and logic for controlling the ALWAYS_SERIOUS_TERM.
   3.0		  2024-09-12  CSP        29. HLP-9174/CUST-520: Backported function GET_SKIP_UPDATE_MEDDRA_FOR_CLOSED_ICSR as well as calls to this function.
   2.9        2024-05-05  psp        26. HLP-8998 Updated get_llt_code to ignore non-current terms (we never auto-code against non-current)
   2.8        2024-03-05  Jaina      27. HLP-8243: Added switch to control auto-update of E_I_3_2F from always seriousness list (CODE_ICSR_EVENTS)
   2.71       2024-01-29  lomaxd     26. Use ESCAPE_REGEX_CHARS in REPLACE_SYNONYMS.
   2.7        2024-01-18  lomaxd     25. Performance fix for coding when Master_ID is NULL.
   2.6        2023-12-14  lomaxd     24. Compared against DKMA version, consolidated fixes and closed branch into this one.  (Keep this version).
   2.6        2023-12-05  psp        23. HLP-5962: Updated wrong reference in GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY (d_8_r_6b instead of d_8_r_7b)   
   2.43       2023-11-11  PSP        22. HLP-6299: Fixed typo in GOM_DEPRECATED_MEDDRA_LLT_RECODE.
   2.42       2023-11-04  PSP        21. HLP-6952: Added h.3.r + d.10.8.r.7 / d.8.r.7 sections to the MedDRA upversion + deprecation recoding logic.
   2.42       2023-11-02  PSP        20. HLP-6924: Added p_Master_ID parameter in GOM_DEPRECATED_MEDDRA_LLT_RECODE.
   2.41       2023-10-17  lomaxd     19. Added missing LAST_MODIFIED_DATE in new procedures, and reformatted!
   2.4        2023-04-09  PSP        18. HLP-6299: Updated GOM_DEPRECATED_MEDDRA_LLT_RECODE to flip all current codes to the latest dict. and GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY.
   2.3        2023-08-11  psp        17. HLP-6008: Added GOM_DEPRECATED_MEDDRA_LLT_RECODE.
   2.2        2023-07-27  lomaxd     16. HLP-5725: Swapped priority of MedDRA fields when coded, so as not to overwrite verbatim values.
   2.11       2023-05-27  lomaxd     15. HLP-4928: Populate E_I_3_2F (Other Medically Important Condition) with true when Serious Term is 1.
   2.1        2023-06-02  psp        14. HLP-5237: CODE_ICSR_EVENTS updated to use v_is_serious_term and v_is_alert_term out variable names  
   2.0        2023-05-27  lomaxd     13. Procedurised the MedDRA coding.  Added all other MedDRA sections coding procedures.
   1.82       2023-05-26  lomaxd     12. Added GET_LLT_NAME.
   1.81       2023-05-25  lomaxd     11. Never recode if there is already a code!
   1.8        2023-05-02  lomaxd     10. Use MedDRA synonyms.
   1.7        2023-03-24  lomaxd     9. Fixed to use Translation/Native language fields properly.  Added debugging and exception handling.
   1.6        2023-03-23  lomaxd     8. HLP-4357: Add MEDDRA_VERSION_OVERRIDE and set as result from coding.  Added GET_LLT_PREFERRED_PATH to populate other level fields.
   1.51       2023-03-08  lomaxd     7. HLP-4126: Fixed wrong field reference.  MedDRA version is E.i.2.1a, and MedDRA code should be E.i.2.1b.
   1.5        2023-02-20  lomaxd     6. Moved MedDRA term coding of Events into here from ICSR_CODING package
   1.4        2023-02-13  lomaxd     5. Added Create/Nullify/Denullify Synonym procedures by ID.
   1.3        2023-02-10  lomaxd     4. Added Create/Nullify/Denullify Synonym procedure.
   1.2        2023-02-02  lomaxd     3. Added fuzzy flag.
   1.1        2023-02-01  lomaxd     2. Added PT lookup, and combined LLT/PT lookup.
   1.0        2023-01-23  lomaxd     1. Created this package
******************************************************************************/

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

   -- From Specified language to Specified language
    function translate_text (
        p_text          in varchar2,
        p_lang_code_src in varchar2,
        p_lang_code_tgt in varchar2
    ) return varchar2 is

        v_text          varchar2(4000 char) := trim(p_text);
        v_lang_code_src varchar2(50 char) := lower(trim(p_lang_code_src));
        v_lang_code_tgt varchar2(50 char) := lower(nvl(
            trim(p_lang_code_tgt),
            k_default_language_code
        ));
        v_result        varchar2(4000 char);
    begin
        log_debug('TRANSLATE_TEXT', 'BEGIN for p_Text='
                                    || p_text
                                    || ', p_Lang_Code_Src='
                                    || p_lang_code_src
                                    || ', p_Lang_Code_Tgt='
                                    || p_lang_code_tgt);

        if k_translate_on_demand then
            v_result := gom_translate_js(
                inputtext     => v_text,
                p_source_lang => v_lang_code_src,
                p_target_lang => v_lang_code_tgt
            );

            v_result := trim(v_result);

         -- GOM_TRANSLATE_WS swallows exceptions but returns 'Unable to reach the REST endpoint' in case of any exception.
            if v_result = 'Unable to reach the REST endpoint' then
                log_error('TRANSLATE_TEXT', 'Error from web service');
                v_result := null;
            end if;

        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('TRANSLATE_TEXT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end translate_text;

   -- From Specified language, To English/Default language
    function translate_text (
        p_text          in varchar2,
        p_lang_code_src in varchar2
    ) return varchar2 is
    begin
        return translate_text(
            p_text          => p_text,
            p_lang_code_src => p_lang_code_src,
            p_lang_code_tgt => k_default_language_code
        );
    end translate_text;

   -- Unknown/Any language
    function translate_text (
        p_text in varchar2
    ) return varchar2 is
        v_text   varchar2(4000 char) := trim(p_text);
        v_result varchar2(4000 char);
    begin
        log_debug('TRANSLATE_TEXT', 'BEGIN for p_Text=' || p_text);
        if k_translate_on_demand then
            v_result := gom_translate_ws(inputtext => v_text);
            v_result := trim(v_result);

         -- GOM_TRANSLATE_WS swallows exceptions but returns 'Unable to reach the REST endpoint' in case of any exception.
            if v_result = 'Unable to reach the REST endpoint' then
                log_error('TRANSLATE_TEXT', 'Error from web service');
            end if;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('TRANSLATE_TEXT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end translate_text;

    function meddra_path_matches (
        p_soc_code  in number,
        p_hlgt_code in number,
        p_hlt_code  in number,
        p_pt_code   in number,
        p_llt_code  in number,
        p_version   in number,
        p_lang_code in varchar2
    ) return number is
        v_count number;
    begin
        if
            ( p_soc_code is null )
            and ( p_hlgt_code is null )
            and ( p_hlt_code is null )
            and ( p_pt_code is null )
            and ( p_llt_code is null )
        then
         -- Skip count, otherwise the system is slow!
            v_count := 0;
        else
         -- Perform count
            begin
                select /*+ FIRST_ROWS */
                    1
                into v_count
                from
                    meddra_full f
                where
                        f.soc_code = nvl(p_soc_code, f.soc_code)
                    and f.hlgt_code = nvl(p_hlgt_code, f.hlgt_code)
                    and f.hlt_code = nvl(p_hlt_code, f.hlt_code)
                    and f.pt_code = nvl(p_pt_code, f.pt_code)
                    and f.llt_code = nvl(p_llt_code, f.llt_code)
                    and f.meddra_version = nvl(p_version, f.meddra_version)
                    and f.language_code = nvl(p_lang_code, f.language_code)
                    and rownum = 1;   -- Real count not needed
            exception
                when no_data_found then
                    v_count := 0;
                when others then
                    log_error('MEDDRA_PATH_MATCHES',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end if;

      -- Log result for debugging
        if v_count > 0 then
            log_debug('MEDDRA_PATH_MATCHES',
                      'Result for p_SOC_Code='
                      || to_char(p_soc_code)
                      || ', p_HLGT_Code='
                      || to_char(p_hlgt_code)
                      || ', p_HLT_Code='
                      || to_char(p_hlt_code)
                      || ', p_PT_Code='
                      || to_char(p_pt_code)
                      || ', p_LLT_Code='
                      || to_char(p_llt_code)
                      || ', p_Version='
                      || to_char(p_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ': '
                      || to_char(v_count)
                      || ' matches found.');

        else
            log_debug('MEDDRA_PATH_MATCHES',
                      'Result for p_SOC_Code='
                      || to_char(p_soc_code)
                      || ', p_HLGT_Code='
                      || to_char(p_hlgt_code)
                      || ', p_HLT_Code='
                      || to_char(p_hlt_code)
                      || ', p_PT_Code='
                      || to_char(p_pt_code)
                      || ', p_LLT_Code='
                      || to_char(p_llt_code)
                      || ', p_Version='
                      || to_char(p_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ': NO matches found.');
        end if;

        return v_count;
    end meddra_path_matches;

    function meddra_llt_code_matches (
        p_llt_code in number,
        p_version  in number
    ) return number is
        v_count number;
    begin
      --Changed to direct match intead of count to increase performance
      -- DL: Fixed formatting, added missing exception handler
      -- DL: otherwise it would hang in case of NO_DATA_FOUND.
        if
            p_llt_code is not null
            and p_version is not null
        then
            begin
                select
                    1
                into v_count
                from
                    meddra_full f
                where
                        f.llt_code = nvl(p_llt_code, f.llt_code)
                    and f.meddra_version = nvl(p_version, f.meddra_version);

            exception
                when others then
                    v_count := 0;
            end;
        else
            v_count := 1;
        end if;

        return v_count;
    end meddra_llt_code_matches;

   -- *************************************************** MAIN CODE ***************************************************

    function replace_synonyms (
        p_term in varchar2,
        p_lang in varchar2
    ) return varchar2 is

        v_result    varchar2(2000 char) := upper(trim(p_term));
        v_lang_code varchar2(50 char) := upper(trim(p_lang));
    begin

      -- Replace all terms for which there is a synonym
        for c_syn in (
         -- Find Synonyms (substring) which are contained in the search term (superstring)
            select
                *
            from
                meddra_synonym s
            where
                    nvl(s.language_code, v_lang_code) = v_lang_code
                and regexp_like ( v_result,
                                  '(\W|^)'
                                  || halo_db_util.escape_regex_chars(p_expression => s.synonym_name) || '(\W|$)' )
                and s.synonym_name <> s.standard_name
                and s.nullified_date is null
            order by
                length(s.synonym_name) desc
        ) loop
         -- Go through the search term and replace this synonym (substring) with its target 
            v_result := regexp_replace(v_result,
                                       '(\W|^)('
                                       || halo_db_util.escape_regex_chars(c_syn.synonym_name)
                                       || ')(\W|$)',
                                       '\1'
                                       || c_syn.standard_name
                                       || '\3');
        end loop;

        v_result := regexp_replace(v_result, '\s+', ' ');
        v_result := trim(v_result);
        return v_result;
    end replace_synonyms;

    procedure get_llt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number,
        p_max_meddra_version   in number,
        p_lang_code            in varchar2,
        p_fuzzy_flag           in number,
        p_translate_flag       in number,
        p_similarity_threshold in number,
        p_llt_code_out         out number,
        p_llt_name_out         out varchar2,
        p_meddra_version_out   out number,
        p_lang_code_out        out varchar2
    ) is

        v_meddra_term          varchar2(2000 char) := upper(trim(p_term));
        v_lang_code            varchar2(2000 char) := upper(trim(p_lang_code));
        v_similarity_threshold number := nvl(p_similarity_threshold, k_default_similarity_threshold);
        v_best_llt_code        number;
        v_best_llt_name        varchar2(2000 char);
        v_best_lang_code       varchar2(2000 char);
        v_best_version         number;
        v_best_similarity      number := 0;
        v_result_llt_code      number;
        v_result_llt_name      varchar2(2000 char);
        v_result_lang_code     varchar2(2000 char);
        v_result_version       number;
        v_similarity           number;
    begin
        log_debug('GET_LLT_CODE',
                  'BEGIN for p_Term='
                  || p_term
                  || ', p_Min_MedDRA_Version='
                  || to_char(p_min_meddra_version)
                  || ', p_Max_MedDRA_Version='
                  || to_char(p_max_meddra_version)
                  || ', p_Lang_Code='
                  || p_lang_code
                  || ', p_Fuzzy_Flag='
                  || to_char(p_fuzzy_flag)
                  || ', p_Translate_Flag='
                  || to_char(p_translate_flag)
                  || ', p_Similarity_Threshold='
                  || to_char(p_similarity_threshold));

      -- Stage 1: Try name directly
        log_debug('GET_LLT_CODE',
                  'Stage #1/8 for p_Term='
                  || p_term
                  || ', p_Min_MedDRA_Version='
                  || to_char(p_min_meddra_version)
                  || ', p_Max_MedDRA_Version='
                  || to_char(p_max_meddra_version)
                  || ', p_Lang_Code='
                  || p_lang_code
                  || ', p_Fuzzy_Flag='
                  || to_char(p_fuzzy_flag)
                  || ', p_Translate_Flag='
                  || to_char(p_translate_flag)
                  || ', p_Similarity_Threshold='
                  || to_char(p_similarity_threshold));

        begin
            select
                src.llt_code,
                src.llt_name,
                src.language_code,
                src.meddra_version
            into
                v_result_llt_code,
                v_result_llt_name,
                v_result_lang_code,
                v_result_version
            from
                (
                    select
                        l.llt_code,
                        l.llt_name,
                        l.language_code,
                        l.meddra_version
                    from
                        meddra_low_level_term l
                    where
                            upper(l.llt_name) = v_meddra_term
                        and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                        )
                        and upper(l.language_code) = nvl(v_lang_code,
                                                         upper(l.language_code))
                        and nvl(l.llt_currency, 'Y') = 'Y'
                    order by
                        l.meddra_version desc,
                        decode(
                            upper(l.language_code),
                            v_lang_code,
                            1,
                            'EN',
                            2,
                            3
                        ),
                        l.llt_code
                ) src
            where
                rownum = 1;

            v_best_similarity := 1;
            v_similarity := 1;
            log_debug('GET_LLT_CODE', 'Exact match found for "'
                                      || v_meddra_term
                                      || '".');
        exception
            when no_data_found then
                log_warn('GET_LLT_CODE', 'No match found for "'
                                         || v_meddra_term
                                         || '".');
            when others then
            -- Log Error
                log_error('GET_LLT_CODE',
                          'Error searching for MedDRA LLT by name: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Stage 2: Try synonyms (misspellings)
      -- Replace synonyms in reported term
        if ( v_result_llt_code is null ) then
            v_meddra_term := replace_synonyms(v_meddra_term, v_lang_code);
            log_debug('GET_LLT_CODE',
                      'Stage #2/8 for v_MedDRA_Term='
                      || v_meddra_term
                      || ', p_Term='
                      || p_term
                      || ', p_Min_MedDRA_Version='
                      || to_char(p_min_meddra_version)
                      || ', p_Max_MedDRA_Version='
                      || to_char(p_max_meddra_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ', p_Fuzzy_Flag='
                      || to_char(p_fuzzy_flag)
                      || ', p_Translate_Flag='
                      || to_char(p_translate_flag)
                      || ', p_Similarity_Threshold='
                      || to_char(p_similarity_threshold));

         -- Try to search again using simplified version
            begin
                select
                    src.llt_code,
                    src.llt_name,
                    src.language_code,
                    src.meddra_version
                into
                    v_result_llt_code,
                    v_result_llt_name,
                    v_result_lang_code,
                    v_result_version
                from
                    (
                        select
                            l.llt_code,
                            l.llt_name,
                            l.language_code,
                            l.meddra_version
                        from
                            meddra_low_level_term l
                        where
                                nvl(l.llt_name_simplified,
                                    upper(l.llt_name)) = v_meddra_term
                            and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                            )
                            and upper(l.language_code) = nvl(v_lang_code,
                                                             upper(l.language_code))
                            and nvl(l.llt_currency, 'Y') = 'Y'
                        order by
                            l.meddra_version desc,
                            decode(
                                upper(l.language_code),
                                v_lang_code,
                                1,
                                'EN',
                                2,
                                3
                            ),
                            l.llt_code
                    ) src
                where
                    rownum = 1;

                v_best_similarity := 1;
                v_similarity := 1;
                log_debug('GET_LLT_CODE', 'Exact match found for "'
                                          || v_meddra_term
                                          || '".');
            exception
                when no_data_found then
                    log_warn('GET_LLT_CODE', 'No match found for "'
                                             || v_meddra_term
                                             || '".');
                when others then
               -- Log Error
                    log_error('GET_LLT_CODE',
                              'Error searching for MedDRA LLT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

        end if;

      -- Fallback methods - FUZZY MATCHING!
        if
            ( p_fuzzy_flag = 1 )
            and ( v_similarity_threshold < 1 )
            and ( v_result_llt_code is null )
        then

         -- Try name begins
            log_debug('GET_LLT_CODE',
                      'Stage #3/8 for v_MedDRA_Term='
                      || v_meddra_term
                      || ', p_Term='
                      || p_term
                      || ', p_Min_MedDRA_Version='
                      || to_char(p_min_meddra_version)
                      || ', p_Max_MedDRA_Version='
                      || to_char(p_max_meddra_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ', p_Fuzzy_Flag='
                      || to_char(p_fuzzy_flag)
                      || ', p_Translate_Flag='
                      || to_char(p_translate_flag)
                      || ', p_Similarity_Threshold='
                      || to_char(p_similarity_threshold));

            begin
                select
                    src.llt_code,
                    src.llt_name,
                    src.language_code,
                    src.meddra_version
                into
                    v_result_llt_code,
                    v_result_llt_name,
                    v_result_lang_code,
                    v_result_version
                from
                    (
                        select
                            l.llt_code,
                            l.llt_name,
                            l.language_code,
                            l.meddra_version
                        from
                            meddra_low_level_term l
                        where
                            nvl(l.llt_name_simplified,
                                upper(l.llt_name)) like v_meddra_term || '%'
                            and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                            )
                            and upper(l.language_code) = nvl(v_lang_code,
                                                             upper(l.language_code))
                            and nvl(l.llt_currency, 'Y') = 'Y'
                        order by
                            length(nvl(l.llt_name_simplified,
                                       upper(l.llt_name))),
                            l.meddra_version desc,
                            decode(
                                upper(l.language_code),
                                v_lang_code,
                                1,
                                'EN',
                                2,
                                3
                            ),
                            l.llt_code
                    ) src
                where
                    rownum = 1;

                v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_llt_name);
                log_debug('GET_LLT_CODE',
                          'Begins match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_llt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; LLT Code='
                          || to_char(v_result_llt_code));

                v_best_similarity := v_similarity;
                v_best_llt_code := v_result_llt_code;
                v_best_llt_name := v_result_llt_name;
                v_best_lang_code := v_result_lang_code;
                v_best_version := v_result_version;
            exception
                when no_data_found then
                    null;
                when others then
               -- Log Error
                    log_error('GET_LLT_CODE',
                              'Error searching for MedDRA LLT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Try name contains whole word (even if we already had a match)
            log_debug('GET_LLT_CODE',
                      'Stage #4/8 for v_MedDRA_Term='
                      || v_meddra_term
                      || ', p_Term='
                      || p_term
                      || ', p_Min_MedDRA_Version='
                      || to_char(p_min_meddra_version)
                      || ', p_Max_MedDRA_Version='
                      || to_char(p_max_meddra_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ', p_Fuzzy_Flag='
                      || to_char(p_fuzzy_flag)
                      || ', p_Translate_Flag='
                      || to_char(p_translate_flag)
                      || ', p_Similarity_Threshold='
                      || to_char(p_similarity_threshold));

            begin
                select
                    src.llt_code,
                    src.llt_name,
                    src.language_code,
                    src.meddra_version
                into
                    v_result_llt_code,
                    v_result_llt_name,
                    v_result_lang_code,
                    v_result_version
                from
                    (
                        select
                            l.llt_code,
                            l.llt_name,
                            l.language_code,
                            l.meddra_version
                        from
                            meddra_low_level_term l
                        where
                            ( 1 = 1 )
               --AND    REGEXP_LIKE(NVL(L.LLT_NAME_SIMPLIFIED, UPPER(L.LLT_NAME)), '(\W|^)' || v_MedDRA_Term || '(\W|$)')
                            and contains(l.llt_name_simplified, v_meddra_term) > 0
                            and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                            )
                            and upper(l.language_code) = nvl(v_lang_code,
                                                             upper(l.language_code))
                            and nvl(l.llt_currency, 'Y') = 'Y'
                        order by
                            length(nvl(l.llt_name_simplified,
                                       upper(l.llt_name))),
                            l.meddra_version desc,
                            decode(
                                upper(l.language_code),
                                v_lang_code,
                                1,
                                'EN',
                                2,
                                3
                            ),
                            l.llt_code
                    ) src
                where
                    rownum = 1;

                v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_llt_name);
                log_debug('GET_LLT_CODE',
                          'Contains match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_llt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; LLT Code='
                          || to_char(v_result_llt_code));

                if v_similarity > v_best_similarity then
                    v_best_similarity := v_similarity;
                    v_best_llt_code := v_result_llt_code;
                    v_best_llt_name := v_result_llt_name;
                    v_best_lang_code := v_result_lang_code;
                    v_best_version := v_result_version;
                end if;

            exception
                when no_data_found then
                    null;
                when others then
               -- Log Errors
                    log_error('GET_LLT_CODE',
                              'Error searching for MedDRA LLT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Try name similar (even if we already had a match)
            log_debug('GET_LLT_CODE',
                      'Stage #5/8 for v_MedDRA_Term='
                      || v_meddra_term
                      || ', p_Term='
                      || p_term
                      || ', p_Min_MedDRA_Version='
                      || to_char(p_min_meddra_version)
                      || ', p_Max_MedDRA_Version='
                      || to_char(p_max_meddra_version)
                      || ', p_Lang_Code='
                      || p_lang_code
                      || ', p_Fuzzy_Flag='
                      || to_char(p_fuzzy_flag)
                      || ', p_Translate_Flag='
                      || to_char(p_translate_flag)
                      || ', p_Similarity_Threshold='
                      || to_char(p_similarity_threshold));

            begin
                select
                    src2.llt_code,
                    src2.llt_name,
                    src2.language_code,
                    src2.meddra_version,
                    src2.similarity
                into
                    v_result_llt_code,
                    v_result_llt_name,
                    v_result_lang_code,
                    v_result_version,
                    v_similarity
                from
                    (
                        select
                            src.llt_code,
                            src.llt_name,
                            src.language_code,
                            src.meddra_version,
                            src.similarity,
                            row_number()
                            over(
                                order by
                                    src.similarity desc, src.pref_ver_lang
                            ) rn
                        from
                            (
                                select
                                    l.llt_code,
                                    l.llt_name,
                                    l.language_code,
                                    l.meddra_version,
                                    utl_match.edit_distance_similarity(
                                        nvl(l.llt_name_simplified,
                                            upper(l.llt_name)),
                                        v_meddra_term
                                    ) / 100 similarity,
                                    row_number()
                                    over(
                                        order by
                                            l.meddra_version desc,
                                            decode(
                                                upper(l.language_code),
                                                v_lang_code,
                                                1,
                                                'EN',
                                                2,
                                                3
                                            ),
                                            l.llt_code
                                    )       pref_ver_lang
                                from
                                    meddra_low_level_term l
                                where
                                    l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code,
                                                                     upper(l.language_code))
                                    and nvl(l.llt_currency, 'Y') = 'Y'
                  --AND    CONTAINS(L.LLT_NAME_SIMPLIFIED, v_MedDRA_Term) > 0
                                    and contains(l.llt_name_simplified, 'definescore(fuzzy({'
                                                                        || v_meddra_term
                                                                        || '}, 1, 9, weight),relevance)', 1) > 0
                            ) src
                    ) src2
                where
                    src2.rn = 1;

                log_debug('GET_LLT_CODE',
                          'Similar match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_llt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; LLT Code='
                          || to_char(v_result_llt_code));

                if v_similarity > v_best_similarity then
                    v_best_similarity := v_similarity;
                    v_best_llt_code := v_result_llt_code;
                    v_best_llt_name := v_result_llt_name;
                    v_best_lang_code := v_result_lang_code;
                    v_best_version := v_result_version;
                end if;

            exception
                when no_data_found then
                    null;
                when others then
               -- Log Errors
                    log_error('GET_LLT_CODE',
                              'Error searching for MedDRA LLT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Translate
            if ( p_translate_flag = 1 ) then

            -- Translate term.
                v_meddra_term := upper(trim(translate_text(
                    p_text          => v_meddra_term,
                    p_lang_code_src => v_lang_code
                )));

                if
                    ( v_meddra_term is not null )
                    and ( v_meddra_term <> 'Unable to reach the REST endpoint' )
                then

               -- Try Translated name begins
                    log_debug('GET_LLT_CODE',
                              'Stage #6/8 for v_MedDRA_Term='
                              || v_meddra_term
                              || ', p_Term='
                              || p_term
                              || ', p_Min_MedDRA_Version='
                              || to_char(p_min_meddra_version)
                              || ', p_Max_MedDRA_Version='
                              || to_char(p_max_meddra_version)
                              || ', p_Lang_Code='
                              || p_lang_code
                              || ', p_Fuzzy_Flag='
                              || to_char(p_fuzzy_flag)
                              || ', p_Translate_Flag='
                              || to_char(p_translate_flag)
                              || ', p_Similarity_Threshold='
                              || to_char(p_similarity_threshold));

                    begin
                        select
                            src.llt_code,
                            src.llt_name,
                            src.language_code,
                            src.meddra_version
                        into
                            v_result_llt_code,
                            v_result_llt_name,
                            v_result_lang_code,
                            v_result_version
                        from
                            (
                                select
                                    l.llt_code,
                                    l.llt_name,
                                    l.language_code,
                                    l.meddra_version
                                from
                                    meddra_low_level_term l
                                where
                                    nvl(l.llt_name_simplified,
                                        upper(l.llt_name)) like v_meddra_term || '%'
                                    and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code,
                                                                     upper(l.language_code))
                                    and nvl(l.llt_currency, 'Y') = 'Y'
                                order by
                                    length(nvl(l.llt_name_simplified,
                                               upper(l.llt_name))),
                                    l.meddra_version desc,
                                    decode(
                                        upper(l.language_code),
                                        v_lang_code,
                                        1,
                                        'EN',
                                        2,
                                        3
                                    ),
                                    l.llt_code
                            ) src
                        where
                            rownum = 1;

                        v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_llt_name);
                        log_debug('GET_LLT_CODE',
                                  'Translated begins match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_llt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; LLT Code='
                                  || to_char(v_result_llt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_llt_code := v_result_llt_code;
                            v_best_llt_name := v_result_llt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Error
                            log_error('GET_LLT_CODE',
                                      'Error searching for MedDRA LLT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

               -- Try Translated name contains whole word (even if we already had a match)
                    begin
                        log_debug('GET_LLT_CODE',
                                  'Stage #7/8 for v_MedDRA_Term='
                                  || v_meddra_term
                                  || ', p_Term='
                                  || p_term
                                  || ', p_Min_MedDRA_Version='
                                  || to_char(p_min_meddra_version)
                                  || ', p_Max_MedDRA_Version='
                                  || to_char(p_max_meddra_version)
                                  || ', p_Lang_Code='
                                  || p_lang_code
                                  || ', p_Fuzzy_Flag='
                                  || to_char(p_fuzzy_flag)
                                  || ', p_Translate_Flag='
                                  || to_char(p_translate_flag)
                                  || ', p_Similarity_Threshold='
                                  || to_char(p_similarity_threshold));

                        select
                            src.llt_code,
                            src.llt_name,
                            src.language_code,
                            src.meddra_version
                        into
                            v_result_llt_code,
                            v_result_llt_name,
                            v_result_lang_code,
                            v_result_version
                        from
                            (
                                select
                                    l.llt_code,
                                    l.llt_name,
                                    l.language_code,
                                    l.meddra_version
                                from
                                    meddra_low_level_term l
                                where
                                    ( 1 = 1 )
                     --AND    REGEXP_LIKE(NVL(L.LLT_NAME_SIMPLIFIED, UPPER(L.LLT_NAME)), '(\W|^)' || v_MedDRA_Term || '(\W|$)')
                                    and contains(l.llt_name_simplified, v_meddra_term) > 0
                                    and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code,
                                                                     upper(l.language_code))
                                    and nvl(l.llt_currency, 'Y') = 'Y'
                                order by
                                    length(nvl(l.llt_name_simplified,
                                               upper(l.llt_name))),
                                    l.meddra_version desc,
                                    decode(
                                        upper(l.language_code),
                                        v_lang_code,
                                        1,
                                        'EN',
                                        2,
                                        3
                                    ),
                                    l.llt_code
                            ) src
                        where
                            rownum = 1;

                        v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_llt_name);
                        log_debug('GET_LLT_CODE',
                                  'Translated contains match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_llt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; LLT Code='
                                  || to_char(v_result_llt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_llt_code := v_result_llt_code;
                            v_best_llt_name := v_result_llt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Errors
                            log_error('GET_LLT_CODE',
                                      'Error searching for MedDRA LLT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

               -- Try translated name similar (even if we already had a match)
                    begin
                        log_debug('GET_LLT_CODE',
                                  'Stage #8/8 for v_MedDRA_Term='
                                  || v_meddra_term
                                  || ', p_Term='
                                  || p_term
                                  || ', p_Min_MedDRA_Version='
                                  || to_char(p_min_meddra_version)
                                  || ', p_Max_MedDRA_Version='
                                  || to_char(p_max_meddra_version)
                                  || ', p_Lang_Code='
                                  || p_lang_code
                                  || ', p_Fuzzy_Flag='
                                  || to_char(p_fuzzy_flag)
                                  || ', p_Translate_Flag='
                                  || to_char(p_translate_flag)
                                  || ', p_Similarity_Threshold='
                                  || to_char(p_similarity_threshold));

                        select
                            src2.llt_code,
                            src2.llt_name,
                            src2.language_code,
                            src2.meddra_version,
                            src2.similarity
                        into
                            v_result_llt_code,
                            v_result_llt_name,
                            v_result_lang_code,
                            v_result_version,
                            v_similarity
                        from
                            (
                                select
                                    src.llt_code,
                                    src.llt_name,
                                    src.language_code,
                                    src.meddra_version,
                                    src.similarity,
                                    row_number()
                                    over(
                                        order by
                                            src.similarity desc, src.pref_ver_lang
                                    ) rn
                                from
                                    (
                                        select
                                            l.llt_code,
                                            l.llt_name,
                                            l.language_code,
                                            l.meddra_version,
                                            utl_match.edit_distance_similarity(
                                                nvl(l.llt_name_simplified,
                                                    upper(l.llt_name)),
                                                v_meddra_term
                                            ) / 100 similarity,
                                            row_number()
                                            over(
                                                order by
                                                    l.meddra_version desc,
                                                    decode(
                                                        upper(l.language_code),
                                                        v_lang_code,
                                                        1,
                                                        'EN',
                                                        2,
                                                        3
                                                    ),
                                                    l.llt_code
                                            )       pref_ver_lang
                                        from
                                            meddra_low_level_term l
                                        where
                                            l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                            , l.meddra_version)
                                            and upper(l.language_code) = nvl(v_lang_code,
                                                                             upper(l.language_code))
                                            and nvl(l.llt_currency, 'Y') = 'Y'
                        --AND    CONTAINS(L.LLT_NAME_SIMPLIFIED, v_MedDRA_Term) > 0
                                            and contains(l.llt_name_simplified, 'definescore(fuzzy({'
                                                                                || v_meddra_term
                                                                                || '}, 1, 9, weight),relevance)', 1) > 0
                                    ) src
                            ) src2
                        where
                            src2.rn = 1;

                        log_debug('GET_LLT_CODE',
                                  'Translated similar match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_llt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; LLT Code='
                                  || to_char(v_result_llt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_llt_code := v_result_llt_code;
                            v_best_llt_name := v_result_llt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Errors
                            log_error('GET_LLT_CODE',
                                      'Error searching for MedDRA LLT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

                end if;   -- Translated OK
            end if;  -- Translate?

         -- Check similarity meets threshold
            if
                ( v_best_llt_code is not null )
                and ( v_best_similarity >= v_similarity_threshold )
            then
            -- Keep the best result
                log_debug('GET_LLT_CODE',
                          'Fuzzy match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_best_llt_name
                          || '" having similarity '
                          || to_char(v_best_similarity)
                          || ' is at or above the threshold of '
                          || to_char(v_similarity_threshold)
                          || ' - returning positive result (LLT Code '
                          || to_char(v_best_llt_code)
                          || ')');

                v_result_llt_code := v_best_llt_code;
                v_result_llt_name := v_best_llt_name;
                v_result_lang_code := v_best_lang_code;
                v_result_version := v_best_version;
                v_similarity := v_best_similarity;
            else
            -- Keep the best result
                if ( v_best_llt_code is not null ) then
                    log_debug('GET_LLT_CODE',
                              'Fuzzy match of "'
                              || v_meddra_term
                              || '" with "'
                              || v_best_llt_name
                              || '" having similarity '
                              || to_char(v_best_similarity)
                              || ' is below the threshold of '
                              || to_char(v_similarity_threshold)
                              || ' - returning negative result.  (Best LLT Code '
                              || to_char(v_best_llt_code)
                              || ')');
                else
                    log_debug('GET_LLT_CODE', 'Fuzzy match of "'
                                              || v_meddra_term
                                              || '" yielded no matches for similarity comparison.');
                end if;

                v_result_llt_code := null;
                v_result_llt_name := null;
                v_result_lang_code := null;
                v_result_version := null;
                v_similarity := null;
            end if;

        end if;   -- Fuzzy?

      -- Return results
        p_llt_code_out := v_result_llt_code;
        p_llt_name_out := v_result_llt_name;
        p_meddra_version_out := v_result_version;
        p_lang_code_out := v_result_lang_code;
        log_debug('GET_LLT_CODE', 'END');
    exception
        when others then
         -- Log Error
            log_error('GET_LLT_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_llt_code;

   -- Wrapper without Similarity Threshold
    procedure get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_fuzzy_flag         in number,
        p_translate_flag     in number,
        p_llt_code_out       out number,
        p_llt_name_out       out varchar2,
        p_meddra_version_out out number,
        p_lang_code_out      out varchar2
    ) is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        p_llt_code_out := v_result_llt_code;
        p_llt_name_out := v_result_llt_name;
        p_meddra_version_out := v_result_meddra_version;
        p_lang_code_out := v_result_lang_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only
    function get_llt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number,
        p_max_meddra_version   in number,
        p_lang_code            in varchar2,
        p_fuzzy_flag           in number,
        p_translate_flag       in number,
        p_similarity_threshold in number
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => p_similarity_threshold,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only, without Similarity Threshold
    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_fuzzy_flag         in number,
        p_translate_flag     in number
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only, without Similarity Threshold + Translate flag
    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_fuzzy_flag         in number
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => 0,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only, without Similarity Threshold + Translate flag + Fuzzy Flag
    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => 0,
            p_translate_flag       => 0,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only, without Similarity Threshold + Translate flag + Fuzzy Flag + Lang Code
    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => 'EN',
            p_fuzzy_flag           => 0,
            p_translate_flag       => 0,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

   -- Wrapped function to return LLT Code only, without Similarity Threshold + Translate flag + Fuzzy Flag + Lang Code + MedDRA version
    function get_llt_code (
        p_term in varchar2
    ) return number is
        v_result_llt_code       number;
        v_result_llt_name       varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => null,
            p_max_meddra_version   => null,
            p_lang_code            => 'EN',
            p_fuzzy_flag           => 0,
            p_translate_flag       => 0,
            p_similarity_threshold => null,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_llt_code;
    end get_llt_code;

    procedure get_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number,
        p_max_meddra_version   in number,
        p_lang_code            in varchar2,
        p_fuzzy_flag           in number,
        p_translate_flag       in number,
        p_similarity_threshold in number,
        p_pt_code_out          out number,
        p_pt_name_out          out varchar2,
        p_meddra_version_out   out number,
        p_lang_code_out        out varchar2
    ) is

        v_meddra_term          varchar2(2000 char) := upper(trim(p_term));
        v_lang_code            varchar2(2000 char) := nvl(
            upper(trim(p_lang_code)),
            'EN'
        );
        v_similarity_threshold number := nvl(p_similarity_threshold, k_default_similarity_threshold);
        v_best_pt_code         number;
        v_best_pt_name         varchar2(2000 char);
        v_best_lang_code       varchar2(2000 char);
        v_best_version         number;
        v_best_similarity      number := 0;
        v_result_pt_code       number;
        v_result_pt_name       varchar2(2000 char);
        v_result_lang_code     varchar2(2000 char);
        v_result_version       number;
        v_similarity           number;
    begin
        log_debug('GET_PT_CODE', 'BEGIN');

      -- Try name directly
        begin
            select
                src.pt_code,
                src.pt_name,
                src.language_code,
                src.meddra_version
            into
                v_result_pt_code,
                v_result_pt_name,
                v_result_lang_code,
                v_result_version
            from
                (
                    select
                        l.pt_code,
                        l.pt_name,
                        l.language_code,
                        l.meddra_version
                    from
                        meddra_pref_term l
                    where
                            upper(l.pt_name) = v_meddra_term
                        and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                        )
                        and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                    order by
                        l.meddra_version desc,
                        decode(
                            upper(l.language_code),
                            v_lang_code,
                            1,
                            'EN',
                            2,
                            3
                        ),
                        l.pt_code
                ) src
            where
                rownum = 1;

            v_best_similarity := 1;
            v_similarity := 1;
            log_debug('GET_PT_CODE', 'Exact match found for "'
                                     || v_meddra_term
                                     || '".');
        exception
            when no_data_found then
                null;
            when others then
            -- Log Error
                log_error('GET_PT_CODE',
                          'Error searching for MedDRA PT by name: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Fallback methods - FUZZY MATCHING!
        if
            ( p_fuzzy_flag = 1 )
            and ( v_similarity_threshold < 1 )
            and ( v_result_pt_code is null )
        then
         -- Try name begins
            begin
                select
                    src.pt_code,
                    src.pt_name,
                    src.language_code,
                    src.meddra_version
                into
                    v_result_pt_code,
                    v_result_pt_name,
                    v_result_lang_code,
                    v_result_version
                from
                    (
                        select
                            l.pt_code,
                            l.pt_name,
                            l.language_code,
                            l.meddra_version
                        from
                            meddra_pref_term l
                        where
                            upper(l.pt_name) like v_meddra_term || '%'
                            and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                            )
                            and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                        order by
                            length(l.pt_name),
                            l.meddra_version desc,
                            decode(
                                upper(l.language_code),
                                v_lang_code,
                                1,
                                'EN',
                                2,
                                3
                            ),
                            l.pt_code
                    ) src
                where
                    rownum = 1;

                v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_pt_name);
                log_debug('GET_PT_CODE',
                          'Begins match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_pt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; PT Code='
                          || to_char(v_result_pt_code));

                v_best_similarity := v_similarity;
                v_best_pt_code := v_result_pt_code;
                v_best_pt_name := v_result_pt_name;
                v_best_lang_code := v_result_lang_code;
                v_best_version := v_result_version;
            exception
                when no_data_found then
                    null;
                when others then
               -- Log Error
                    log_error('GET_PT_CODE',
                              'Error searching for MedDRA PT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Try name contains whole word
            begin
                select
                    src.pt_code,
                    src.pt_name,
                    src.language_code,
                    src.meddra_version
                into
                    v_result_pt_code,
                    v_result_pt_name,
                    v_result_lang_code,
                    v_result_version
                from
                    (
                        select
                            l.pt_code,
                            l.pt_name,
                            l.language_code,
                            l.meddra_version
                        from
                            meddra_pref_term l
                        where
                            regexp_like ( upper(l.pt_name),
                                          '(\W|^)'
                                          || v_meddra_term || '(\W|$)' )
                            and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version, l.meddra_version
                            )
                            and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                        order by
                            length(l.pt_name),
                            l.meddra_version desc,
                            decode(
                                upper(l.language_code),
                                v_lang_code,
                                1,
                                'EN',
                                2,
                                3
                            ),
                            l.pt_code
                    ) src
                where
                    rownum = 1;

                v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_pt_name);
                log_debug('GET_PT_CODE',
                          'Contains match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_pt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; PT Code='
                          || to_char(v_result_pt_code));

                if v_similarity > v_best_similarity then
                    v_best_similarity := v_similarity;
                    v_best_pt_code := v_result_pt_code;
                    v_best_pt_name := v_result_pt_name;
                    v_best_lang_code := v_result_lang_code;
                    v_best_version := v_result_version;
                end if;

            exception
                when no_data_found then
                    null;
                when others then
               -- Log Errors
                    log_error('GET_PT_CODE',
                              'Error searching for MedDRA PT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Try name similar
            begin
                select
                    src2.pt_code,
                    src2.pt_name,
                    src2.language_code,
                    src2.meddra_version,
                    src2.similarity
                into
                    v_result_pt_code,
                    v_result_pt_name,
                    v_result_lang_code,
                    v_result_version,
                    v_similarity
                from
                    (
                        select
                            src.pt_code,
                            src.pt_name,
                            src.language_code,
                            src.meddra_version,
                            src.similarity,
                            row_number()
                            over(
                                order by
                                    src.similarity desc, src.pref_ver_lang
                            ) rn
                        from
                            (
                                select
                                    l.pt_code,
                                    l.pt_name,
                                    l.language_code,
                                    l.meddra_version,
                                    utl_match.edit_distance_similarity(
                                        upper(l.pt_name),
                                        v_meddra_term
                                    ) / 100 similarity,
                                    row_number()
                                    over(
                                        order by
                                            l.meddra_version desc,
                                            decode(
                                                upper(l.language_code),
                                                v_lang_code,
                                                1,
                                                'EN',
                                                2,
                                                3
                                            ),
                                            l.pt_code
                                    )       pref_ver_lang
                                from
                                    meddra_pref_term l
                                where
                                    l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                            ) src
                    ) src2
                where
                    src2.rn = 1;

                log_debug('GET_PT_CODE',
                          'Similar match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_result_pt_name
                          || '" having similarity '
                          || to_char(v_similarity)
                          || ' found; PT Code='
                          || to_char(v_result_pt_code));

                if v_similarity > v_best_similarity then
                    v_best_similarity := v_similarity;
                    v_best_pt_code := v_result_pt_code;
                    v_best_pt_name := v_result_pt_name;
                    v_best_lang_code := v_result_lang_code;
                    v_best_version := v_result_version;
                end if;

            exception
                when no_data_found then
                    null;
                when others then
               -- Log Errors
                    log_error('GET_PT_CODE',
                              'Error searching for MedDRA PT by name: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;

         -- Translate
            if p_translate_flag = 1 then

            -- Translate term.  GOM_TRANSLATE_WS swallows exceptions but returns 'Unable to reach the REST endpoint' in case of any exception.
                v_meddra_term := translate_text(
                    p_text          => v_meddra_term,
                    p_lang_code_src => v_lang_code
                );
                if
                    ( v_meddra_term is not null )
                    and ( v_meddra_term <> 'Unable to reach the REST endpoint' )
                then

               -- Try Translated name begins
                    begin
                        select
                            src.pt_code,
                            src.pt_name,
                            src.language_code,
                            src.meddra_version
                        into
                            v_result_pt_code,
                            v_result_pt_name,
                            v_result_lang_code,
                            v_result_version
                        from
                            (
                                select
                                    l.pt_code,
                                    l.pt_name,
                                    l.language_code,
                                    l.meddra_version
                                from
                                    meddra_pref_term l
                                where
                                    upper(l.pt_name) like v_meddra_term || '%'
                                    and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                                order by
                                    length(l.pt_name),
                                    l.meddra_version desc,
                                    decode(
                                        upper(l.language_code),
                                        v_lang_code,
                                        1,
                                        'EN',
                                        2,
                                        3
                                    ),
                                    l.pt_code
                            ) src
                        where
                            rownum = 1;

                        v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_pt_name);
                        log_debug('GET_PT_CODE',
                                  'Translated begins match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_pt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; PT Code='
                                  || to_char(v_result_pt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_pt_code := v_result_pt_code;
                            v_best_pt_name := v_result_pt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Error
                            log_error('GET_PT_CODE',
                                      'Error searching for MedDRA PT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

               -- Try Translated name contains whole word
                    begin
                        select
                            src.pt_code,
                            src.pt_name,
                            src.language_code,
                            src.meddra_version
                        into
                            v_result_pt_code,
                            v_result_pt_name,
                            v_result_lang_code,
                            v_result_version
                        from
                            (
                                select
                                    l.pt_code,
                                    l.pt_name,
                                    l.language_code,
                                    l.meddra_version
                                from
                                    meddra_pref_term l
                                where
                                    regexp_like ( upper(l.pt_name),
                                                  '(\W|^)'
                                                  || v_meddra_term || '(\W|$)' )
                                    and l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                    , l.meddra_version)
                                    and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                                order by
                                    length(l.pt_name),
                                    l.meddra_version desc,
                                    decode(
                                        upper(l.language_code),
                                        v_lang_code,
                                        1,
                                        'EN',
                                        2,
                                        3
                                    ),
                                    l.pt_code
                            ) src
                        where
                            rownum = 1;

                        v_similarity := halo_db_util.compare_strings_edit_distance(v_meddra_term, v_result_pt_name);
                        log_debug('GET_PT_CODE',
                                  'Translated contains match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_pt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; PT Code='
                                  || to_char(v_result_pt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_pt_code := v_result_pt_code;
                            v_best_pt_name := v_result_pt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Errors
                            log_error('GET_PT_CODE',
                                      'Error searching for MedDRA PT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

               -- Try translated name similar
                    begin
                        select
                            src2.pt_code,
                            src2.pt_name,
                            src2.language_code,
                            src2.meddra_version,
                            src2.similarity
                        into
                            v_result_pt_code,
                            v_result_pt_name,
                            v_result_lang_code,
                            v_result_version,
                            v_similarity
                        from
                            (
                                select
                                    src.pt_code,
                                    src.pt_name,
                                    src.language_code,
                                    src.meddra_version,
                                    src.similarity,
                                    row_number()
                                    over(
                                        order by
                                            src.similarity desc, src.pref_ver_lang
                                    ) rn
                                from
                                    (
                                        select
                                            l.pt_code,
                                            l.pt_name,
                                            l.language_code,
                                            l.meddra_version,
                                            utl_match.edit_distance_similarity(
                                                upper(l.pt_name),
                                                v_meddra_term
                                            ) / 100 similarity,
                                            row_number()
                                            over(
                                                order by
                                                    l.meddra_version desc,
                                                    decode(
                                                        upper(l.language_code),
                                                        v_lang_code,
                                                        1,
                                                        'EN',
                                                        2,
                                                        3
                                                    ),
                                                    l.pt_code
                                            )       pref_ver_lang
                                        from
                                            meddra_pref_term l
                                        where
                                            l.meddra_version between nvl(p_min_meddra_version, l.meddra_version) and nvl(p_max_meddra_version
                                            , l.meddra_version)
                                            and upper(l.language_code) = nvl(v_lang_code, l.language_code)
                                    ) src
                            ) src2
                        where
                            src2.rn = 1;

                        log_debug('GET_PT_CODE',
                                  'Translated similar match of "'
                                  || v_meddra_term
                                  || '" with "'
                                  || v_result_pt_name
                                  || '" having similarity '
                                  || to_char(v_similarity)
                                  || ' found; PT Code='
                                  || to_char(v_result_pt_code));

                        if v_similarity > v_best_similarity then
                            v_best_similarity := v_similarity;
                            v_best_pt_code := v_result_pt_code;
                            v_best_pt_name := v_result_pt_name;
                            v_best_lang_code := v_result_lang_code;
                            v_best_version := v_result_version;
                        end if;

                    exception
                        when no_data_found then
                            null;
                        when others then
                     -- Log Errors
                            log_error('GET_PT_CODE',
                                      'Error searching for MedDRA PT by name: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());
                    end;

                end if;

            end if;

         -- Check similarity meets threshold
            if
                ( v_best_pt_code is not null )
                and ( v_best_similarity >= v_similarity_threshold )
            then
            -- Keep the best result
                log_debug('GET_PT_CODE',
                          'Fuzzy match of "'
                          || v_meddra_term
                          || '" with "'
                          || v_best_pt_name
                          || '" having similarity '
                          || to_char(v_best_similarity)
                          || ' is at or above the threshold of '
                          || to_char(v_similarity_threshold)
                          || ' - returning positive result (PT Code '
                          || to_char(v_best_pt_code)
                          || ')');

                v_result_pt_code := v_best_pt_code;
                v_result_pt_name := v_best_pt_name;
                v_result_lang_code := v_best_lang_code;
                v_result_version := v_best_version;
                v_similarity := v_best_similarity;
            else
            -- Keep the best result
                if ( v_best_pt_code is not null ) then
                    log_debug('GET_PT_CODE',
                              'Fuzzy match of "'
                              || v_meddra_term
                              || '" with "'
                              || v_best_pt_name
                              || '" having similarity '
                              || to_char(v_best_similarity)
                              || ' is below the threshold of '
                              || to_char(v_similarity_threshold)
                              || ' - returning negative result.  (Best PT Code '
                              || to_char(v_best_pt_code)
                              || ')');
                else
                    log_debug('GET_PT_CODE', 'Fuzzy match of "'
                                             || v_meddra_term
                                             || '" yielded no matches for similarity comparison.');
                end if;

                v_result_pt_code := null;
                v_result_pt_name := null;
                v_result_lang_code := null;
                v_result_version := null;
                v_similarity := null;
            end if;

        end if;

      -- Return results
        p_pt_code_out := v_result_pt_code;
        p_pt_name_out := v_result_pt_name;
        p_meddra_version_out := v_result_version;
        p_lang_code_out := v_result_lang_code;
        log_debug('GET_PT_CODE', 'END');
    exception
        when others then
         -- Log Error
            log_error('GET_PT_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_pt_code;

   -- Wrapped function to return PT Code only
    function get_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number default null,
        p_max_meddra_version   in number default null,
        p_lang_code            in varchar2 default null,
        p_fuzzy_flag           in number,
        p_translate_flag       in number default null,
        p_similarity_threshold in number default null
    ) return number is
        v_result_pt_code        number;
        v_result_pt_name        varchar2(2000 char);
        v_result_meddra_version number;
        v_result_lang_code      varchar2(2000 char);
    begin
        get_pt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => p_similarity_threshold,
            p_pt_code_out          => v_result_pt_code,
            p_pt_name_out          => v_result_pt_name,
            p_meddra_version_out   => v_result_meddra_version,
            p_lang_code_out        => v_result_lang_code
        );

        return v_result_pt_code;
    end get_pt_code;

   -- Wrapped function to return PT Code only
    function get_llt_or_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number default null,
        p_max_meddra_version   in number default null,
        p_lang_code            in varchar2 default null,
        p_fuzzy_flag           in number,
        p_translate_flag       in number default null,
        p_similarity_threshold in number default null
    ) return number is

        v_result_llt_code           number;
        v_result_llt_name           varchar2(2000 char);
        v_result_llt_meddra_version number;
        v_result_llt_lang_code      varchar2(2000 char);
        v_result_pt_code            number;
        v_result_pt_name            varchar2(2000 char);
        v_result_pt_meddra_version  number;
        v_result_pt_lang_code       varchar2(2000 char);
    begin
        get_llt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => p_similarity_threshold,
            p_llt_code_out         => v_result_llt_code,
            p_llt_name_out         => v_result_llt_name,
            p_meddra_version_out   => v_result_llt_meddra_version,
            p_lang_code_out        => v_result_llt_lang_code
        );

        if v_result_llt_code is not null then
            return v_result_llt_code;
        end if;
        get_pt_code(
            p_term                 => p_term,
            p_min_meddra_version   => p_min_meddra_version,
            p_max_meddra_version   => p_max_meddra_version,
            p_lang_code            => p_lang_code,
            p_fuzzy_flag           => p_fuzzy_flag,
            p_translate_flag       => p_translate_flag,
            p_similarity_threshold => p_similarity_threshold,
            p_pt_code_out          => v_result_pt_code,
            p_pt_name_out          => v_result_pt_name,
            p_meddra_version_out   => v_result_pt_meddra_version,
            p_lang_code_out        => v_result_pt_lang_code
        );

        return v_result_pt_code;
    end get_llt_or_pt_code;

   -- Lookup LLT Name and return Name, Version and Language
    procedure get_llt_name (
        p_llt_code           in number,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_llt_name_out       out varchar2,
        p_meddra_version_out out number,
        p_lang_code_out      out varchar2
    ) is

        v_min_meddra_version number := nvl(p_min_meddra_version, 4);
        v_max_meddra_version number := nvl(p_max_meddra_version, 999);
        v_lang_code          varchar2(20 char) := nvl(
            upper(trim(p_lang_code)),
            k_default_language_code
        );
        v_result_llt_name    varchar2(2000 char);
        v_result_mv          number;
        v_result_lang_code   varchar2(50 char);
    begin
        log_debug('GET_LLT_NAME',
                  'BEGIN Looking up LLT Name for LLT Code='
                  || to_char(p_llt_code)
                  || ', Min Version='
                  || to_char(p_min_meddra_version)
                  || ', Max Version='
                  || to_char(p_max_meddra_version)
                  || ', p_Lang_Code='
                  || p_lang_code
                  || '...');

      -- Get name from the latest version within parameters
        select
            llt_name,
            meddra_version,
            language_code
        into
            v_result_llt_name,
            v_result_mv,
            v_result_lang_code
        from
            (
                select
                    llt.llt_name,
                    llt.meddra_version,
                    llt.language_code
                from
                    meddra_low_level_term llt
                where
                        llt.llt_code = p_llt_code
                    and llt.meddra_version between v_min_meddra_version and v_max_meddra_version
                order by
                    llt.meddra_version desc,
                    case
                            when llt.language_code = v_lang_code             then
                                '01'
                            when llt.language_code = k_default_language_code then
                                '02'
                            else
                                llt.language_code
                    end
            )
        where
            rownum = 1;

      -- Return results
        p_llt_name_out := v_result_llt_name;
        p_meddra_version_out := v_result_mv;
        p_lang_code_out := v_result_lang_code;
        log_debug('GET_LLT_NAME', 'END Resulting LLT Name='
                                  || v_result_llt_name
                                  || ', MedDRA Version='
                                  || v_result_mv
                                  || ', Language Code='
                                  || v_result_lang_code);

    exception
        when no_data_found then
            log_warn('GET_LLT_NAME', 'No LLT Term found for this LLT Code=' || p_llt_code);
        when others then
            log_error('GET_LLT_NAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_llt_name;

    function get_llt_name (
        p_llt_code           in number,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2
    ) return varchar2 is
        v_result_llt_name  varchar2(2000 char);
        v_result_mv        number;
        v_result_lang_code varchar2(20 char);
    begin
        get_llt_name(
            p_llt_code           => p_llt_code,
            p_min_meddra_version => p_min_meddra_version,
            p_max_meddra_version => p_max_meddra_version,
            p_lang_code          => p_lang_code,
            p_llt_name_out       => v_result_llt_name,
            p_meddra_version_out => v_result_mv,
            p_lang_code_out      => v_result_lang_code
        );

        return v_result_llt_name;
    end get_llt_name;

    procedure get_llt_preferred_path (
        p_llt_code       in number,
        p_meddra_version in number,
        p_lang_code      in varchar2,
        p_pt_code_out    out number,
        p_hlt_code_out   out number,
        p_hlgt_code_out  out number,
        p_soc_code_out   out number
    ) is
        v_pt_code   number;
        v_hlt_code  number;
        v_hlgt_code number;
        v_soc_code  number;
    begin
        log_debug('GET_LLT_PREFERRED_PATH',
                  'BEGIN p_LLT_Code='
                  || to_char(p_llt_code)
                  || ', p_MedDRA_Version='
                  || to_char(p_meddra_version)
                  || ', p_Lang_Code='
                  || p_lang_code);

      -- This might not work
        select
            m.pt_code,
            m.hlt_code,
            m.hlgt_code,
            m.soc_code
        into
            v_pt_code,
            v_hlt_code,
            v_hlgt_code,
            v_soc_code
        from
            (
                select
                    f.pt_code,
                    f.hlt_code,
                    f.hlgt_code,
                    f.soc_code
                from
                    meddra_full f
                where
                        f.llt_code = p_llt_code
                    and f.meddra_version >= p_meddra_version - 4
                order by
                    nvl(f.primary_soc_flag, 0) desc,  -- Really want Primary path
                    case
                        when f.meddra_version = p_meddra_version then
                                10000000000
                        else
                            f.meddra_version
                    end
                    desc,  -- Matching version, or latest version
                    case
                            when f.language_code = nvl(
                                upper(p_lang_code),
                                'EN'
                            )                      then
                                1
                            when f.language_code = 'EN' then
                                2
                            else
                                3
                    end   -- Language is irrelevant - this query is code-based
            ) m
        where
            rownum = 1;

      -- Return results
        log_debug('GET_LLT_PREFERRED_PATH',
                  'END Result: v_PT_Code='
                  || to_char(v_pt_code)
                  || ', v_HLT_Code='
                  || to_char(v_hlt_code)
                  || ',  v_HLGT_Code='
                  || to_char(v_hlgt_code)
                  || ',  v_SOC_Code='
                  || to_char(v_soc_code)
                  || ', p_Lang_Code='
                  || p_lang_code);

        p_pt_code_out := v_pt_code;
        p_hlt_code_out := v_hlt_code;
        p_hlgt_code_out := v_hlgt_code;
        p_soc_code_out := v_soc_code;
    exception
        when no_data_found then
            log_warn('GET_LLT_PREFERRED_PATH', 'No preferred path match found for this code!');
        when too_many_rows then
            log_warn('GET_LLT_PREFERRED_PATH', 'Too many rows found for the preferred path lookup for this code!');
        when others then
            log_error('GET_LLT_PREFERRED_PATH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_llt_preferred_path;

    procedure create_synonym (
        p_synonym      in varchar2,
        p_target_name  in varchar2,
        p_lang         in varchar2,
        p_owner_org_id in number,
        p_user         in varchar2
    ) is

        v_synonym_id  number;
        v_synonym     varchar2(2000 char) := upper(trim(p_synonym));
        v_target_name varchar2(2000 char) := upper(trim(p_target_name));
        v_lang        varchar2(2000 char) := upper(trim(p_lang));
        v_user        varchar2(2000 char) := trim(p_user);
        v_ts          timestamp := current_timestamp;
    begin
        log_debug('CREATE_SYNONYM', 'BEGIN p_Synonym='
                                    || p_synonym
                                    || ', p_Target_Name='
                                    || p_target_name
                                    || ', p_Lang='
                                    || p_lang
                                    || ', p_User='
                                    || p_user);

      -- Check inputs
        if
            ( v_synonym is not null )
            and ( v_target_name is not null )
            and ( v_lang is not null )
            and ( v_synonym <> v_target_name )
        then

         -- Nullify any conflicting synonyms
            update meddra_synonym tgt
            set
                tgt.nullified_date = v_ts,
                tgt.nullified_by = v_user
            where
                    tgt.synonym_name = v_synonym
                and tgt.nullified_date is null;

         -- Create/update Synonym
            v_synonym_id := seq_meddra_synonym_pk.nextval;
            insert into meddra_synonym tgt (
                tgt.meddra_synonym_id,
                tgt.language_code,
                tgt.synonym_name,
                tgt.standard_name,
                tgt.created_by,
                tgt.created_date,
                tgt.last_modified_date
            ) values ( v_synonym_id,
                       v_lang,
                       v_synonym,
                       v_target_name,
                       v_user,
                       v_ts,
                       v_ts );

            commit;
            event_management.meddra_synonym_created(
                p_synonym_id => v_synonym_id,
                p_user       => p_user
            );
        end if;

        log_debug('CREATE_SYNONYM', 'END');
    exception
        when others then
         -- Log Error
            log_error('CREATE_SYNONYM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_synonym;

    procedure nullify_synonym (
        p_meddra_synonym_id in number,
        p_user              in varchar2
    ) is
    begin
        log_debug('NULLIFY_SYNONYM', 'BEGIN p_MedDRA_Synonym_ID='
                                     || p_meddra_synonym_id
                                     || ', p_User='
                                     || p_user);
        update meddra_synonym tgt
        set
            tgt.nullified_date = current_timestamp,
            tgt.nullified_by = upper(trim(p_user))
        where
            meddra_synonym_id = p_meddra_synonym_id;

        commit;
        event_management.meddra_synonym_nullified(
            p_synonym_id => p_meddra_synonym_id,
            p_user       => p_user
        );
        log_debug('NULLIFY_SYNONYM', 'END');
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_SYNONYM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end nullify_synonym;

    procedure nullify_synonym (
        p_synonym in varchar2,
        p_lang    in varchar2,
        p_user    in varchar2
    ) is
    begin
        log_debug('NULLIFY_SYNONYM', 'BEGIN p_Synonym='
                                     || p_synonym
                                     || ', p_Lang='
                                     || p_lang
                                     || ', p_User='
                                     || p_user);

        update meddra_synonym tgt
        set
            tgt.nullified_date = current_timestamp,
            tgt.nullified_by = upper(trim(p_user))
        where
                upper(tgt.language_code) = upper(p_lang)
            and upper(tgt.synonym_name) = upper(p_synonym)
            and nullified_date is null;

        commit;

      --EVENT_MANAGEMENT.MEDDRA_SYNONYM_NULLIFIED (p_Synonym_ID => p_MedDRA_Synonym_ID, p_User => p_User);   -- TODO
        log_debug('NULLIFY_SYNONYM', 'END');
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_SYNONYM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end nullify_synonym;

    procedure denullify_synonym (
        p_meddra_synonym_id in number,
        p_user              in varchar2
    ) is
    begin
        log_debug('DENULLIFY_SYNONYM', 'BEGIN p_MedDRA_Synonym_ID='
                                       || p_meddra_synonym_id
                                       || ', p_User='
                                       || p_user);
        update meddra_synonym tgt
        set
            nullified_date = null
        where
            meddra_synonym_id = p_meddra_synonym_id;

        commit;
        event_management.meddra_synonym_denullified(
            p_synonym_id => p_meddra_synonym_id,
            p_user       => p_user
        );
        log_debug('DENULLIFY_SYNONYM', 'END');
    exception
        when others then
         -- Log Error
            log_error('DENULLIFY_SYNONYM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end denullify_synonym;

    procedure denullify_synonym (
        p_synonym in varchar2,
        p_lang    in varchar2,
        p_user    in varchar2
    ) is
    begin
        log_debug('DENULLIFY_SYNONYM', 'BEGIN p_Synonym='
                                       || p_synonym
                                       || ', p_Lang='
                                       || p_lang
                                       || ', p_User='
                                       || p_user);

        update meddra_synonym tgt
        set
            nullified_date = null
        where
                upper(tgt.language_code) = upper(p_lang)
            and upper(tgt.synonym_name) = upper(p_synonym)
            and nullified_date is not null;

        commit;

      --EVENT_MANAGEMENT.MEDDRA_SYNONYM_DENULLIFIED (p_Synonym_ID => p_MedDRA_Synonym_ID, p_User => p_User);   -- TODO
        log_debug('DENULLIFY_SYNONYM', 'END');
    exception
        when others then
         -- Log Error
            log_error('DENULLIFY_SYNONYM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end denullify_synonym;

    function is_alert_term (
        p_llt_code in number
    ) return number is
        v_master_id_mcat number;
        v_count          number;
    begin
        v_master_id_mcat := global_config.get_meddra_col_alert_master_id;
        if v_master_id_mcat is not null then
            select
                case
                    when count(1) > 0 then
                        1
                    else
                        0
                end result
            into v_count
            from
                     meddra_x_collection mc
                join gom_process_master gpm on mc.collection_id = gpm.master_id
                                               and mc.collection_revision = gpm.revision
                                               and gpm.current_revision = 1
                                               and nvl(gpm.master_deactivated, 0) = 0
            where
                    mc.collection_id = v_master_id_mcat
                and mc.meddra_llt_code = p_llt_code;

        end if;

        return v_count;
    end is_alert_term;

    function is_serious_term (
        p_llt_code in number
    ) return number is
        v_master_id_mcs number;
        v_count         number;
    begin
        v_master_id_mcs := global_config.get_meddra_col_serious_master_id;
        if v_master_id_mcs is not null then
            select
                case
                    when count(1) > 0 then
                        1
                    else
                        0
                end result
            into v_count
            from
                     meddra_x_collection mc
                join gom_process_master gpm on mc.collection_id = gpm.master_id
                                               and mc.collection_revision = gpm.revision
                                               and gpm.current_revision = 1
                                               and nvl(gpm.master_deactivated, 0) = 0
            where
                    mc.collection_id = v_master_id_mcs
                and mc.meddra_llt_code = p_llt_code;

        end if;

        return v_count;
    end is_serious_term;

   -- Code MedDRA terms - new generic version to be used for all MedDRA sections
    procedure code_meddra_term (
        p_original_english_text   in varchar2,
        p_native_text             in varchar2,
        p_lang                    in varchar2,
        p_translation             in varchar2,
        p_meddra_version          in number,
        p_llt_code                in number,
        p_min_meddra_version      in number,
        p_max_meddra_version      in number,
        p_fuzzy_match_enabled     in boolean,
        p_fuzzy_match_threshold   in number,
        p_native_text_out         out varchar2,
        p_lang_out                out varchar2,
        p_translation_out         out varchar2,
        p_meddra_version_out      out number,
        p_alert_term_out          out number,
        p_always_serious_term_out out number,
        p_llt_code_out            out number,
        p_pt_code_out             out number,
        p_hlt_code_out            out number,
        p_hlgt_code_out           out number,
        p_soc_code_out            out number
    ) is

      -- Inputs
        v_original_english_text varchar2(2000 char) := upper(trim(p_original_english_text));
        v_native_text           varchar2(2000 char) := upper(trim(p_native_text));
        v_lang                  varchar2(2000 char) := upper(trim(p_lang));
        v_translation           varchar2(2000 char) := upper(trim(p_translation));
        v_meddra_version        number := p_meddra_version;
        v_llt_code              number := p_llt_code;
        v_min_meddra_version    number := nvl(p_min_meddra_version, 4);
        v_max_meddra_version    number := p_max_meddra_version;
        v_fuzzy_match_enabled   number :=
            case
                when p_fuzzy_match_enabled = true then
                    1
                else
                    0
            end;
        v_fuzzy_match_threshold number := nvl(p_fuzzy_match_threshold, 1);

      -- Outputs
        v_native_text_out       varchar2(2000 char) := v_native_text;
        v_lang_out              varchar2(2000 char) := v_lang;
        v_translation_out       varchar2(2000 char) := v_translation;   -- HLP-11240: CHANGED
        v_meddra_version_out    number := v_meddra_version;
        v_llt_code_out          number := v_llt_code;
        v_pt_code_out           number;
        v_hlt_code_out          number;
        v_hlgt_code_out         number;
        v_soc_code_out          number;
        v_is_alert_term         number;
        v_is_serious_term       number;
    begin
        log_debug('CODE_MEDDRA_TERM',
                  'BEGIN Coding MedDRA: p_Native_Text='
                  || p_native_text
                  || ', p_Lang='
                  || p_lang
                  || ', p_Translation='
                  || p_translation
                  || ', p_MedDRA_Version='
                  || to_char(p_meddra_version)
                  || ', p_LLT_Code='
                  || to_char(p_llt_code)
                  || ', p_Min_MedDRA_Version='
                  || to_char(p_min_meddra_version)
                  || ', p_Max_MedDRA_Version='
                  || to_char(p_max_meddra_version)
                  || ', p_Fuzzy_Match_Enabled='
                  ||
            case p_fuzzy_match_enabled
                when true then
                    'TRUE'
                else
                    'FALSE'
            end
                  || ', p_Fuzzy_Match_Threshold='
                  || to_char(p_fuzzy_match_threshold)
                  || '...');

      -- E.i.1.1a = E_I_1_1A = Reaction Text in Native lang
      -- E.i.1.1b = E_I_1_1B = Language
      -- E.i.1.2  = E_I_1_2  = Reaction Text from Translation
      -- E.i.2.1a = E_I_2_1A = MedDRA Version
      -- E.i.2.1b = E_I_2_1B = MedDRA LLT Code

      -- Validate existing LLT Code:  If code is invalid and we have text to go on
        if
            ( meddra_llt_code_matches(
                p_llt_code => v_llt_code,
                p_version  => v_meddra_version
            ) = 0 )
            and ( ( v_translation is not null )
            or ( v_native_text is not null ) )
        then
         -- Pretend we dont have a code
            v_llt_code_out := null;
        end if;

      -- Skip translation where Native reaction text is in English
        if
            ( v_translation is null )
            and ( v_native_text is not null )
            and ( v_lang = 'EN' )
        then
            log_debug('CODE_MEDDRA_TERM', 'Copying English reaction texts from Native text to Translated text field because Language is English!'
            );
            v_translation_out := v_native_text;
        end if;

      -- Don't recode (text to code) if we already have a code!  (Agreed with Peter, because the code may be provided in the case.)
        if v_llt_code_out is null then

         -- If Translation Text (e.g. E.i.1.2) is missing but Native Text is present - try to translate it
            if
                ( v_translation_out is null )
                and ( v_native_text is not null )
            then
                log_debug('CODE_MEDDRA_TERM', 'Translating text ('
                                              || v_native_text
                                              || ') from native language ('
                                              || v_lang
                                              || ')...');

                v_translation_out := translate_text(
                    p_text          => v_native_text,
                    p_lang_code_src => v_lang
                );
                log_info('CODE_MEDDRA_TERM', 'Translating text ('
                                             || v_native_text
                                             || ') from native language ('
                                             || v_lang
                                             || ')...   ...result: '
                                             || v_translation_out);

            end if;

         -- 1st Try original English against MedDRA english
            if
                ( v_llt_code_out is null )
                and ( v_original_english_text is not null )
            then
                log_debug('CODE_MEDDRA_TERM', 'Stage #1/5: Coding original English text ('
                                              || v_original_english_text
                                              || ')...');
                get_llt_code(
                    p_term                 => v_original_english_text,
                    p_min_meddra_version   => v_min_meddra_version,
                    p_max_meddra_version   => v_max_meddra_version,
                    p_lang_code            => 'EN',
                    p_fuzzy_flag           => v_fuzzy_match_enabled,
                    p_translate_flag       => 0,
                    p_similarity_threshold => v_fuzzy_match_threshold,
                    p_llt_code_out         => v_llt_code_out,
                    p_llt_name_out         => v_native_text_out,
                    p_meddra_version_out   => v_meddra_version_out,
                    p_lang_code_out        => v_lang_out
                );

                log_info('CODE_MEDDRA_TERM', 'Stage #1/5: Coding original English text ('
                                             || v_original_english_text
                                             || ')...   ...result: '
                                             || v_llt_code_out);
            end if;

         -- 2nd Try native English against MedDRA english
            if
                ( v_llt_code_out is null )
                and ( v_native_text is not null )
                and ( v_lang = 'EN' )
            then
                log_debug('CODE_MEDDRA_TERM', 'Stage #2/5: Coding native text ('
                                              || v_native_text
                                              || '), where reported Language is English...');
                get_llt_code(
                    p_term                 => v_native_text,
                    p_min_meddra_version   => v_min_meddra_version,
                    p_max_meddra_version   => v_max_meddra_version,
                    p_lang_code            => 'EN',
                    p_fuzzy_flag           => v_fuzzy_match_enabled,
                    p_translate_flag       => 0,
                    p_similarity_threshold => v_fuzzy_match_threshold,
                    p_llt_code_out         => v_llt_code_out,
                    p_llt_name_out         => v_native_text_out,
                    p_meddra_version_out   => v_meddra_version_out,
                    p_lang_code_out        => v_lang_out
                );

                log_info('CODE_MEDDRA_TERM', 'Stage #2/5: Coding native text ('
                                             || v_native_text
                                             || '), where reported Language is English...   ...result: '
                                             || v_llt_code_out);
            end if;

         -- 3rd Try Native Lang Text (e.g. E.i.1.1a) in conjunction with Language Code (e.g. E.i.1.1b) against MedDRA in that language
            if
                ( v_llt_code_out is null )
                and ( v_native_text is not null )
                and ( v_lang is not null )
                and ( v_lang <> 'EN' )
            then
                log_debug('CODE_MEDDRA_TERM',
                          'Stage #3/5: Coding native text ('
                          || v_native_text
                          || '), where reported Language is '
                          || nvl(v_lang, 'unknown')
                          || '...');

                get_llt_code(
                    p_term                 => v_native_text,
                    p_min_meddra_version   => v_min_meddra_version,
                    p_max_meddra_version   => v_max_meddra_version,
                    p_lang_code            => v_lang,
                    p_fuzzy_flag           => v_fuzzy_match_enabled,
                    p_translate_flag       => 0,
                    p_similarity_threshold => v_fuzzy_match_threshold,
                    p_llt_code_out         => v_llt_code_out,
                    p_llt_name_out         => v_native_text_out,
                    p_meddra_version_out   => v_meddra_version_out,
                    p_lang_code_out        => v_lang_out
                );

                log_info('CODE_MEDDRA_TERM',
                         'Stage #3/5: Coding native text ('
                         || v_native_text
                         || '), where reported Language is '
                         || nvl(v_lang, 'unknown')
                         || '...   ...result: '
                         || v_llt_code_out);

            end if;

         -- 4th Try English Translation Text (e.g. E.i.1.2) if present against MedDRA english
            if
                ( v_llt_code_out is null )
                and ( v_translation_out is not null )
            then
                log_debug('CODE_MEDDRA_TERM', 'Stage #4/5: Coding translated text ('
                                              || v_translation_out
                                              || '), against English...');
                get_llt_code(
                    p_term                 => v_translation_out,
                    p_min_meddra_version   => v_min_meddra_version,
                    p_max_meddra_version   => v_max_meddra_version,
                    p_lang_code            => 'EN',
                    p_fuzzy_flag           => v_fuzzy_match_enabled,
                    p_translate_flag       => 0,
                    p_similarity_threshold => v_fuzzy_match_threshold,
                    p_llt_code_out         => v_llt_code_out,
                    p_llt_name_out         => v_translation_out,
                    p_meddra_version_out   => v_meddra_version_out,
                    p_lang_code_out        => v_lang_out
                );

                log_info('CODE_MEDDRA_TERM', 'Stage #4/5: Coding translated text ('
                                             || v_translation_out
                                             || '), against English...   ...result: '
                                             || v_llt_code_out);
            end if;

         -- 5th Try Native Lang Text (e.g. E.i.1.1a) with unknown language against MedDRA in any language
            if
                ( v_llt_code_out is null )
                and ( v_native_text is not null )
                and ( v_lang is null )
            then
                log_debug('CODE_MEDDRA_TERM', 'Stage #5/5: Coding native text ('
                                              || v_translation_out
                                              || '), against any language...');
                get_llt_code(
                    p_term                 => v_native_text,
                    p_min_meddra_version   => v_min_meddra_version,
                    p_max_meddra_version   => v_max_meddra_version,
                    p_lang_code            => null,
                    p_fuzzy_flag           => v_fuzzy_match_enabled,
                    p_translate_flag       => 0,
                    p_similarity_threshold => v_fuzzy_match_threshold,
                    p_llt_code_out         => v_llt_code_out,
                    p_llt_name_out         => v_native_text_out,
                    p_meddra_version_out   => v_meddra_version_out,
                    p_lang_code_out        => v_lang_out
                );

                log_info('CODE_MEDDRA_TERM', 'Stage #5/5: Coding native text ('
                                             || v_translation_out
                                             || '), against any language...   ...result: '
                                             || v_llt_code_out);
            end if;

        else
            log_info('CODE_MEDDRA_TERM', 'Coding skipped because code already provided: ' || v_llt_code_out);
        end if;

      -- If now coded...
        if v_llt_code_out is not null then

         -- Get the other level codes for the full Primary path
            get_llt_preferred_path(
                p_llt_code       => v_llt_code_out,
                p_meddra_version => v_meddra_version_out,
                p_lang_code      => v_lang_out,
                p_pt_code_out    => v_pt_code_out,
                p_hlt_code_out   => v_hlt_code_out,
                p_hlgt_code_out  => v_hlgt_code_out,
                p_soc_code_out   => v_soc_code_out
            );

         -- Populate the text from the code, if absent
            if ( v_translation_out is null ) then

            -- Get text for the code
                get_llt_name(
                    p_llt_code           => v_llt_code_out,
                    p_min_meddra_version => v_meddra_version,
                    p_max_meddra_version => v_meddra_version,
                    p_lang_code          => coalesce(v_lang, v_lang_out, 'EN'),
                    p_llt_name_out       => v_translation_out,
                    p_meddra_version_out => v_meddra_version_out,
                    p_lang_code_out      => v_lang_out
                );

            end if;

        else

         -- Clear the other codes if LLT_CODE is NULL
            v_meddra_version_out := null;
            v_pt_code_out := null;
            v_hlt_code_out := null;
            v_hlgt_code_out := null;
            v_soc_code_out := null;
        end if;

      -- Log result
        if v_llt_code_out is not null then
            log_info('CODE_MEDDRA_TERM',
                     'MedDRA Term coded!  Result: LLT_NAME="'
                     || v_translation_out
                     || '", LLT_CODE='
                     || to_char(v_llt_code_out)
                     || ', PT_CODE='
                     || to_char(v_pt_code_out)
                     || ', HLT_CODE='
                     || to_char(v_hlt_code_out)
                     || ', HLGT_CODE='
                     || to_char(p_hlgt_code_out)
                     || ', SOC_CODE='
                     || to_char(v_soc_code_out)
                     || ', MedDRA Version='
                     || to_char(v_meddra_version_out)
                     || ', Lang Code='
                     || v_lang_out);
        else
            log_info('CODE_MEDDRA_TERM',
                     'Could not code MedDRA Term p_Original_English_Text="'
                     || p_original_english_text
                     || '", p_Native_Text="'
                     || p_native_text
                     || '", p_Translation="'
                     || p_translation
                     || '", MedDRA Version='
                     || to_char(p_meddra_version)
                     || ', p_Lang='
                     || p_lang);
        end if;

      -- Get Alert/Serious term flags
        v_is_alert_term := is_alert_term(p_llt_code => v_llt_code_out);
        v_is_serious_term := is_serious_term(p_llt_code => v_llt_code_out);

      -- Return the out parameters
        p_native_text_out := v_native_text_out;
        p_lang_out := v_lang_out;
        p_translation_out := v_translation_out;
        p_meddra_version_out := v_meddra_version_out;
        p_alert_term_out := v_is_alert_term;
        p_always_serious_term_out := v_is_serious_term;
        p_llt_code_out := v_llt_code_out;
        p_pt_code_out := v_pt_code_out;
        p_hlt_code_out := v_hlt_code_out;
        p_hlgt_code_out := v_hlgt_code_out;
        p_soc_code_out := v_soc_code_out;
    exception
        when others then
         -- Log Error
            log_error('CODE_MEDDRA_TERM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_meddra_term;

   -- Code ICSR Events section
    procedure code_icsr_events (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv              number;
        v_result_llt_code        number;
        v_result_translation     varchar2(4000 char);
        v_result_native_txt      varchar2(4000 char);
        v_result_mv              number;
        v_result_lang            varchar2(10 char);
        v_result_pt_code         number;
        v_result_hlt_code        number;
        v_result_hlgt_code       number;
        v_result_soc_code        number;
        v_is_alert_term          number;
        v_is_serious_term        number;
        v_meddra_codes_matches   number;
        l_autoupdateotherserious varchar2(10) := nvl(
            gom_get_common_profile_value(
                parameter => 'Event coding',
                key       => 'Auto-update other seriousness flag from MedDRA',
                flip      => 0
            ),
            1
        );
    begin
        log_debug('CODE_ICSR_EVENTS',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Events section
      -- E.i.1.1a = E_I_1_1A = Reaction Text in Native lang
      -- E.i.1.1b = E_I_1_1B = Language
      -- E.i.1.2  = E_I_1_2  = Reaction Text from Translation
      -- E.i.2.1a = E_I_2_1A = MedDRA Version
      -- E.i.2.1b = E_I_2_1B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                                     as term_english,         -- Original English Text
                src.e_i_1_1a                                                             as term_native,   -- Reaction Text in native language
                src.e_i_2_1b                                                             as llt_code,
                src.e_i_2_1b_pt_code                                                     as pt_code,
                src.e_i_2_1b_hlt_code                                                    as hlt_code,
                src.e_i_2_1b_hlgt_code                                                   as hlgt_code,
                src.e_i_2_1b_soc_code                                                    as soc_code,
                src.e_i_1_2                                                              as term_translated,    -- Reaction Text Translation
                coalesce(src.e_i_1_1b, gpm.local_language_code, k_default_language_code) as language,      -- Language code/name
                nvl(src.meddra_version_override,
                    halo_db_util.get_number(src.e_i_2_1a))                               as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    nvl(src.meddra_version_override,
                        halo_db_util.get_number(src.e_i_2_1a)),
                    v_system_mv - 4
                )                                                                        as mv_min,
                nvl(
                    nvl(
                        halo_db_util.get_number(src.e_i_2_1a),
                        src.meddra_version_override
                    ),
                    v_system_mv
                )                                                                        as mv_max
            from
                     gom_e2br3_e src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_e tgt
                set
               --TGT.E_I_1_1A            = NVL(TGT.E_I_1_1A, v_result_native_txt),   -- Causes "lock-in"
                    tgt.e_i_1_1b = nvl(tgt.e_i_1_1b, v_result_lang),
                    tgt.e_i_1_2 = nvl(tgt.e_i_1_2, v_result_translation),   -- Translation OK, but causes "lock-in"
                    tgt.e_i_2_1a = nvl(tgt.e_i_2_1a, v_result_mv),
                    tgt.e_i_2_1b = nvl(tgt.e_i_2_1b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.e_i_2_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.e_i_2_1b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.e_i_2_1b_pt_code)
                        end,
                    tgt.e_i_2_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.e_i_2_1b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.e_i_2_1b_hlt_code)
                        end,
                    tgt.e_i_2_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.e_i_2_1b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.e_i_2_1b_hlgt_code)
                        end,
                    tgt.e_i_2_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.e_i_2_1b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.e_i_2_1b_soc_code)
                        end,
                    tgt.alert_term = nvl(v_is_alert_term, tgt.alert_term),
                    tgt.always_serious_term = nvl(v_is_serious_term, tgt.always_serious_term),
                    tgt.e_i_3_2f =
                        case
                            when v_is_serious_term = 1
                                 and l_autoupdateotherserious = '1' then
                                'true'
                            else
                                tgt.e_i_3_2f
                        end,   -- Other Medically Important Condition
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_EVENTS',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        commit;
    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_EVENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_events;

   -- Deprecated
    procedure code_icsr_events (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_events(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_events;

   -- Code ICSR Patient Medical History section (D.7.1.r)
    procedure code_icsr_patmh (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(2000 char);
        v_result_native_txt    varchar2(2000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PATMH',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Patient Medical History section (D.7.1.r)
      -- D.7.1.r.1a = D_7_1_R_1A = MedDRA Version
      -- D.7.1.r.1b = D_7_1_R_1B = MedDRA LLT Code      
      --            = D_7_1_R_1_LOCAL = Reaction Text in Native lang
      --            = D_7_1_R_LOCALLANG = Language

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                                              as term_english,                 -- Original English Text
                null                                                                              as term_translated,              -- Reaction Text from Translation
                src.d_7_1_r_5_local                                                               as term_native,   -- Reaction Text in native language
                src.d_7_1_r_1b                                                                    as llt_code,
                src.d_7_1_r_1b_pt_code                                                            as pt_code,
                src.d_7_1_r_1b_hlt_code                                                           as hlt_code,
                src.d_7_1_r_1b_hlgt_code                                                          as hlgt_code,
                src.d_7_1_r_1b_soc_code                                                           as soc_code,
                coalesce(src.d_7_1_r_locallang, gpm.local_language_code, k_default_language_code) as language,      -- Language code/name
                halo_db_util.get_number(src.d_7_1_r_1a)                                           as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_7_1_r_1a),
                    v_system_mv - 4
                )                                                                                 as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_7_1_r_1a),
                    v_system_mv
                )                                                                                 as mv_max
            from
                     gom_e2br3_d_7_1_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_7_1_r tgt
                set
                    tgt.d_7_1_r_1a = nvl(tgt.d_7_1_r_1a, v_result_mv),
                    tgt.d_7_1_r_1b = nvl(tgt.d_7_1_r_1b, v_result_llt_code),
               --TGT.D_7_1_R_5_LOCAL      = NVL(TGT.D_7_1_R_5_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.d_7_1_r_locallang = nvl(tgt.d_7_1_r_locallang, v_result_lang),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_7_1_r_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_7_1_r_1b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_7_1_r_1b_pt_code)
                        end,
                    tgt.d_7_1_r_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_7_1_r_1b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_7_1_r_1b_hlt_code)
                        end,
                    tgt.d_7_1_r_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_7_1_r_1b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_7_1_r_1b_hlgt_code)
                        end,
                    tgt.d_7_1_r_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_7_1_r_1b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_7_1_r_1b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PATMH',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PATMH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_patmh;

   -- Deprecated
    procedure code_icsr_patmh (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_patmh(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_patmh;

   -- Code Patient Past Drug History --> Indication (D.8.r.6b)
    procedure code_icsr_ptpd_ind (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PTPD_IND',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Patient Past Drug History --> Indication (D.8.r.6b)
      -- D.8.R.6a = D_8_R_6A = MedDRA Version
      -- D.8.R.6b = D_8_R_6B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,      -- Original English Text
                null                                                       as term_translated,   -- Reaction Text from Translation
                null                                                       as term_native,       -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table.
                halo_db_util.get_number(src.d_8_r_6a)                      as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_8_r_6a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_8_r_6a),
                    v_system_mv
                )                                                          as mv_max,
                src.d_8_r_6b                                               as llt_code,
                src.d_8_r_6b_pt_code                                       as pt_code,
                src.d_8_r_6b_hlt_code                                      as hlt_code,
                src.d_8_r_6b_hlgt_code                                     as hlgt_code,
                src.d_8_r_6b_soc_code                                      as soc_code
            from
                     gom_e2br3_d_8_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_8_r tgt
                set
                    tgt.d_8_r_6a = nvl(tgt.d_8_r_6a, v_result_mv),
                    tgt.d_8_r_6b = nvl(tgt.d_8_r_6b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_8_r_6b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_8_r_6b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_8_r_6b_pt_code)
                        end,
                    tgt.d_8_r_6b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_8_r_6b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_8_r_6b_hlt_code)
                        end,
                    tgt.d_8_r_6b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_8_r_6b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_8_r_6b_hlgt_code)
                        end,
                    tgt.d_8_r_6b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_8_r_6b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_8_r_6b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PTPD_IND',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PTPD_IND',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_ptpd_ind;

   -- Deprecated
    procedure code_icsr_ptpd_ind (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_ptpd_ind(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_ptpd_ind;

   -- Code Patient Past Drug History --> Reaction (D.8.r.7b)
    procedure code_icsr_ptpd_reac (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PTPD_REAC',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Patient Past Drug History --> Reaction (D.8.r.7b)
      -- D.8.R.7a = D_8_R_7A = MedDRA Version
      -- D.8.R.7b = D_8_R_7B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,      -- Original English Text
                null                                                       as term_translated,   -- Reaction Text from Translation
                null                                                       as term_native,       -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table.
                halo_db_util.get_number(src.d_8_r_7a)                      as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_8_r_7a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_8_r_7a),
                    v_system_mv
                )                                                          as mv_max,
                src.d_8_r_7b                                               as llt_code,
                src.d_8_r_7b_pt_code                                       as pt_code,
                src.d_8_r_7b_hlt_code                                      as hlt_code,
                src.d_8_r_7b_hlgt_code                                     as hlgt_code,
                src.d_8_r_7b_soc_code                                      as soc_code
            from
                     gom_e2br3_d_8_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_8_r tgt
                set
                    tgt.d_8_r_7a = nvl(tgt.d_8_r_7a, v_result_mv),
                    tgt.d_8_r_7b = nvl(tgt.d_8_r_7b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_8_r_7b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_8_r_7b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_8_r_7b_pt_code)
                        end,
                    tgt.d_8_r_7b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_8_r_7b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_8_r_7b_hlt_code)
                        end,
                    tgt.d_8_r_7b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_8_r_7b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_8_r_7b_hlgt_code)
                        end,
                    tgt.d_8_r_7b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_8_r_7b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_8_r_7b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PTPD_REAC',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PTPD_REAC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_ptpd_reac;

   -- Deprecated
    procedure code_icsr_ptpd_reac (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_ptpd_reac(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_ptpd_reac;

   -- Code Reported Cause(s) of death (D.9.2.r.1b)
    procedure code_icsr_rcod (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_RCOD',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));
      -- Reported Cause(s) of death (D.9.2.r.1b)
      -- D.9.2.r.1a = D_9_2_R_1A        = MedDRA Version
      -- D.9.2.r.1b = D_9_2_R_1B        = MedDRA LLT Code      
      -- D.9.2.r.2  = D_9_2_R_2         = Original English Text
      --            = D_9_2_R_2_LOCAL   = Reaction Text in Native lang
      --            = D_9_2_R_LOCALLANG = Language

      -- Process Events
        for c_rec in (
            select
                src.id,
                src.d_9_2_r_2                                                                     as term_english,        -- Original English Text
                null                                                                              as term_translated,              -- Reaction Text from Translation
                src.d_9_2_r_2_local                                                               as term_native,   -- Reaction Text in native language
                coalesce(src.d_9_2_r_locallang, gpm.local_language_code, k_default_language_code) as language,      -- Language code/name
                halo_db_util.get_number(src.d_9_2_r_1a)                                           as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_9_2_r_1a),
                    v_system_mv - 4
                )                                                                                 as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_9_2_r_1a),
                    v_system_mv
                )                                                                                 as mv_max,
                src.d_9_2_r_1b                                                                    as llt_code,
                src.d_9_2_r_1b_pt_code                                                            as pt_code,
                src.d_9_2_r_1b_hlt_code                                                           as hlt_code,
                src.d_9_2_r_1b_hlgt_code                                                          as hlgt_code,
                src.d_9_2_r_1b_soc_code                                                           as soc_code
            from
                     gom_e2br3_d_9_2_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_9_2_r tgt
                set
                    tgt.d_9_2_r_1a = nvl(tgt.d_9_2_r_1a, v_result_mv),
                    tgt.d_9_2_r_1b = nvl(tgt.d_9_2_r_1b, v_result_llt_code),
               --TGT.D_9_2_R_2             = NVL(TGT.D_9_2_R_2, v_result_translation),   -- Causes "lock-in"
               --TGT.D_9_2_R_2_LOCAL       = NVL(TGT.D_9_2_R_2_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.d_9_2_r_locallang = nvl(tgt.d_9_2_r_locallang, v_result_lang),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_9_2_r_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                nvl(tgt.d_9_2_r_1b_pt_code, v_result_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_9_2_r_1b_pt_code)
                        end,
                    tgt.d_9_2_r_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                nvl(tgt.d_9_2_r_1b_hlt_code, v_result_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_9_2_r_1b_hlt_code)
                        end,
                    tgt.d_9_2_r_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                nvl(tgt.d_9_2_r_1b_hlgt_code, v_result_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_9_2_r_1b_hlgt_code)
                        end,
                    tgt.d_9_2_r_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                nvl(tgt.d_9_2_r_1b_soc_code, v_result_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_9_2_r_1b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_RCOD',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_RCOD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_rcod;

   -- Code Autopsy Determined Cause(s) of death (D.9.4.r.1b)
    procedure code_icsr_adcod (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_ADCOD',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Autopsy Determined Cause(s) of death (D.9.4.r.1b)
      -- D.9.4.r.1a = D_9_4_R_1A = MedDRA Version
      -- D.9.4.r.1b = D_9_4_R_1B = MedDRA LLT Code      
      -- D.9.4.r.2  = D_9_4_R_2  = Reaction free Text (English)
      --            = D_9_4_R_2_LOCAL = Reaction Text in Native lang
      --            = D_9_4_R_LOCALLANG = Language

      -- Process Events
        for c_rec in (
            select
                src.id,
                src.d_9_4_r_1b                                                                    as llt_code,
                src.d_9_4_r_1b_pt_code                                                            as pt_code,
                src.d_9_4_r_1b_hlt_code                                                           as hlt_code,
                src.d_9_4_r_1b_hlgt_code                                                          as hlgt_code,
                src.d_9_4_r_1b_soc_code                                                           as soc_code,
                src.d_9_4_r_2                                                                     as term_english,        -- Original English Text
                null                                                                              as term_translated,              -- Reaction Text from Translation
                src.d_9_4_r_2_local                                                               as term_native,   -- Reaction Text in native language
                coalesce(src.d_9_4_r_locallang, gpm.local_language_code, k_default_language_code) as language,      -- Language code/name
                halo_db_util.get_number(src.d_9_4_r_1a)                                           as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_9_4_r_1a),
                    v_system_mv - 4
                )                                                                                 as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_9_4_r_1a),
                    v_system_mv
                )                                                                                 as mv_max
            from
                     gom_e2br3_d_9_4_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_9_4_r tgt
                set
                    tgt.d_9_4_r_1a = nvl(tgt.d_9_4_r_1a, v_result_mv),
                    tgt.d_9_4_r_1b = nvl(tgt.d_9_4_r_1b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_9_4_r_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_9_4_r_1b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_9_4_r_1b_pt_code)
                        end,
                    tgt.d_9_4_r_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_9_4_r_1b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_9_4_r_1b_hlt_code)
                        end,
                    tgt.d_9_4_r_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_9_4_r_1b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_9_4_r_1b_hlgt_code)
                        end,
                    tgt.d_9_4_r_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_9_4_r_1b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_9_4_r_1b_soc_code)
                        end,
               --TGT.D_9_4_R_2            = NVL(TGT.D_9_4_R_2, v_result_translation),        -- Causes "lock-in"
               --TGT.D_9_4_R_2_LOCAL      = NVL(TGT.D_9_4_R_2_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.d_9_4_r_locallang = nvl(tgt.d_9_4_r_locallang, v_result_lang),
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_ADCOD',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_ADCOD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_adcod;

   -- Code Parent Medical History --> Structured Information of Parent (D.10.7.1.r.1b)
    procedure code_icsr_parmh (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PARMH',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Parent Medical History --> Structured Information of Parent (D.10.7.1.r.1b)
      -- D.10.7.1.r.1a = D_10_7_1_R_1A = MedDRA Version
      -- D.10.7.1.r.1b = D_10_7_1_R_1B = MedDRA LLT Code      
      --               = D_10_7_1_R_5_LOCAL = Reaction Text in Native lang

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,                    -- Original English Text
                null                                                       as term_translated,                 -- Reaction Text from Translation
                src.d_10_7_1_r_5_local                                     as term_native,   -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No Language Code on table.
                halo_db_util.get_number(src.d_10_7_1_r_1a)                 as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_10_7_1_r_1a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_10_7_1_r_1a),
                    v_system_mv
                )                                                          as mv_max,
                src.d_10_7_1_r_1b                                          as llt_code,
                src.d_10_7_1_r_1b_pt_code                                  as pt_code,
                src.d_10_7_1_r_1b_hlt_code                                 as hlt_code,
                src.d_10_7_1_r_1b_hlgt_code                                as hlgt_code,
                src.d_10_7_1_r_1b_soc_code                                 as soc_code
            from
                     gom_e2br3_d_10_7_1_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_10_7_1_r tgt
                set
               --TGT.D_10_7_1_R_5_LOCAL      = NVL(TGT.D_10_7_1_R_5_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.d_10_7_1_r_1a = nvl(tgt.d_10_7_1_r_1a, v_result_mv),
                    tgt.d_10_7_1_r_1b = nvl(tgt.d_10_7_1_r_1b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_10_7_1_r_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_10_7_1_r_1b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_10_7_1_r_1b_pt_code)
                        end,
                    tgt.d_10_7_1_r_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_10_7_1_r_1b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_10_7_1_r_1b_hlt_code)
                        end,
                    tgt.d_10_7_1_r_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_10_7_1_r_1b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_10_7_1_r_1b_hlgt_code)
                        end,
                    tgt.d_10_7_1_r_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_10_7_1_r_1b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_10_7_1_r_1b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PARMH',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PARMH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_parmh;

   -- Deprecated
    procedure code_icsr_parmh (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_parmh(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_parmh;

   -- Code Parent Past Drug History --> Indication (D.10.8.r.6b)
    procedure code_icsr_prpd_ind (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PRPD_IND',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Parent Past Drug History --> Indication (D.10.8.r.6b)
      -- D.10.8.r.6a = D_10_8_R_6A = MedDRA Version
      -- D.10.8.r.6b = D_10_8_R_6B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,      -- Original English Text
                null                                                       as term_translated,   -- Reaction Text from Translation
                null                                                       as term_native,       -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table
                halo_db_util.get_number(src.d_10_8_r_6a)                   as mv,   -- MedDRA version
                src.d_10_8_r_6b                                            as llt_code,
                src.d_10_8_r_6b_pt_code                                    as pt_code,
                src.d_10_8_r_6b_hlt_code                                   as hlt_code,
                src.d_10_8_r_6b_hlgt_code                                  as hlgt_code,
                src.d_10_8_r_6b_soc_code                                   as soc_code,
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_10_8_r_6a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_10_8_r_6a),
                    v_system_mv
                )                                                          as mv_max
            from
                     gom_e2br3_d_10_8_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_10_8_r tgt
                set
                    tgt.d_10_8_r_6a = nvl(tgt.d_10_8_r_6a, v_result_mv),
                    tgt.d_10_8_r_6b = nvl(tgt.d_10_8_r_6b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_10_8_r_6b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_10_8_r_6b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_10_8_r_6b_pt_code)
                        end,
                    tgt.d_10_8_r_6b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_10_8_r_6b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_10_8_r_6b_hlt_code)
                        end,
                    tgt.d_10_8_r_6b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_10_8_r_6b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_10_8_r_6b_hlgt_code)
                        end,
                    tgt.d_10_8_r_6b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_10_8_r_6b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_10_8_r_6b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PRPD_IND',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PRPD_IND',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_prpd_ind;

   -- Deprecated
    procedure code_icsr_prpd_ind (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_prpd_ind(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_prpd_ind;

   -- Code Parent Past Drug History --> Reaction (D.10.8.r.7b)
    procedure code_icsr_prpd_reac (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_PRPD_REAC',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Parent Past Drug History --> Reaction (D.10.8.r.7b)
      -- D.10.8.r.7a = D_10_8_R_7A = MedDRA Version
      -- D.10.8.r.7b = D_10_8_R_7B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,      -- Original English Text
                null                                                       as term_translated,   -- Reaction Text from Translation
                null                                                       as term_native,       -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table
                halo_db_util.get_number(src.d_10_8_r_7a)                   as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.d_10_8_r_7a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.d_10_8_r_7a),
                    v_system_mv
                )                                                          as mv_max,
                src.d_10_8_r_7b                                            as llt_code,   -- Code
                src.d_10_8_r_7b_pt_code                                    as pt_code,
                src.d_10_8_r_7b_hlt_code                                   as hlt_code,
                src.d_10_8_r_7b_hlgt_code                                  as hlgt_code,
                src.d_10_8_r_7b_soc_code                                   as soc_code
            from
                     gom_e2br3_d_10_8_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_d_10_8_r tgt
                set
                    tgt.d_10_8_r_7a = nvl(tgt.d_10_8_r_7a, v_result_mv),
                    tgt.d_10_8_r_7b = nvl(tgt.d_10_8_r_7b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.d_10_8_r_7b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.d_10_8_r_7b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.d_10_8_r_7b_pt_code)
                        end,
                    tgt.d_10_8_r_7b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.d_10_8_r_7b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.d_10_8_r_7b_hlt_code)
                        end,
                    tgt.d_10_8_r_7b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.d_10_8_r_7b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.d_10_8_r_7b_hlgt_code)
                        end,
                    tgt.d_10_8_r_7b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.d_10_8_r_7b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.d_10_8_r_7b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_PRPD_IND',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_PRPD_REAC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_prpd_reac;

   -- Deprecated
    procedure code_icsr_prpd_reac (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_prpd_reac(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_prpd_reac;

   -- Code Test Name (F.r.2.2b)
    procedure code_icsr_test (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_TEST',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Test Name (F.r.2.2b)
      -- F.r.2.1  = F_R_2_1       = Reaction Text from Translation
      --          = F_R_2_1_LOCAL = Reaction Text in Native lang
      -- F.r.2.2a = F_R_2_2A      = MedDRA Version
      -- F.r.2.2b = F_R_2_2B      = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                src.f_r_2_1                                                as term_english,        -- Original English Text
                null                                                       as term_translated,            -- Reaction Text from Translation
                src.f_r_2_1_local                                          as term_native,   -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table
                halo_db_util.get_number(src.f_r_2_2a)                      as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.f_r_2_2a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.f_r_2_2a),
                    v_system_mv
                )                                                          as mv_max,
                src.f_r_2_2b                                               as llt_code,
                src.f_r_2_2b_pt_code                                       as pt_code,
                src.f_r_2_2b_hlt_code                                      as hlt_code,
                src.f_r_2_2b_hlgt_code                                     as hlgt_code,
                src.f_r_2_2b_soc_code                                      as soc_code
            from
                     gom_e2br3_f_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_f_r tgt
                set
               --TGT.F_R_2_1             = NVL(TGT.F_R_2_1, v_result_translation),        -- Causes "lock-in"
               --TGT.F_R_2_1_LOCAL       = NVL(TGT.F_R_2_1_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.f_r_2_2a = nvl(tgt.f_r_2_2a, v_result_mv),
                    tgt.f_r_2_2b = nvl(tgt.f_r_2_2b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.f_r_2_2b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.f_r_2_2b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.f_r_2_2b_pt_code)
                        end,
                    tgt.f_r_2_2b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.f_r_2_2b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.f_r_2_2b_hlt_code)
                        end,
                    tgt.f_r_2_2b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.f_r_2_2b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.f_r_2_2b_hlgt_code)
                        end,
                    tgt.f_r_2_2b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.f_r_2_2b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.f_r_2_2b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_TEST',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_TEST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_test;

   -- Deprecated
    procedure code_icsr_test (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_test(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_test;

   -- Code Indication(s) for use in case (G.k.7.r.2b)
    procedure code_icsr_indications (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_INDICATIONS',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Indication(s) for use in case (G.k.7.r.2b)
      -- G.k.7.r.1     = G_K_7_R_1 = Indication free text English
      -- G.k.7.r.1 LOC = G_K_7_R_1_LOCAL = Indication Text in native language
      -- G.k.7.r.2a    = G_K_7_R_2A = MedDRA Version
      -- G.k.7.r.2b    = G_K_7_R_2B = MedDRA LLT Code

      -- Process Events
        for c_rec in (
            select
                src.id,
                src.g_k_7_r_1                                              as term_english,        -- Original English Text
                null                                                       as term_translated,              -- Text from Translation
                src.g_k_7_r_1_local                                        as term_native,   -- Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table
                halo_db_util.get_number(src.g_k_7_r_2a)                    as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.g_k_7_r_2a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.g_k_7_r_2a),
                    v_system_mv
                )                                                          as mv_max,
                src.g_k_7_r_2b                                             as llt_code,
                src.g_k_7_r_2b_pt_code                                     as pt_code,
                src.g_k_7_r_2b_hlt_code                                    as hlt_code,
                src.g_k_7_r_2b_hlgt_code                                   as hlgt_code,
                src.g_k_7_r_2b_soc_code                                    as soc_code
            from
                     gom_e2br3_g_k_7_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_g_k_7_r tgt
                set
               --TGT.G_K_7_R_1             = NVL(TGT.G_K_7_R_1, v_result_translation),        -- Causes "lock-in"
               --TGT.G_K_7_R_1_LOCAL       = NVL(TGT.G_K_7_R_1_LOCAL, v_result_native_txt),   -- Causes "lock-in"
                    tgt.g_k_7_r_2a = nvl(tgt.g_k_7_r_2a, v_result_mv),
                    tgt.g_k_7_r_2b = nvl(v_result_llt_code, tgt.g_k_7_r_2b),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.g_k_7_r_2b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.g_k_7_r_2b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.g_k_7_r_2b_pt_code)
                        end,
                    tgt.g_k_7_r_2b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.g_k_7_r_2b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.g_k_7_r_2b_hlt_code)
                        end,
                    tgt.g_k_7_r_2b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.g_k_7_r_2b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.g_k_7_r_2b_hlgt_code)
                        end,
                    tgt.g_k_7_r_2b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.g_k_7_r_2b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.g_k_7_r_2b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_INDICATIONS',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_INDICATIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_indications;

   -- Deprecated
    procedure code_icsr_indications (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_indications(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_indications;

   -- Code Case Summary --> Sender's Diagnosis (H.3.r.1b)
    procedure code_icsr_sender_diag (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) is

        v_system_mv            number;
        v_result_llt_code      number;
        v_result_translation   varchar2(4000 char);
        v_result_native_txt    varchar2(4000 char);
        v_result_mv            number;
        v_result_lang          varchar2(10 char);
        v_result_pt_code       number;
        v_result_hlt_code      number;
        v_result_hlgt_code     number;
        v_result_soc_code      number;
        v_is_alert_term        number;
        v_is_serious_term      number;
        v_meddra_codes_matches number;
    begin
        log_debug('CODE_ICSR_SENDER_DIAG',
                  'BEGIN for p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision)
                  || ', p_ID='
                  || to_char(p_id));

      -- Case Summary --> Sender's Diagnosis (H.3.r.1b)
      -- H.3.r.1a = H_3_R_1A = MedDRA Version
      -- H.3.r.1b = H_3_R_1B = MedDRA LLT Code      

      -- Process Events
        for c_rec in (
            select
                src.id,
                null                                                       as term_english,      -- Original English Text
                null                                                       as term_translated,   -- Reaction Text from Translation
                null                                                       as term_native,       -- Reaction Text in native language
                coalesce(gpm.local_language_code, k_default_language_code) as language,      -- Language code/name.  No language code on table
                halo_db_util.get_number(src.h_3_r_1a)                      as mv,   -- MedDRA version
                halo_db_util.least_number_ignore_null(
                    halo_db_util.get_number(src.h_3_r_1a),
                    v_system_mv - 4
                )                                                          as mv_min,
                nvl(
                    halo_db_util.get_number(src.h_3_r_1a),
                    v_system_mv
                )                                                          as mv_max,
                src.h_3_r_1b                                               as llt_code,
                src.h_3_r_1b_pt_code                                       as pt_code,
                src.h_3_r_1b_hlt_code                                      as hlt_code,
                src.h_3_r_1b_hlgt_code                                     as hlgt_code,
                src.h_3_r_1b_soc_code                                      as soc_code
            from
                     gom_e2br3_h_3_r src
                join gom_process_master gpm on src.master_id = gpm.master_id
                                               and src.revision = gpm.revision
            where
                    src.master_id = p_master_id
                and src.revision = p_revision
                and src.id = nvl(p_id, src.id)
        ) loop
            begin
            -- Code these terms
                code_meddra_term(
                    p_original_english_text   => c_rec.term_english,
                    p_native_text             => c_rec.term_native,
                    p_lang                    => c_rec.language,
                    p_translation             => c_rec.term_translated,
                    p_meddra_version          => c_rec.mv,
                    p_llt_code                => c_rec.llt_code,
                    p_min_meddra_version      => c_rec.mv_min,
                    p_max_meddra_version      => c_rec.mv_max,
                    p_fuzzy_match_enabled     => false,
                    p_fuzzy_match_threshold   => 1,
                    p_native_text_out         => v_result_native_txt,
                    p_lang_out                => v_result_lang,
                    p_translation_out         => v_result_translation,
                    p_meddra_version_out      => v_result_mv,
                    p_alert_term_out          => v_is_alert_term,
                    p_always_serious_term_out => v_is_serious_term,
                    p_llt_code_out            => v_result_llt_code,
                    p_pt_code_out             => v_result_pt_code,
                    p_hlt_code_out            => v_result_hlt_code,
                    p_hlgt_code_out           => v_result_hlgt_code,
                    p_soc_code_out            => v_result_soc_code
                );

            -- Validate the combination of MedDRA codes already in the Event record
                v_meddra_codes_matches := meddra_path_matches(
                    p_soc_code  => c_rec.soc_code,
                    p_hlgt_code => c_rec.hlgt_code,
                    p_hlt_code  => c_rec.hlt_code,
                    p_pt_code   => c_rec.pt_code,
                    p_llt_code  => nvl(v_result_llt_code, c_rec.llt_code),
                    p_version   => c_rec.mv_max,
                    p_lang_code => k_default_language_code
                ); 

            -- Update Events
                update gom_e2br3_h_3_r tgt
                set
                    tgt.h_3_r_1a = nvl(tgt.h_3_r_1a, v_result_mv),
                    tgt.h_3_r_1b = nvl(tgt.h_3_r_1b, v_result_llt_code),
               -- If path was invalid, then use new Preferred SOC path, which was returned from CODE_MEDDRA_TERM
                    tgt.h_3_r_1b_pt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.pt_code, v_result_pt_code, tgt.h_3_r_1b_pt_code)
                            else
                                nvl(v_result_pt_code, tgt.h_3_r_1b_pt_code)
                        end,
                    tgt.h_3_r_1b_hlt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlt_code, v_result_hlt_code, tgt.h_3_r_1b_hlt_code)
                            else
                                nvl(v_result_hlt_code, tgt.h_3_r_1b_hlt_code)
                        end,
                    tgt.h_3_r_1b_hlgt_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.hlgt_code, v_result_hlgt_code, tgt.h_3_r_1b_hlgt_code)
                            else
                                nvl(v_result_hlgt_code, tgt.h_3_r_1b_hlgt_code)
                        end,
                    tgt.h_3_r_1b_soc_code =
                        case
                            when v_meddra_codes_matches > 0 then
                                coalesce(c_rec.soc_code, v_result_soc_code, tgt.h_3_r_1b_soc_code)
                            else
                                nvl(v_result_soc_code, tgt.h_3_r_1b_soc_code)
                        end,
                    tgt.last_modified_date = current_timestamp
                where
                    tgt.id = c_rec.id;

                commit;
            exception
                when others then
               -- Log Error
                    log_error('CODE_ICSR_SENDER_DIAG',
                              'Unhandled exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

    exception
        when others then
         -- Log Error
            log_error('CODE_ICSR_SENDER_DIAG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end code_icsr_sender_diag;

   -- Deprecated
    procedure code_icsr_sender_diag (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        code_icsr_sender_diag(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_sender_diag;

    procedure code_icsr_all (
        p_master_id in number,
        p_revision  in number
    ) is
    begin

      -- Patient Medical History (D.7.1.R.1a) (P683)
        code_icsr_patmh(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Patient Past Drug History --> Indication (D.8.r.6b) (P669)
        code_icsr_ptpd_ind(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Patient Past Drug History --> Reaction (D.8.r.7b) (P669)
        code_icsr_ptpd_reac(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Reported Cause(s) of death (D.9.2.r.1b)
        code_icsr_rcod(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Autopsy determined cause of death (D.9.4.r.1b)
        code_icsr_adcod(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Parent Medical History --> Structured Information of Parent (D.10.7.1.r.1b) (P675)
        code_icsr_parmh(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Parent Past Drug History --> Indication (D.10.8.r.6b) (P678)
        code_icsr_prpd_ind(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Parent Past Drug History --> Reaction (D.10.8.r.7b) (P678)
        code_icsr_prpd_reac(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Event / Reaction (E.i.2.1b) (P620)
        code_icsr_events(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Test Name (F.r.2.2b)
        code_icsr_test(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Indication(s) (G.k.7.r.2b) (P660)
        code_icsr_indications(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );

      -- Case Summary --> Sender's Diagnosis (H.3.r.1b)
        code_icsr_sender_diag(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_id        => null
        );
    end code_icsr_all;

   -- Used by procedure below!
    procedure gom_update_meddra_version_and_hierarchy (
        p_upversiontolatest in number default 0,
        p_populatehierarchy in number default 0,
        p_master_id         number default null
    ) is
      /******************************************************************************
         NAME:           GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY
         PURPOSE:        Recode non-current LLT codes to the PT of the obsolete llt
         Input/Output:
         AUTHOR:         PSP

         Ver        Date        Author     Description
         ---------  ----------  ---------  ------------------------------------
         2.42       2023/11/04  PSP        HLP-6952 Added h.3.r + d.10.8.r.7 / d.8.r.7 sections to the MedDRA upversion + deprecation recoding logic.   
         1.1        2023-10-17  lomaxd     Added missing LAST_MODIFIED_DATE, and reformatted!
         1.0        2023-09-07  PSP        Created
      ******************************************************************************/
        l_currentmeddra varchar2(10) := gom_get_common_profile_value(
            parameter => 'Dictionaries',
            key       => 'MedDRA version',
            flip      => 0
        );
        l_language      varchar2(10) := 'EN';
        l_revision      number;
    begin
        if p_master_id is not null then
            l_revision := gom_current_prec_revision(p_master_id);
        end if;
        if p_upversiontolatest = 1 then
         -- Set all terms to latest dictionary version
            update gom_e2br3_e tgt
            set
                tgt.e_i_2_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.e_i_2_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_f_r tgt
            set
                tgt.f_r_2_2a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.f_r_2_2b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_g_k_7_r tgt
            set
                tgt.g_k_7_r_2a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.g_k_7_r_2b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_8_r tgt
            set
                tgt.d_8_r_6a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( d_8_r_6b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_8_r tgt
            set
                tgt.d_8_r_7a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_8_r_7b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_7_1_r tgt
            set
                tgt.d_7_1_r_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_7_1_r_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_9_2_r tgt
            set
                tgt.d_9_2_r_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_9_2_r_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_9_4_r tgt
            set
                tgt.d_9_4_r_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_9_4_r_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_7_1_r tgt
            set
                tgt.d_10_7_1_r_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_10_7_1_r_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_8_r tgt
            set
                tgt.d_10_8_r_6a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_10_8_r_6b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_8_r tgt
            set
                tgt.d_10_8_r_7a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.d_10_8_r_7b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_h_3_r tgt
            set
                tgt.h_3_r_1a = l_currentmeddra,
                tgt.last_modified_date = current_timestamp
            where
                ( tgt.h_3_r_1b is not null )
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

        end if;

        if p_populatehierarchy = 1 then
         -- Populate missing hierarchy to primary SOC path
            update gom_e2br3_e tgt
            set
                ( tgt.e_i_2_1b_pt_code,
                  tgt.e_i_2_1b_hlt_code,
                  tgt.e_i_2_1b_hlgt_code,
                  tgt.e_i_2_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = e_i_2_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.e_i_2_1b_soc_code is null
                and tgt.e_i_2_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_f_r tgt
            set
                ( tgt.f_r_2_2b_pt_code,
                  tgt.f_r_2_2b_hlt_code,
                  tgt.f_r_2_2b_hlgt_code,
                  tgt.f_r_2_2b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = f_r_2_2b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.f_r_2_2b_soc_code is null
                and tgt.f_r_2_2b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_g_k_7_r tgt
            set
                ( tgt.g_k_7_r_2b_pt_code,
                  tgt.g_k_7_r_2b_hlt_code,
                  tgt.g_k_7_r_2b_hlgt_code,
                  tgt.g_k_7_r_2b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = g_k_7_r_2b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.g_k_7_r_2b_soc_code is null
                and tgt.g_k_7_r_2b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_8_r tgt
            set
                ( tgt.d_8_r_6b_pt_code,
                  tgt.d_8_r_6b_hlt_code,
                  tgt.d_8_r_6b_hlgt_code,
                  tgt.d_8_r_6b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = tgt.d_8_r_6b
                ),
                tgt.last_modified_date = current_timestamp
            where
                d_8_r_6b_soc_code is null
                and d_8_r_6b is not null
                and ( p_master_id is null
                      or ( master_id = p_master_id
                           and revision = l_revision ) );

            update gom_e2br3_d_8_r tgt
            set
                ( tgt.d_8_r_7b_pt_code,
                  tgt.d_8_r_7b_hlt_code,
                  tgt.d_8_r_7b_hlgt_code,
                  tgt.d_8_r_7b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = tgt.d_8_r_7b
                ),
                tgt.last_modified_date = current_timestamp
            where
                d_8_r_7b_soc_code is null   -- HLP-5962
                and d_8_r_7b is not null   -- HLP-5962
                and ( p_master_id is null
                      or ( master_id = p_master_id
                           and revision = l_revision ) );

            update gom_e2br3_d_7_1_r tgt
            set
                ( tgt.d_7_1_r_1b_pt_code,
                  tgt.d_7_1_r_1b_hlt_code,
                  tgt.d_7_1_r_1b_hlgt_code,
                  tgt.d_7_1_r_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = tgt.d_7_1_r_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_7_1_r_1b_soc_code is null
                and tgt.d_7_1_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_9_2_r tgt
            set
                ( tgt.d_9_2_r_1b_pt_code,
                  tgt.d_9_2_r_1b_hlt_code,
                  tgt.d_9_2_r_1b_hlgt_code,
                  tgt.d_9_2_r_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = d_9_2_r_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_9_2_r_1b_soc_code is null
                and tgt.d_9_2_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_9_4_r tgt
            set
                ( tgt.d_9_4_r_1b_pt_code,
                  tgt.d_9_4_r_1b_hlt_code,
                  tgt.d_9_4_r_1b_hlgt_code,
                  tgt.d_9_4_r_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = d_9_4_r_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_9_4_r_1b_soc_code is null
                and tgt.d_9_4_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_7_1_r tgt
            set
                ( tgt.d_10_7_1_r_1b_pt_code,
                  tgt.d_10_7_1_r_1b_hlt_code,
                  tgt.d_10_7_1_r_1b_hlgt_code,
                  tgt.d_10_7_1_r_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = tgt.d_10_7_1_r_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_10_7_1_r_1b_soc_code is null
                and tgt.d_10_7_1_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_8_r tgt
            set
                ( tgt.d_10_8_r_6b_pt_code,
                  tgt.d_10_8_r_6b_hlt_code,
                  tgt.d_10_8_r_6b_hlgt_code,
                  tgt.d_10_8_r_6b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = d_10_8_r_6b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_10_8_r_6b_soc_code is null
                and tgt.d_10_8_r_6b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_d_10_8_r tgt
            set
                ( tgt.d_10_8_r_7b_pt_code,
                  tgt.d_10_8_r_7b_hlt_code,
                  tgt.d_10_8_r_7b_hlgt_code,
                  tgt.d_10_8_r_7b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = d_10_8_r_7b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.d_10_8_r_7b_soc_code is null
                and tgt.d_10_8_r_7b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

            update gom_e2br3_h_3_r tgt
            set
                ( tgt.h_3_r_1b_pt_code,
                  tgt.h_3_r_1b_hlt_code,
                  tgt.h_3_r_1b_hlgt_code,
                  tgt.h_3_r_1b_soc_code ) = (
                    select
                        f.pt_code,
                        f.hlt_code,
                        f.hlgt_code,
                        f.soc_code
                    from
                        meddra_full f
                    where
                            f.meddra_version = l_currentmeddra
                        and f.language_code = l_language
                        and f.primary_soc_flag = 1
                        and f.llt_code = h_3_r_1b
                ),
                tgt.last_modified_date = current_timestamp
            where
                tgt.h_3_r_1b_soc_code is null
                and tgt.h_3_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision );

         -- HLP-11952
            update gom_e2br3_h_3_r tgt
            set
                tgt.h_3_r_1a = l_currentmeddra
            where
                tgt.h_3_r_1b is not null
                and ( tgt.master_id = nvl(p_master_id, tgt.master_id) )
                and ( tgt.revision = l_revision )
                and tgt.h_3_r_1a is null;

        end if;

    exception
        when others then
            log_error('GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end gom_update_meddra_version_and_hierarchy;

    procedure gom_deprecated_meddra_llt_recode (
        p_master_id         in number,
        p_tag               in varchar2,
        p_upversiontolatest in number default 0,
        p_populatehierarchy in number default 0
    ) is
   /******************************************************************************
   NAME:           GOM_DEPRECATED_MEDDRA_LLT_RECODE
   PURPOSE:        Recode non-current LLT codes to the PT of the obsolete llt
   Input/Output:   
   AUTHOR:         PSP

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.5        2023-11-20  lomaxd     Added missing p_Master_ID
   2.43       2023-11-04  PSP        HLP-6952: Added h.3.r + d.10.8.r.7 / d.8.r.7 sections to the MedDRA upversion + deprecation recoding logic.   
   2.42       2023-11-02  PSP        HLP-6924: Added p_master_id parameter in GOM_DEPRECATED_MEDDRA_LLT_RECODE.
   2.41       2023-10-17  lomaxd     Added missing LAST_MODIFIED_DATE, and reformatted!        
   2.0        2023-09-07  PSP        Added options to populate hierarchy and upversion all records
   1.0        2023-08-11  PSP        Created   
   ******************************************************************************/
        l_currentmeddra varchar2(10) := gom_get_common_profile_value(
            parameter => 'Dictionaries',
            key       => 'MedDRA version',
            flip      => 0
        );
      --l_language        VARCHAR2 (10) := 'EN';
    begin
      -- Correct entries with deprecated entries
        for r in (
            select
                master_id,
                master_title,
                revision,
                area,
                id,
                meddra_code,
                meddra_version,
                llt_name,
                pt_code,
                pt_name,
                hlt_code,
                hlgt_code,
                soc_code
            from
                gom_view_deprecated_meddra_llt_view v
            where
                v.master_id = p_master_id
                or p_master_id is null
        ) loop
         -- Tag record with user defined tag    
            if p_tag is not null then
                gom_add_keywords(
                    p_master_id => r.master_id,
                    p_keyword   => p_tag,
                    p_context   => 'TAG',
                    p_update    => 1
                );
            end if;

         -- Record record
            if r.area = 'Reaction/event' then
                update gom_e2br3_e tgt
                set
                    tgt.e_i_2_1b = r.pt_code,
                    tgt.e_i_2_1b_pt_code = r.pt_code,
                    tgt.e_i_2_1b_hlt_code = r.hlt_code,
                    tgt.e_i_2_1b_hlgt_code = r.hlgt_code,
                    tgt.e_i_2_1b_soc_code = r.soc_code,
                    tgt.e_i_2_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Test results' then
                update gom_e2br3_f_r tgt
                set
                    tgt.f_r_2_2b = r.pt_code,
                    tgt.f_r_2_2b_pt_code = r.pt_code,
                    tgt.f_r_2_2b_hlt_code = r.hlt_code,
                    tgt.f_r_2_2b_hlgt_code = r.hlgt_code,
                    tgt.f_r_2_2b_soc_code = r.soc_code,
                    tgt.f_r_2_2a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Drug indications' then
                update gom_e2br3_g_k_7_r tgt
                set
                    tgt.g_k_7_r_2b = r.pt_code,
                    tgt.g_k_7_r_2b_pt_code = r.pt_code,
                    tgt.g_k_7_r_2b_hlt_code = r.hlt_code,
                    tgt.g_k_7_r_2b_hlgt_code = r.hlgt_code,
                    tgt.g_k_7_r_2b_soc_code = r.soc_code,
                    tgt.g_k_7_r_2a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Patient Past Drug history' then
                update gom_e2br3_d_8_r tgt
                set
                    tgt.d_8_r_6b = r.pt_code,
                    tgt.d_8_r_6b_pt_code = r.pt_code,
                    tgt.d_8_r_6b_hlt_code = r.hlt_code,
                    tgt.d_8_r_6b_hlgt_code = r.hlgt_code,
                    tgt.d_8_r_6b_soc_code = r.soc_code,
                    tgt.d_8_r_6a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Patient Past Drug history - reaction' then
                update gom_e2br3_d_8_r tgt
                set
                    tgt.d_8_r_7b = r.pt_code,
                    tgt.d_8_r_7b_pt_code = r.pt_code,
                    tgt.d_8_r_7b_hlt_code = r.hlt_code,
                    tgt.d_8_r_7b_hlgt_code = r.hlgt_code,
                    tgt.d_8_r_7b_soc_code = r.soc_code,
                    tgt.d_8_r_7a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Patient Medical history' then
                update gom_e2br3_d_7_1_r tgt
                set
                    tgt.d_7_1_r_1b = r.pt_code,
                    tgt.d_7_1_r_1b_pt_code = r.pt_code,
                    tgt.d_7_1_r_1b_hlt_code = r.hlt_code,
                    tgt.d_7_1_r_1b_hlgt_code = r.hlgt_code,
                    tgt.d_7_1_r_1b_soc_code = r.soc_code,
                    tgt.d_7_1_r_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Death cause (reported)' then
                update gom_e2br3_d_9_2_r tgt
                set
                    tgt.d_9_2_r_1b = r.pt_code,
                    tgt.d_9_2_r_1b_pt_code = r.pt_code,
                    tgt.d_9_2_r_1b_hlt_code = r.hlt_code,
                    tgt.d_9_2_r_1b_hlgt_code = r.hlgt_code,
                    tgt.d_9_2_r_1b_soc_code = r.soc_code,
                    tgt.d_9_2_r_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Death cause (determined)' then
                update gom_e2br3_d_9_4_r tgt
                set
                    tgt.d_9_4_r_1b = r.pt_code,
                    tgt.d_9_4_r_1b_pt_code = r.pt_code,
                    tgt.d_9_4_r_1b_hlt_code = r.hlt_code,
                    tgt.d_9_4_r_1b_hlgt_code = r.hlgt_code,
                    tgt.d_9_4_r_1b_soc_code = r.soc_code,
                    tgt.d_9_4_r_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Parent Medical history' then
                update gom_e2br3_d_10_7_1_r tgt
                set
                    tgt.d_10_7_1_r_1b = r.pt_code,
                    tgt.d_10_7_1_r_1b_pt_code = r.pt_code,
                    tgt.d_10_7_1_r_1b_hlt_code = r.hlt_code,
                    tgt.d_10_7_1_r_1b_hlgt_code = r.hlgt_code,
                    tgt.d_10_7_1_r_1b_soc_code = r.soc_code,
                    tgt.d_10_7_1_r_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Parent Past Drug history' then
                update gom_e2br3_d_10_8_r tgt
                set
                    tgt.d_10_8_r_6b = r.pt_code,
                    tgt.d_10_8_r_6b_pt_code = r.pt_code,
                    tgt.d_10_8_r_6b_hlt_code = r.hlt_code,
                    tgt.d_10_8_r_6b_hlgt_code = r.hlgt_code,
                    tgt.d_10_8_r_6b_soc_code = r.soc_code,
                    tgt.d_10_8_r_6a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Parent Past Drug history - reaction' then
                update gom_e2br3_d_10_8_r tgt
                set
                    tgt.d_10_8_r_7b = r.pt_code,
                    tgt.d_10_8_r_7b_pt_code = r.pt_code,
                    tgt.d_10_8_r_7b_hlt_code = r.hlt_code,
                    tgt.d_10_8_r_7b_hlgt_code = r.hlgt_code,
                    tgt.d_10_8_r_7b_soc_code = r.soc_code,
                    tgt.d_10_8_r_7a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            elsif r.area = 'Diagnosis' then
                update gom_e2br3_h_3_r tgt
                set
                    tgt.h_3_r_1b = r.pt_code,
                    tgt.h_3_r_1a = l_currentmeddra,
                    tgt.last_modified_date = current_timestamp
                where
                        tgt.master_id = r.master_id
                    and tgt.revision = r.revision
                    and tgt.id = r.id;

            end if;

        end loop;

        gom_update_meddra_version_and_hierarchy(p_upversiontolatest, p_populatehierarchy, p_master_id);
    exception
        when others then
            log_error('GOM_DEPRECATED_MEDDRA_LLT_RECODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end gom_deprecated_meddra_llt_recode;

end meddra_coding;
/

