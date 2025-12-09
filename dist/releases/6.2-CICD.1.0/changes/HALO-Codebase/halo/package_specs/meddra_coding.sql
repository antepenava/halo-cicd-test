-- liquibase formatted sql
-- changeset HALO:1764246443589 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\meddra_coding.sql
-- sqlcl_snapshot src/database/halo/package_specs/meddra_coding.sql:null:f5de9f417e7e1aeca43bb81645c9155f790b570c:create

create or replace package halo.meddra_coding is
/******************************************************************************
   NAME:       MEDDRA_CODING
   PURPOSE:    Code MedDRA terms
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.1        2024-10-23  lomaxd     12. Added MEDDRA_PATH_MATCHES to validate combination of codes.
   2.0        2023-11-20  lomaxd     11. HLP-6924: Added p_Master_ID parameter in GOM_DEPRECATED_MEDDRA_LLT_RECODE.
   1.10       2023-11-02  PSP        11. HLP-6924: Added ability to run GOM_DEPRECATED_MEDDRA_LLT_RECODE for a single case
   1.9        2023-08-11  PSP        10. HLP-6008: Added GOM_DEPRECATED_MEDDRA_LLT_RECODE and GOM_UPDATE_MEDDRA_VERSION_AND_HIERARCHY
   1.8        2023-05-27  lomaxd     9. Added all other MedDRA sections coding procedures.
   1.7        2023-05-26  lomaxd     8. Added GET_LLT_NAME.
   1.6        2023-05-02  lomaxd     7. Added MedDRA synonym replacement lookup function REPLACE_SYNONYMS.  Added overloads.
   1.5        2023-02-20  lomaxd     6. Moved MedDRA term coding of Events into here from ICSR_CODING package
   1.4        2023-02-13  lomaxd     5. Added Create/Nullify/Denullify Synonym procedures by ID.
   1.3        2023-02-10  lomaxd     4. Added Create/Nullify/Denullify Synonym procedure.
   1.2        2023-02-02  lomaxd     3. Added fuzzy flag.
   1.1        2023-02-01  lomaxd     2. Added PT lookup, and combined LLT/PT lookup.
   1.0        2023-01-24  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'MEDDRA_CODING';
    k_default_language_code constant varchar2(50 char) := 'EN';
    k_default_similarity_threshold constant number := 0.9;
    k_translate_on_demand constant boolean := false;

   --FUNCTION MEDDRA_PATH_MATCHES (p_SOC_Code IN NUMBER, p_HLGT_Code IN NUMBER, p_HLT_Code IN NUMBER, p_PT_Code IN NUMBER, p_LLT_Code IN NUMBER, p_Version IN NUMBER, p_Lang_Code IN VARCHAR2) RETURN NUMBER;
    function replace_synonyms (
        p_term in varchar2,
        p_lang in varchar2
    ) return varchar2;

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
    );

    function get_llt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number,
        p_max_meddra_version   in number,
        p_lang_code            in varchar2,
        p_fuzzy_flag           in number,
        p_translate_flag       in number,
        p_similarity_threshold in number
    ) return number;

    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_fuzzy_flag         in number,
        p_translate_flag     in number
    ) return number;

    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_fuzzy_flag         in number
    ) return number;

    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2
    ) return number;

    function get_llt_code (
        p_term               in varchar2,
        p_min_meddra_version in number,
        p_max_meddra_version in number
    ) return number;

    function get_llt_code (
        p_term in varchar2
    ) return number;

    procedure get_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number,
        p_max_meddra_version   in number,
        p_lang_code            in varchar2,
        p_fuzzy_flag           in number,
        p_translate_flag       in number,
        p_similarity_threshold in number default null,
        p_pt_code_out          out number,
        p_pt_name_out          out varchar2,
        p_meddra_version_out   out number,
        p_lang_code_out        out varchar2
    );

    function get_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number default null,
        p_max_meddra_version   in number default null,
        p_lang_code            in varchar2 default null,
        p_fuzzy_flag           in number,
        p_translate_flag       in number default null,
        p_similarity_threshold in number default null
    ) return number;

    function get_llt_or_pt_code (
        p_term                 in varchar2,
        p_min_meddra_version   in number default null,
        p_max_meddra_version   in number default null,
        p_lang_code            in varchar2 default null,
        p_fuzzy_flag           in number,
        p_translate_flag       in number default null,
        p_similarity_threshold in number default null
    ) return number;

    procedure get_llt_name (
        p_llt_code           in number,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2,
        p_llt_name_out       out varchar2,
        p_meddra_version_out out number,
        p_lang_code_out      out varchar2
    );

    function get_llt_name (
        p_llt_code           in number,
        p_min_meddra_version in number,
        p_max_meddra_version in number,
        p_lang_code          in varchar2
    ) return varchar2;

    procedure create_synonym (
        p_synonym      in varchar2,
        p_target_name  in varchar2,
        p_lang         in varchar2,
        p_owner_org_id in number,
        p_user         in varchar2
    );

    procedure nullify_synonym (
        p_meddra_synonym_id in number,
        p_user              in varchar2
    );

    procedure nullify_synonym (
        p_synonym in varchar2,
        p_lang    in varchar2,
        p_user    in varchar2
    );

    procedure denullify_synonym (
        p_meddra_synonym_id in number,
        p_user              in varchar2
    );

    procedure denullify_synonym (
        p_synonym in varchar2,
        p_lang    in varchar2,
        p_user    in varchar2
    );

   -- Basic LLT non-current bulk recoding of ICSRs (update the LLT to use the PT, if the llt is non-current)
    procedure gom_deprecated_meddra_llt_recode (
        p_master_id         in number,
        p_tag               in varchar2,
        p_upversiontolatest in number default 0,
        p_populatehierarchy in number default 0
    );

    procedure gom_update_meddra_version_and_hierarchy (
        p_upversiontolatest in number default 0,
        p_populatehierarchy in number default 0,
        p_master_id         number default null
    );

   -- *** Coding procedures called from the GUI ***

   -- Patient Medical History (D.7.1.R.1a)
    procedure code_icsr_patmh (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_patmh (
        p_master_id in number,
        p_revision  in number
    );

   -- Patient Past Drug History --> Indication (D.8.r.6b)
    procedure code_icsr_ptpd_ind (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_ptpd_ind (
        p_master_id in number,
        p_revision  in number
    );

   -- Patient Past Drug History --> Reaction (D.8.r.7b)
    procedure code_icsr_ptpd_reac (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_ptpd_reac (
        p_master_id in number,
        p_revision  in number
    );

   -- Reported Cause(s) of death (D.9.2.r.1b)
    procedure code_icsr_rcod (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );
   --PROCEDURE CODE_ICSR_RCOD (p_Master_ID IN NUMBER, p_Revision IN NUMBER);

   -- Autopsy determined cause of death (D.9.4.r.1b)
    procedure code_icsr_adcod (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );
   --PROCEDURE CODE_ICSR_ADCOD (p_Master_ID IN NUMBER, p_Revision IN NUMBER);

   -- Parent Medical History --> Structured Information of Parent (D.10.7.1.r.1b)
    procedure code_icsr_parmh (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_parmh (
        p_master_id in number,
        p_revision  in number
    );

   -- Parent Past Drug History --> Indication (D.10.8.r.6b)
    procedure code_icsr_prpd_ind (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_prpd_ind (
        p_master_id in number,
        p_revision  in number
    );

   -- Parent Past Drug History --> Reaction (D.10.8.r.7b)
    procedure code_icsr_prpd_reac (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_prpd_reac (
        p_master_id in number,
        p_revision  in number
    );

   -- Event / Reaction (E.i.2.1b)
    procedure code_icsr_events (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_events (
        p_master_id in number,
        p_revision  in number
    );

   -- Test Name (F.r.2.2b)
    procedure code_icsr_test (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_test (
        p_master_id in number,
        p_revision  in number
    );

   -- Indication(s) (G.k.7.r.2b)
    procedure code_icsr_indications (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_indications (
        p_master_id in number,
        p_revision  in number
    );

   -- Case Summary --> Sender's Diagnosis (H.3.r.1b)
    procedure code_icsr_sender_diag (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    );

    procedure code_icsr_sender_diag (
        p_master_id in number,
        p_revision  in number
    );

   -- Wrapper to do all
    procedure code_icsr_all (
        p_master_id in number,
        p_revision  in number
    );

end meddra_coding;
/

