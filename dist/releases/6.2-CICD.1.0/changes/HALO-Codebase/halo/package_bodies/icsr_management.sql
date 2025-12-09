-- liquibase formatted sql
-- changeset HALO:1764246257851 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\icsr_management.sql
-- sqlcl_snapshot src/database/halo/package_bodies/icsr_management.sql:null:fd8f46f8601744eab420f061b2a9fa7ba0dc4144:create

create or replace package body halo.icsr_management as
/******************************************************************************
   NAME:       ICSR_MANAGEMENT
   PURPOSE:    Do things with ICSRs
   AUTHOR:     David Lomax
 
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.9        2025/07/14  JD         32. HLP-13743: Added C_5_1_R_3 for table GOM_E2BR3_C_5_1_R to clone_icsr procedure
   3.8        2025/07/04  Taru Gupta 31. HLP-13659: Commented out as GOM_STUDY insert is now handled by the calling procedure to avoid duplication.
   3.7        2025/07/01  AA         30. HLP-13897: Date of creation (C.1.2) field does not auto populates todays date in cloned records
   3.6        2025/04/25  Amit Kr.   29. HLP-13122: 2.8: 19: HALOPV-2762: ICSR: All data missing in manually created revision of a migrated case (incl error message creating two new revisions)
   3.5        2024/12/31  Amit Kr.   28. HALOPV-2509: When merging 2 records, the field "Date of Most recent Information for This Report (C.1.5) is not populated/updated with chosen date in merge tool, but is updated with the date of the day, where the merge was done.
   3.4        2024/12/31  Amit Kr.   27. HLP-10378: All data missing in manually created revision of a migrated case (incl error message creating two new revisions) (Fixed SEQ_NUM generation logic in REPAIR_ICSR_FKS proc)
   3.3		  2024/12/19  Amit Kr.   26. HLP-11291: Added DEV_IMDRF_CODE_MISSING, DEV_REMEDIAL_ACTION_HCF columns in GOM_E2BR3_G_K_DEVICE table 
   3.2		  2024/11/06  AJ		 25. HLP-10841 columns D_5_OTHER and D_5_OTHER_LOCAL added in GOM_E2BR3_D table
   3.1		  2024/10/11  AJ		 24. HLP-10553 Batch 9 tables GOM_DEV_MFR_INV, GOM_DEV_MFR_INV_CODE_CHOICE, GOM_DEV_DISTRIB_COUNTRY, GOM_DEV_NB_NUM 
   3.0        2024/10/09  AJ         23. HLP-10549: Batch 10 GOM_STUDY and GOM_EVENT_ADJUDICATION tables
   2.9        2024/09/19  lomaxd     22. HLP-10424: Batch 8 Data elements removes H_*_LOCAL fields, deduplicates localtext fields in GOM_E2BR3_D_7_1_R, GOM_E2BR3_D_9_2_R, GOM_E2BR3_D_9_4_R.
   2.8        2024/09/18  AJ         21. HLP-9366, HLP-9405, HLP-9699, HLP-9771, HLP-10004
   2.71		  2024/09/09  csp        20. HLP-9174/CUST-534: Use l_preserveTimestamps to control C_1_5 during upversioning
   2.70       2024/06/20  Calogero   19. HLP-9367, HLP-9368, HLP-9517
   2.60       2024/06/17  lomaxd     18. Added TRANSLATE_ICSR.
   2.51       2024/06/07  lomaxd     17. HLP-8402: Added INTERMEDIARY_ID + INTERMEDIARY_TYPE_ID in clone.
   2.5        2024/06/03  lomaxd     16. HLP-8402: Added REPORTER_INTERMEDIARY.  Consolidate into main branch.
   2.4        2024/05/27  PSP        15. HLP-8144: Re-added CENTRAL_RECEIPT_DATE.
   2.3        2024/03/19  PSP        14. NVS-942: Added Intermediary.     
   2.2        2023/04/14  psp        13. HLP-4622: Added EU name part fields for drugs and historic drugs.  
   2.1        2023/04/02  lomaxd     12. Added delete of correspondence records.
   2.0        2023/04/01  lomaxd     11. Added more tables to the ICSR delete.
   1.9        2023/03/29  PSP        10. HLP-4383: Added EU extension fields to the G.K section (product parts).
   1.8        2023/03/21  lomaxd     9. HLP-4254: Added DKMA Custom fields.
   1.7        2023/02/27  jd         8. HLP-3573: Added missing fields.
   1.6        2022/09/13  lomaxd     7. HLP-2214: Added missing fields.
   1.5        2022/08/12  lomaxd     6. Improved Savepoint/Rollback consistency.
   1.4        2022/08/11  lomaxd     5. Removed all the micro Commits, and added missing Savepoint and Exception handler with Rollback. 
   1.3        2022/05/13  lomaxd     4. Removed REVISION_ONLY field everywhere!
   1.2        2022/01/26  psp        3. Added p_productAndEventMode and revision_only.
   1.1        2021/11/17  psp        2. HLP-246: Added multiple MedDRA levels.
   1.0        2021/10/31  lomaxd     1. HAL-185: Created this package for Clone ICSR.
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
 
   -- *************************************************** HELPER FUNCTIONS ***************************************************

    function get_icsr_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_icsr_id number;
    begin
        log_debug('GET_ICSR_ID', 'BEGIN p_Master_ID='
                                 || p_master_id
                                 || ', p_Revision='
                                 || p_revision);
 
      -- Get the MP ID for this Master + Revision (even if nullified)
        select
            i.id
        into v_icsr_id
        from
            gom_e2br3_c i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_icsr_id;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_id;
 
   -- Get Current revision by Master ID only - N.B. This return a Revision (sequence number)
    function get_current_revision (
        p_master_id in number
    ) return number is
        v_revision number;
    begin
        log_debug('GET_CURRENT_REVISION', 'BEGIN p_Master_ID=' || p_master_id);
 
      -- Get the latest version having the latest revision
        select
            src.revision
        into v_revision
        from
            (
                select
                    i.id,
                    i.revision,
                    row_number()
                    over(partition by i.master_id
                         order by
                             nvl(m.master_approved_revision, 1) desc,
                             i.revision desc,
                             i.id desc
                    ) rn
                from
                         gom_e2br3_c i
                    join gom_process_master m on i.master_id = m.master_id
                                                 and i.revision = m.revision
                where
                    i.master_id = p_master_id
         --AND   NVL(M.MASTER_APPROVED_REVISION, 1) = 1  -- DL: Peter to fix the writing of NULLs
            ) src
        where
            src.rn = 1;

        log_debug('GET_CURRENT_REVISION', 'Return result');
        return v_revision;
    exception
        when no_data_found then
         -- This will happen a lot
            log_warn('GET_CURRENT_REVISION',
                     'Could not find a current Master Approved Revision for Master=' || to_char(p_master_id));
            return 1;
        when others then
         -- Log Error
            log_error('GET_CURRENT_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_current_revision;
 
   -- *************************************************** MAIN CODE ***************************************************

    procedure repair_icsr_fks (
        p_master_id in number,
        p_revision  in number
    ) is
        v_this_icsr number;
    begin
        log_debug('REPAIR_ICSR_FKS', 'BEGIN p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision);
 
      -- Savepoint in case of error
        savepoint pre_repair_icsr_fks;
 
      -- Set PKs which are missing
        update gom_e2br3_c tgt
        set
            tgt.id = gom_e2br3_c_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_1_10_r tgt
        set
            tgt.id = gom_e2br3_c_1_10_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_1_6_1_r tgt
        set
            tgt.id = gom_e2br3_c_1_6_1_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_1_9_1_r tgt
        set
            tgt.id = gom_e2br3_c_1_9_1_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_2_r tgt
        set
            tgt.id = gom_e2br3_c_2_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_4_r tgt
        set
            tgt.id = gom_e2br3_c_4_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_c_5_1_r tgt
        set
            tgt.id = gom_e2br3_c_5_1_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d tgt
        set
            tgt.id = gom_e2br3_d_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_10_7_1_r tgt
        set
            tgt.id = gom_e2br3_d_10_7_1_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_10_8_r tgt
        set
            tgt.id = gom_e2br3_d_10_8_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_7_1_r tgt
        set
            tgt.id = gom_e2br3_d_7_1_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_8_r tgt
        set
            tgt.id = gom_e2br3_d_8_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_9_2_r tgt
        set
            tgt.id = gom_e2br3_d_9_2_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_d_9_4_r tgt
        set
            tgt.id = gom_e2br3_d_9_4_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_e tgt
        set
            tgt.id = gom_e2br3_e_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_f_r tgt
        set
            tgt.id = gom_e2br3_f_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k tgt
        set
            tgt.id = gom_e2br3_g_k_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k_10_r tgt
        set
            tgt.id = gom_e2br3_g_k_10_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.id = gom_e2br3_g_k_2_3_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k_4_r tgt
        set
            tgt.id = gom_e2br3_g_k_4_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k_7_r tgt
        set
            tgt.id = gom_e2br3_g_k_7_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_g_k_9_i tgt
        set
            tgt.id = gom_e2br3_g_k_9_i_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_h tgt
        set
            tgt.id = gom_e2br3_h_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_h_3_r tgt
        set
            tgt.id = gom_e2br3_h_3_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;

        update gom_e2br3_h_5_r tgt
        set
            tgt.id = gom_e2br3_h_5_r_seq.nextval
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.id is null;
 
      -- Get this ICSR ID
        v_this_icsr := get_icsr_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
 
--      -- Data fix for 2nd level (ICSR root FK)
--      UPDATE GOM_E2BR3_C_1_10_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_C_1_6_1_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_C_1_9_1_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_C_2_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_C_4_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_C_5_1_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_10_7_1_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_10_8_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_7_1_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_8_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_9_2_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_D_9_4_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_E TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_F_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_G_K TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_H TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_H_3_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;
--
--      UPDATE GOM_E2BR3_H_5_R TGT
--      SET TGT.ICSR_ID =
--      (
--         SELECT A.ID
--         FROM   GOM_E2BR3_C A
--         WHERE  A.MASTER_ID = TGT.MASTER_ID
--         AND    A.REVISION = TGT.REVISION
--      )
--      WHERE TGT.ICSR_ID IS NULL
--      AND   TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision;

        -- Update 2nd level duplicate Sequence number to null
        update gom_e2br3_c_1_10_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_1_10_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_c_1_6_1_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_1_6_1_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_c_1_9_1_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_1_9_1_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_c_2_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_2_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_c_4_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_4_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_c_5_1_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_c_5_1_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_10_7_1_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_10_7_1_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_10_8_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_10_8_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_7_1_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_7_1_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_8_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_8_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_9_2_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_9_2_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_d_9_4_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_d_9_4_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_e tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_e r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_f_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_f_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_g_k tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_h tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_h r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_h_3_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_h_3_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_h_5_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_h_5_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

 
      -- Fix 2nd level Sequence Numbers missing
        merge into gom_e2br3_c_1_10_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_1_10_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_1_10_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_c_1_6_1_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_1_6_1_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_1_6_1_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_c_1_9_1_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_1_9_1_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_1_9_1_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_c_2_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_2_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_2_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_c_4_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_4_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_4_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_c_5_1_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_c_5_1_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_c_5_1_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_10_7_1_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_10_7_1_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_10_7_1_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_10_8_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_10_8_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_10_8_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_7_1_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_7_1_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_7_1_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_8_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_8_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_8_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_9_2_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_9_2_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_9_2_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_d_9_4_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_d_9_4_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_d_9_4_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_e tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_e s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_e r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_f_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_f_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_f_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_g_k tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_g_k r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_h tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_h s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_h r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_h_3_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_h_3_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_h_3_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_h_5_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_h_5_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_h_5_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;
 
      -- Data fix for 3rd level (parent FK)
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.product_id = (
                select
                    lk.id
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        update gom_e2br3_g_k_4_r tgt
        set
            tgt.product_id = (
                select
                    lk.id
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        update gom_e2br3_g_k_7_r tgt
        set
            tgt.product_id = (
                select
                    lk.id
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        update gom_e2br3_g_k_9_i tgt
        set
            tgt.product_id = (
                select
                    lk.id
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        update gom_e2br3_g_k_9_i tgt
        set
            tgt.event_id = (
                select
                    lk.id
                from
                    gom_e2br3_e lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.event_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

        update gom_e2br3_g_k_10_r tgt
        set
            tgt.product_id = (
                select
                    lk.id
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.id = tgt.product_id
            )
                and exists (
                select
                    1
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = tgt.master_id
                    and lk.revision = tgt.revision
                    and lk.seq_num = tgt.product_id
            )
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

      -- Update 3rd level duplicate Sequence number to null
        update gom_e2br3_g_k_2_3_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k_2_3_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.product_id = tgt.product_id
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_g_k_4_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k_4_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.product_id = tgt.product_id
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_g_k_7_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k_7_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.product_id = tgt.product_id
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_g_k_10_r tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k_10_r r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.product_id = tgt.product_id
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );

        update gom_e2br3_g_k_9_i tgt
        set
            tgt.seq_num = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.seq_num is not null
            and exists (
                select
                    r.seq_num,
                    count(1)
                from
                    gom_e2br3_g_k_9_i r
                where
                        r.master_id = tgt.master_id
                    and r.revision = tgt.revision
                    and r.product_id = tgt.product_id
                    and r.event_id = tgt.event_id
                    and r.seq_num = tgt.seq_num
                group by
                    r.seq_num
                having
                    count(1) > 1
            );
 
 
      -- Fix 3rd level Sequence Numbers missing
        merge into gom_e2br3_g_k_2_3_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k_2_3_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                        and s.product_id = r.product_id
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.product_id, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_g_k_2_3_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_g_k_4_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k_4_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                        and s.product_id = r.product_id
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.product_id, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_g_k_4_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_g_k_7_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k_7_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                        and s.product_id = r.product_id
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.product_id, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_g_k_7_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_g_k_9_i tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k_9_i s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                        and s.product_id = r.product_id
                        and s.event_id = r.event_id
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.product_id, r.event_id, r.seq_num
                         order by
                             r.seq_num asc,
                             r.id asc
                ) rn
            from
                gom_e2br3_g_k_9_i r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        merge into gom_e2br3_g_k_10_r tgt
        using (
            select
                r.id,
                (
                    select
                        nvl(
                            max(s.seq_num),
                            0
                        )
                    from
                        gom_e2br3_g_k_10_r s
                    where
                            s.master_id = r.master_id
                        and s.revision = r.revision
                        and s.product_id = r.product_id
                ) + row_number()
                    over(partition by r.master_id, r.revision, r.product_id, r.seq_num
                         order by
                             r.seq_num asc, r.id asc
                ) rn
            from
                gom_e2br3_g_k_10_r r
            where
                    r.master_id = p_master_id
                and r.revision = p_revision
                and r.seq_num is null
        ) src on ( src.id = tgt.id )
        when matched then update
        set tgt.seq_num = src.rn
        where
            tgt.seq_num is null;

        log_debug('REPAIR_ICSR_FKS', 'END');
 
      -- All good - now commit!
        commit;
    exception
        when others then
         -- Log Error
            rollback to pre_repair_icsr_fks;
            log_error('REPAIR_ICSR_FKS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end repair_icsr_fks;

    function clone_icsr (
        p_master_id           in number,
        p_revision            in number,
        p_new_master_id       in number,
        p_new_revision        in number,
        p_productandeventmode in number default 0
    ) return number is
 
      /* 
        OBS: To up-version an existing record, keep the same master_ids. To clone to a new record, provide the master_id of the new record.
 
        p_productAndEventMode: 
 
            0 = Clone the whole ICSR
            1 = Skip product/event tables
            2 = ONLY clone product/event tables -- This is used to handle selective FU intake
 
      */

        v_new_icsr_pk        number := null;
        v_revisiononly       number := null;
        l_preservetimestamps varchar2(10 char) := null;
    begin
        log_debug('CLONE_ICSR', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision
                                || ', p_New_Master_ID='
                                || p_new_master_id
                                || ', p_New_Revision='
                                || p_new_revision
                                || ', p_productAndEventMode='
                                || p_productandeventmode);

        if
            p_master_id = p_new_master_id
            and p_revision = p_new_revision - 1
        then
            v_revisiononly := 1;
        else
            v_revisiononly := 0;
        end if;    
 
      -- Repair ICSR FKs first
        repair_icsr_fks(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
 
      -- Savepoint in case of error
        savepoint pre_clone_icsr;
 
      --------------------------------------------------
        if p_productandeventmode in ( 0, 1 ) then  
      --------------------------------------------------
 
        -- Get the new ICSR ID
            v_new_icsr_pk := gom_e2br3_c_seq.nextval;
 
        -- Get the preserve Timestamps setting for Date of Most Recent Information for This Report (C.1.5)
            l_preservetimestamps := nvl(
                halo.gom_get_common_profile_value('R3 Timestamps and identifiers', 'Preserve original timestamps (C.1.5)'),
                'Yes'
            );
 
        -- Clone the ICSR record
            insert into gom_e2br3_c tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.seq_num,
                tgt.c_1_1,
                tgt.c_1_2,    -- HLP-13897 :AA wanted default(current timestamp) value to be inserted at C_1_2 for clone record
                tgt.c_1_3,
                tgt.c_1_4,
                tgt.c_1_5,
                tgt.c_1_6_1,
                tgt.c_1_7,
                tgt.c_1_8_1,
                tgt.c_1_8_2,
                tgt.c_1_9_1,
                tgt.c_1_11_1,
                tgt.c_1_11_2,
                tgt.c_3_1,
                tgt.c_3_2,
                tgt.c_3_3_1,
                tgt.c_3_3_2,
                tgt.c_3_3_3,
                tgt.c_3_3_4,
                tgt.c_3_3_5,
                tgt.c_3_4_1,
                tgt.c_3_4_2,
                tgt.c_3_4_3,
                tgt.c_3_4_4,
                tgt.c_3_4_5,
                tgt.c_3_4_6,
                tgt.c_3_4_7,
                tgt.c_3_4_8,
                tgt.c_5_2,
                tgt.c_5_3,
                tgt.c_5_4,
                tgt.c_1_6_1_r_1,
                tgt.c_1_6_1_r_2,
                tgt.unblinded_case,
                tgt.unblinded_data,
                tgt.invalid_case,
                tgt.category,
                tgt.c_3_1_kr_1,
                tgt.c_5_4_kr_1,
                tgt.batch_number,
                tgt.batch_date,
                tgt.sender_identifier,
                tgt.receiver_identifier,
                tgt.message_number,
                tgt.fupermissionreporter,   -- HLP-2214: Added missing field
                tgt.fupermissiongp,   -- HLP-2214: Added missing field
                tgt.reportedtohcp,   -- HLP-2214: Added missing field
                tgt.hcpreported,   -- HLP-2214: Added missing field
                tgt.ackpermissionhcp,   -- HLP-2214: Added missing field
                tgt.otherdrugs,   -- HLP-2214: Added missing field
                tgt.c_1_cn_1,   -- HLP-2214: Added missing field
                tgt.c_1_cn_2,   -- HLP-2214: Added missing field
                tgt.c_1_cn_3,   -- HLP-2214: Added missing field
                tgt.study_arm,   -- HLP-3573: Added missing field
                tgt.central_receipt_date,   -- HLP-8144
                tgt.study_center,         ----HLP-9366
                tgt.study_protocol_num,    ----HLP-9366
                tgt.causality_assessment, ----HLP-9366
                tgt.study_type_other_id,  ----HLP-9366
                tgt.safety_received_date,  ----HLP-9366
                tgt.c_5_2_local,  			----HLP-9771			
                tgt.c_1_11_2_local,			----HLP-9771
                tgt.report_visibility_type,
                tgt.study_id,
                tgt.dev_report_date,
                tgt.dev_mfr_awareness_date,
                tgt.dev_adv_event_from_date,
                tgt.dev_adv_event_to_date,
                tgt.dev_report_next_date,
                tgt.dev_mfr_ref_num,
                tgt.dev_eudamed_ref_num,
                tgt.dev_trend_other_nca_recpt,
                tgt.dev_fsca_incident_ref_num,
                tgt.dev_fcsa_mfr_internal_num,
                tgt.dev_fsca_nca_coordinating,
                tgt.dev_nca_name,
                tgt.dev_nca_address,
                tgt.dev_nca_eudamed_num,
                tgt.dev_nca_ref_num,
                tgt.dev_report_type,
                tgt.dev_subm_required_flag,
                tgt.c_1_2_raw,
                tgt.fda_c_1_7_1,
                tgt.fda_c_1_12,
                tgt.fda_c_5_5a,
                tgt.fda_c_5_5b,
                tgt.fda_c_5_6_r,
                tgt.icsr_unblinded_by_user,
                tgt.unblinding_date,
                tgt.unblinding_reason,
                tgt.unblinding_comment,
                tgt.unblinding_comment_local
            )
                select
                    v_new_icsr_pk id,   -- PK
                    p_new_master_id,    -- MASTER_ID
                    p_new_revision,     -- REVISION
                    src.seq_num,
            -- HLP-8257: VK?
            --SRC.C_1_1,
                    case
                        when v_revisiononly = 1 then
                            src.c_1_1
                        else
                            null
                    end,
                    case
                        when v_revisiononly = 1 then
                            src.c_1_2
                        else
                            current_timestamp
                    end, -- HLP-13897 
                    src.c_1_3,
                    src.c_1_4,
                    case
                        when v_revisiononly = 1
                             and l_preservetimestamps = 'No' then
                            to_char(current_date, 'YYYYMMDD')
                        else
                            src.c_1_5
                    end,
                    src.c_1_6_1,
                    src.c_1_7,
            -- HLP-8257: VK?
            --SRC.C_1_8_1,
                    case
                        when v_revisiononly = 1 then
                            src.c_1_8_1
                        else
                            null
                    end,
                    src.c_1_8_2,
                    src.c_1_9_1,
                    src.c_1_11_1,
                    src.c_1_11_2,
                    src.c_3_1,
                    src.c_3_2,
                    src.c_3_3_1,
                    src.c_3_3_2,
                    src.c_3_3_3,
                    src.c_3_3_4,
                    src.c_3_3_5,
                    src.c_3_4_1,
                    src.c_3_4_2,
                    src.c_3_4_3,
                    src.c_3_4_4,
                    src.c_3_4_5,
                    src.c_3_4_6,
                    src.c_3_4_7,
                    src.c_3_4_8,
                    src.c_5_2,
                    src.c_5_3,
                    src.c_5_4,
                    src.c_1_6_1_r_1,
                    src.c_1_6_1_r_2,
                    src.unblinded_case,
                    src.unblinded_data,
                    src.invalid_case,
                    src.category,
                    src.c_3_1_kr_1,
                    src.c_5_4_kr_1,
                    src.batch_number,
                    src.batch_date,
                    src.sender_identifier,
                    src.receiver_identifier,
                    src.message_number,
                    src.fupermissionreporter,   -- HLP-2214: Added missing field
                    src.fupermissiongp,   -- HLP-2214: Added missing field
                    src.reportedtohcp,   -- HLP-2214: Added missing field
                    src.hcpreported,   -- HLP-2214: Added missing field
                    src.ackpermissionhcp,   -- HLP-2214: Added missing field
                    src.otherdrugs,   -- HLP-2214: Added missing field
                    src.c_1_cn_1,   -- HLP-2214: Added missing field
                    src.c_1_cn_2,   -- HLP-2214: Added missing field
                    src.c_1_cn_3,   -- HLP-2214: Added missing field
                    src.study_arm,   -- HLP-3573: Added missing field
                    src.central_receipt_date,   -- HLP-8144
                    src.study_center,         ----HLP-9366
                    src.study_protocol_num,    ----HLP-9366
                    src.causality_assessment, ----HLP-9366
                    src.study_type_other_id,  ----HLP-9366
                    src.safety_received_date,  ----HLP-9366
                    src.c_5_2_local,  			----HLP-9771			
                    src.c_1_11_2_local,			----HLP-9771
                    src.report_visibility_type,
                    src.study_id,
                    src.dev_report_date,
                    src.dev_mfr_awareness_date,
                    src.dev_adv_event_from_date,
                    src.dev_adv_event_to_date,
                    src.dev_report_next_date,
                    src.dev_mfr_ref_num,
                    src.dev_eudamed_ref_num,
                    src.dev_trend_other_nca_recpt,
                    src.dev_fsca_incident_ref_num,
                    src.dev_fcsa_mfr_internal_num,
                    src.dev_fsca_nca_coordinating,
                    src.dev_nca_name,
                    src.dev_nca_address,
                    src.dev_nca_eudamed_num,
                    src.dev_nca_ref_num,
                    src.dev_report_type,
                    src.dev_subm_required_flag,
                    case
                        when v_revisiononly = 1 then
                            src.c_1_2_raw
                        else
                            to_char(current_timestamp, 'YYYYMMDDHH24MISS')
                    end,  -- HLP-13897 
                    src.fda_c_1_7_1,
                    src.fda_c_1_12,
                    src.fda_c_5_5a,
                    src.fda_c_5_5b,
                    src.fda_c_5_6_r,
                    src.icsr_unblinded_by_user,
                    src.unblinding_date,
                    src.unblinding_reason,
                    src.unblinding_comment,
                    src.unblinding_comment_local
                from
                    gom_e2br3_c src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
        
 
        -- 2. Documents
            insert into gom_e2br3_c_1_6_1_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_1_6_1_r_1,
                tgt.c_1_6_1_r_2,
                tgt.c_1_6_1_r_2_file_name,
                tgt.c_1_6_1_r_2_media_type,
                tgt.c_1_6_1_r_2_doc_type,
                tgt.seq_num
            )
                select
                    gom_e2br3_c_1_6_1_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                  revision,   -- REVISION
                    src.c_1_6_1_r_1,
                    src.c_1_6_1_r_2,
                    src.c_1_6_1_r_2_file_name,
                    src.c_1_6_1_r_2_media_type,
                    src.c_1_6_1_r_2_doc_type,
                    src.seq_num
                from
                    gom_e2br3_c_1_6_1_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 3. Other Case Identifiers
            insert into gom_e2br3_c_1_9_1_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_1_9_1_r_1,
                tgt.c_1_9_1_r_2,
                tgt.seq_num
            )
                select
                    gom_e2br3_c_1_9_1_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                  revision,   -- REVISION
                    src.c_1_9_1_r_1,
                    src.c_1_9_1_r_2,
                    src.seq_num
                from
                    gom_e2br3_c_1_9_1_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 4. Linked Reports
            insert into gom_e2br3_c_1_10_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_1_10_r,
                tgt.seq_num
            )
                select
                    gom_e2br3_c_1_10_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                 revision,   -- REVISION
                    src.c_1_10_r,
                    src.seq_num
                from
                    gom_e2br3_c_1_10_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 5. Primary Source
            insert into gom_e2br3_c_2_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_2_r_1_1,
                tgt.c_2_r_1_2,
                tgt.c_2_r_1_3,
                tgt.c_2_r_1_4,
                tgt.c_2_r_2_1,
                tgt.c_2_r_2_2,
                tgt.c_2_r_2_3,
                tgt.c_2_r_2_4,
                tgt.c_2_r_2_5,
                tgt.c_2_r_2_6,
                tgt.c_2_r_2_7,
                tgt.c_2_r_3,
                tgt.c_2_r_4,
                tgt.c_2_r_5,
                tgt.reporteremailaddress,
                tgt.c_2_r_4_kr_1,
                tgt.seq_num,
                tgt.othercontact,  -- HLP-2214: Added missing fields
                tgt.speciality,  -- HLP-2214: Added missing fields
                tgt.organization_number,   -- HLP-4254: DKMA custom fields
                tgt.intermediary_id, -- NVS-942 + HLP-8402: Consolidation.
                tgt.intermediary_type_id,   -- NVS-942 + HLP-8402: Consolidation.
                tgt.is_reporter_contactable_flag,
                tgt.is_correspondence_contact_flag,
            /* Begin HLP-9367 */
                tgt.initr_role,
                tgt.initr_role_other,
                tgt.initr_fac_report_num,
                tgt.initr_allow_contact,
                tgt.initr_street_num,
                tgt.initr_po_box,
                tgt.initr_alt_fname,
                tgt.initr_alt_lname,
                tgt.initr_alt_email,
                tgt.initr_alt_phone,
                tgt.initr_alt_phone_ext,
                tgt.initr_inform_mdso,
                tgt.mfr_single_reg_num,
                tgt.mfr_address,
                tgt.mfr_building_num,
                tgt.mfr_org_entity_id,
                tgt.ar_single_reg_num,
                tgt.ar_building_num,
                tgt.ar_address,
            /* END HLP-9367 */
                tgt.reporter_fax,                   --HLP-9366
                tgt.reporter_id,                    --HLP-9366
                tgt.report_media,                   --HLP-9366
                tgt.is_reporter_consent_flag,		--HLP-9771
                tgt.is_reporter_contact_fu_flag,    --HLP-9771
                tgt.c_2_r_1_4_local,                --HLP-9771
                tgt.c_2_r_1_2_local,                --HLP-9771
                tgt.c_2_r_2_4_local,                --HLP-9771
                tgt.c_2_r_2_2_local,                --HLP-9771
                tgt.c_2_r_1_3_local,                --HLP-9771
                tgt.c_2_r_1_1_local,                --HLP-9771
                tgt.c_2_r_2_1_local,                --HLP-9771
                tgt.c_2_r_2_7_local,                --HLP-9771
                tgt.c_2_r_2_6_local,                --HLP-9771
                tgt.reporteremailaddress_local,     --HLP-9771
                tgt.mfr_contacted_flag,				--HLP-9771
                tgt.reporter_institution,			--HLP-9771
                tgt.healthcare_facility_name,		--HLP-9771
                tgt.status_reporter,				--HLP-9771
                tgt.other_reporter_type_text,		--HLP-9771
                tgt.submitter_report_role,
                tgt.rept_sent_reg_auth_flag
            )
                select
                    gom_e2br3_c_2_r_seq.nextval id,  -- PK
                    p_new_master_id,   			-- MASTER_ID
                    p_new_revision              revision,   -- REVISION
                    src.c_2_r_1_1,
                    src.c_2_r_1_2,
                    src.c_2_r_1_3,
                    src.c_2_r_1_4,
                    src.c_2_r_2_1,
                    src.c_2_r_2_2,
                    src.c_2_r_2_3,
                    src.c_2_r_2_4,
                    src.c_2_r_2_5,
                    src.c_2_r_2_6,
                    src.c_2_r_2_7,
                    src.c_2_r_3,
                    src.c_2_r_4,
                    src.c_2_r_5,
                    src.reporteremailaddress,
                    src.c_2_r_4_kr_1,
                    src.seq_num,
                    src.othercontact,  -- HLP-2214: Added missing fields
                    src.speciality,  -- HLP-2214: Added missing fields
                    src.organization_number,
                    src.intermediary_id, -- NVS-942 + HLP-8402: Consolidation.
                    src.intermediary_type_id,   -- NVS-942 + HLP-8402: Consolidation.
                    src.is_reporter_contactable_flag,
                    src.is_correspondence_contact_flag,
               /* Begin HLP-9367 */
                    src.initr_role,
                    src.initr_role_other,
                    src.initr_fac_report_num,
                    src.initr_allow_contact,
                    src.initr_street_num,
                    src.initr_po_box,
                    src.initr_alt_fname,
                    src.initr_alt_lname,
                    src.initr_alt_email,
                    src.initr_alt_phone,
                    src.initr_alt_phone_ext,
                    src.initr_inform_mdso,
                    src.mfr_single_reg_num,
                    src.mfr_address,
                    src.mfr_building_num,
                    src.mfr_org_entity_id,
                    src.ar_single_reg_num,
                    src.ar_building_num,
                    src.ar_address,
            /* END HLP-9367 */
                    src.reporter_fax,                   --HLP-9366
                    src.reporter_id,                    --HLP-9366
                    src.report_media,                   --HLP-9366
                    src.is_reporter_consent_flag,		--HLP-9771
                    src.is_reporter_contact_fu_flag,    --HLP-9771
                    src.c_2_r_1_4_local,                --HLP-9771
                    src.c_2_r_1_2_local,                --HLP-9771
                    src.c_2_r_2_4_local,                --HLP-9771
                    src.c_2_r_2_2_local,                --HLP-9771
                    src.c_2_r_1_3_local,                --HLP-9771
                    src.c_2_r_1_1_local,                --HLP-9771
                    src.c_2_r_2_1_local,                --HLP-9771
                    src.c_2_r_2_7_local,                --HLP-9771
                    src.c_2_r_2_6_local,                --HLP-9771
                    src.reporteremailaddress_local,     --HLP-9771
                    src.mfr_contacted_flag,				--HLP-9771
                    src.reporter_institution,			--HLP-9771
                    src.healthcare_facility_name,		--HLP-9771
                    src.status_reporter,				--HLP-9771
                    src.other_reporter_type_text,		--HLP-9771
                    src.submitter_report_role,
                    src.rept_sent_reg_auth_flag
                from
                    gom_e2br3_c_2_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 6. Sender (C3) - no table 
 
        -- 7. Literature Reference
            insert into gom_e2br3_c_4_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_4_r_1,
                tgt.c_4_r_2,
                tgt.c_4_r_2_file_name,
                tgt.c_4_r_2_media_type,
                tgt.attachment_id,
                tgt.seq_num
            )
                select
                    gom_e2br3_c_4_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision              revision,   -- REVISION
                    src.c_4_r_1,
                    src.c_4_r_2,
                    src.c_4_r_2_file_name,
                    src.c_4_r_2_media_type,
                    src.attachment_id,
                    src.seq_num
                from
                    gom_e2br3_c_4_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 8. Study
            insert into gom_e2br3_c_5_1_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.c_5_1_r_1,
                tgt.c_5_1_r_2,
                tgt.c_5_1_r_3,
                tgt.seq_num
            )
                select
                    gom_e2br3_c_5_1_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.c_5_1_r_1,
                    src.c_5_1_r_2,
                    src.c_5_1_r_3,
                    src.seq_num
                from
                    gom_e2br3_c_5_1_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 9. Patient
            insert into gom_e2br3_d tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_2_1,
                tgt.d_2_2a,
                tgt.d_2_2b,
                tgt.d_2_2_1a,
                tgt.d_2_2_1b,
                tgt.d_2_3,
                tgt.d_3,
                tgt.d_4,
                tgt.d_5,
                tgt.d_6,
                tgt.d_7_2,
                tgt.d_7_3,
                tgt.d_9_1,
                tgt.d_9_3,
                tgt.d_1,
                tgt.d_1_1_1,
                tgt.d_1_1_2,
                tgt.d_1_1_3,
                tgt.d_1_1_4,
                tgt.d_10_1,
                tgt.d_10_2_1,
                tgt.d_10_2_2a,
                tgt.d_10_2_2b,
                tgt.d_10_3,
                tgt.d_10_4,
                tgt.d_10_5,
                tgt.d_10_6,
                tgt.d_10_7_2,
                tgt.resultstestsprocedures,
                tgt.patient_company_code,
                tgt.patient_given_name,
                tgt.seq_num,
                tgt.patientethnicity,   -- HLP-2214: Added missing field
                tgt.parentagegroup,   -- HLP-2214: Added missing field
                tgt.d_cn_1,   -- HLP-2214: Added missing field
                tgt.d_cn_3,   -- HLP-2214: Added missing field
                tgt.d_cn_5,   -- HLP-2214: Added missing field
                tgt.d_cn_6,   -- HLP-2214: Added missing field
                tgt.d_cn_2,   -- HLP-2214: Added missing field
                tgt.patient_socialsec_number,   -- HLP-4254: DKMA custom fields
                tgt.parent_socialsec_number,   -- HLP-4254: DKMA custom fields
            /*** BEGIN HLP-9368  ****/
                tgt.imdrf_missing_code_health_effect,
            --TGT.IMPLANT_LEFTRIGHT,
            --TGT.MUSCLE_PLACEMENT,
            --TGT.BREAST_CAPSULECTOMY_FLAG,
            /*** END HLP-9368  ****/
                tgt.d_10_1_local,  --HLP-9366
                tgt.parent_race,  --HLP-9366
                tgt.d_7_3_local,  --HLP-9366
                tgt.corona_confirmed_flag,  --HLP-9366
                tgt.d_1_local,  --HLP-9366
                tgt.incision_site,  --HLP-9366
                tgt.is_pregnant_id,  --HLP-9366
                tgt.d_7_2_local,  --HLP-9366
                tgt.patient_medical_institution_local,  --HLP-9366
                tgt.num_patients_involved,  --HLP-9366
                tgt.patient_pregnancy_description_local,  --HLP-9366
                tgt.preg_due_date,  --HLP-9366
                tgt.preg_num_of_fetus,  --HLP-9366
                tgt.is_pregnant,  --HLP-9366
                tgt.preg_prospective,  --HLP-9366
                tgt.patient_race,  --HLP-9366
                tgt.study_patient_num,  --HLP-9366
                tgt.neonate_del_date,					   --HLP-9771	
                tgt.d_10_7_2_local,							--HLP-9771
                tgt.patient_id,                             --Batch 6 HLP-10004
                tgt.randomization_number,                    --Batch 6 HLP-10004
                tgt.d_5_other,								--HLP-10841
                tgt.d_5_other_local,							--HLP-10841
                tgt.dev_number_of_patients
            )
                select
                    gom_e2br3_d_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision          revision,   -- REVISION
                    src.d_2_1,
                    src.d_2_2a,
                    src.d_2_2b,
                    src.d_2_2_1a,
                    src.d_2_2_1b,
                    src.d_2_3,
                    src.d_3,
                    src.d_4,
                    src.d_5,
                    src.d_6,
                    src.d_7_2,
                    src.d_7_3,
                    src.d_9_1,
                    src.d_9_3,
                    src.d_1,
                    src.d_1_1_1,
                    src.d_1_1_2,
                    src.d_1_1_3,
                    src.d_1_1_4,
                    src.d_10_1,
                    src.d_10_2_1,
                    src.d_10_2_2a,
                    src.d_10_2_2b,
                    src.d_10_3,
                    src.d_10_4,
                    src.d_10_5,
                    src.d_10_6,
                    src.d_10_7_2,
                    src.resultstestsprocedures,
                    src.patient_company_code,
                    src.patient_given_name,
                    src.seq_num,
                    src.patientethnicity,   -- HLP-2214: Added missing field
                    src.parentagegroup,   -- HLP-2214: Added missing field
                    src.d_cn_1,   -- HLP-2214: Added missing field
                    src.d_cn_3,   -- HLP-2214: Added missing field
                    src.d_cn_5,   -- HLP-2214: Added missing field
                    src.d_cn_6,   -- HLP-2214: Added missing field
                    src.d_cn_2,   -- HLP-2214: Added missing field
                    src.patient_socialsec_number,   -- HLP-4254: DKMA custom fields
                    src.parent_socialsec_number,   -- HLP-4254: DKMA custom fields
            /*** BEGIN HLP-9368  ****/
                    src.imdrf_missing_code_health_effect,
            --SRC.IMPLANT_LEFTRIGHT,
            --SRC.MUSCLE_PLACEMENT,
            --SRC.BREAST_CAPSULECTOMY_FLAG,
            /*** END HLP-9368  ****/
                    src.d_10_1_local,  --HLP-9366
                    src.parent_race,  --HLP-9366
                    src.d_7_3_local,  --HLP-9366
                    src.corona_confirmed_flag,  --HLP-9366
                    src.d_1_local,  --HLP-9366
                    src.incision_site,  --HLP-9366
                    src.is_pregnant_id,  --HLP-9366
                    src.d_7_2_local,  --HLP-9366
                    src.patient_medical_institution_local,  --HLP-9366
                    src.num_patients_involved,  --HLP-9366
                    src.patient_pregnancy_description_local,  --HLP-9366
                    src.preg_due_date,  --HLP-9366
                    src.preg_num_of_fetus,  --HLP-9366
                    src.is_pregnant,  --HLP-9366
                    src.preg_prospective,  --HLP-9366
                    src.patient_race,  --HLP-9366
                    src.study_patient_num,  --HLP-9366
                    src.neonate_del_date,					   --HLP-9771	
                    src.d_10_7_2_local,							--HLP-9771
                    src.patient_id,                             --Batch 6 HLP-10004
                    src.randomization_number,                    --Batch 6 HLP-10004
                    src.d_5_other,								--HLP-10841
                    src.d_5_other_local,							--HLP-10841
                    src.dev_number_of_patients
                from
                    gom_e2br3_d src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- HLP-9368 Populate device table:  GOM_E2BR3_D_X_CODE_CHOICE 
		/*
        INSERT INTO GOM_E2BR3_D_X_CODE_CHOICE TGT
        (
                TGT.PATIENT_ID,  
                TGT.CHOICE_VALUE,
                TGT.CHOICE_TYPE_ID, 
                TGT.SEQ_SIGNIFICANCE
         )
        SELECT
                v_src_patient_id,  
                SRC.CHOICE_VALUE,
                SRC.CHOICE_TYPE_ID, 
                SRC.SEQ_SIGNIFICANCE
            FROM GOM_E2BR3_D_X_CODE_CHOICE SRC,  GOM_E2BR3_D D
             WHERE  SRC.PATIENT_ID = D.ID
                AND D.MASTER_ID = p_Master_ID
                AND D.REVISION = p_Revision
        ;
		*/
        -- 10. Patient Age - no table
 
        -- 11. Patient Medical History
            insert into gom_e2br3_d_7_1_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_7_1_r_1a,
                tgt.d_7_1_r_1b,
                tgt.d_7_1_r_1b_pt_code,
                tgt.d_7_1_r_1b_hlt_code,
                tgt.d_7_1_r_1b_hlgt_code,
                tgt.d_7_1_r_1b_soc_code,
                tgt.d_7_1_r_2,
                tgt.d_7_1_r_3,
                tgt.d_7_1_r_4,
                tgt.d_7_1_r_5,
                tgt.d_7_1_r_6,
                tgt.d_7_1_r_5_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                tgt.d_7_1_r_locallang,   -- HLP-4254: DKMA Custom fields
                tgt.seq_num
            )
                select
                    gom_e2br3_d_7_1_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.d_7_1_r_1a,
                    src.d_7_1_r_1b,
                    src.d_7_1_r_1b_pt_code,
                    src.d_7_1_r_1b_hlt_code,
                    src.d_7_1_r_1b_hlgt_code,
                    src.d_7_1_r_1b_soc_code,
                    src.d_7_1_r_2,
                    src.d_7_1_r_3,
                    src.d_7_1_r_4,
                    src.d_7_1_r_5,
                    src.d_7_1_r_6,
                    src.d_7_1_r_5_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                    src.d_7_1_r_locallang,   -- HLP-4254: DKMA Custom fields
                    src.seq_num
                from
                    gom_e2br3_d_7_1_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 12. Patient Past Drug history
            insert into gom_e2br3_d_8_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_8_r_1,
                tgt.d_8_r_2a,
                tgt.d_8_r_2b,
                tgt.d_8_r_3a,
                tgt.d_8_r_3b,
                tgt.d_8_r_4,
                tgt.d_8_r_5,
                tgt.d_8_r_6a,
                tgt.d_8_r_6b,
                tgt.d_8_r_7a,
                tgt.d_8_r_7b,
                tgt.d_8_r_6b_pt_code,
                tgt.d_8_r_6b_hlt_code,
                tgt.d_8_r_6b_hlgt_code,
                tgt.d_8_r_6b_soc_code,
                tgt.d_8_r_7b_pt_code,
                tgt.d_8_r_7b_hlt_code,
                tgt.d_8_r_7b_hlgt_code,
                tgt.d_8_r_7b_soc_code,
                tgt.d_8_r_1_kr_1a,
                tgt.d_8_r_1_kr_1b,
                tgt.whodrug_id,
                tgt.whodrug_version,
                tgt.seq_num,
                tgt.map_reported_term_id,   -- HLP-2214: Added missing fields
                tgt.blinded_derived_flag,   -- HLP-2214: Added missing fields
                tgt.drug_name_override,   -- HLP-2214: Added missing fields
                tgt.mpid_target_override,   -- HLP-2214: Added missing fields
                tgt.phpid_target_override,   -- HLP-2214: Added missing fields
                tgt.black_triangle_flag,   -- HLP-2214: Added missing fields
                tgt.atc_code,   -- HLP-2214: Added missing fields
                tgt.formulation_freetext,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_CODE   -- HLP-2214: Added missing fields
                tgt.d_8_r_1_eu_1_invented_name,
                tgt.d_8_r_1_eu_2_scientific_name,
                tgt.d_8_r_1_eu_3_trademark_name,
                tgt.d_8_r_1_eu_4_strength_name,
                tgt.d_8_r_1_eu_5_form_name,
                tgt.condition_type_id,  				--HLP-9366
                tgt.device_name,  						--HLP-9366
                tgt.d_8_r_1_eu_6_container_name,        --HLP-9366
                tgt.d_8_r_1_eu_8_intended_use,          --HLP-9366
                tgt.formulation_freetext_local,          --HLP-9366
                tgt.d_8_r_1_local,						--HLP-9771
                tgt.idf_jp_mpid,
                tgt.mpd_st_pharm_form_id,
                tgt.who_pharm_form_id
            )
                select
                    gom_e2br3_d_8_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision              revision,   -- REVISION
                    src.d_8_r_1,
                    src.d_8_r_2a,
                    src.d_8_r_2b,
                    src.d_8_r_3a,
                    src.d_8_r_3b,
                    src.d_8_r_4,
                    src.d_8_r_5,
                    src.d_8_r_6a,
                    src.d_8_r_6b,
                    src.d_8_r_7a,
                    src.d_8_r_7b,
                    src.d_8_r_6b_pt_code,
                    src.d_8_r_6b_hlt_code,
                    src.d_8_r_6b_hlgt_code,
                    src.d_8_r_6b_soc_code,
                    src.d_8_r_7b_pt_code,
                    src.d_8_r_7b_hlt_code,
                    src.d_8_r_7b_hlgt_code,
                    src.d_8_r_7b_soc_code,
                    src.d_8_r_1_kr_1a,
                    src.d_8_r_1_kr_1b,
                    src.whodrug_id,
                    src.whodrug_version,
                    src.seq_num,
                    src.map_reported_term_id,   -- HLP-2214: Added missing fields
                    src.blinded_derived_flag,   -- HLP-2214: Added missing fields
                    src.drug_name_override,   -- HLP-2214: Added missing fields
                    src.mpid_target_override,   -- HLP-2214: Added missing fields
                    src.phpid_target_override,   -- HLP-2214: Added missing fields
                    src.black_triangle_flag,   -- HLP-2214: Added missing fields
                    src.atc_code,   -- HLP-2214: Added missing fields
                    src.formulation_freetext,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_CODE   -- HLP-2214: Added missing fields
                    src.d_8_r_1_eu_1_invented_name,
                    src.d_8_r_1_eu_2_scientific_name,
                    src.d_8_r_1_eu_3_trademark_name,
                    src.d_8_r_1_eu_4_strength_name,
                    src.d_8_r_1_eu_5_form_name,
                    src.condition_type_id,  				--HLP-9366
                    src.device_name,  						--HLP-9366
                    src.d_8_r_1_eu_6_container_name,        --HLP-9366
                    src.d_8_r_1_eu_8_intended_use,          --HLP-9366
                    src.formulation_freetext_local,          --HLP-9366
                    src.d_8_r_1_local,						--HLP-9771
                    src.idf_jp_mpid,
                    src.mpd_st_pharm_form_id,
                    src.who_pharm_form_id
                from
                    gom_e2br3_d_8_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 13. Cause of Death
            insert into gom_e2br3_d_9_2_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_9_2_r_1a,
                tgt.d_9_2_r_1b,
                tgt.d_9_2_r_1b_pt_code,
                tgt.d_9_2_r_1b_hlt_code,
                tgt.d_9_2_r_1b_hlgt_code,
                tgt.d_9_2_r_1b_soc_code,
                tgt.d_9_2_r_2,
                tgt.d_9_2_r_2_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                tgt.d_9_2_r_locallang,   -- HLP-4254: DKMA Custom fields
                tgt.seq_num
            )
                select
                    gom_e2br3_d_9_2_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.d_9_2_r_1a,
                    src.d_9_2_r_1b,
                    src.d_9_2_r_1b_pt_code,
                    src.d_9_2_r_1b_hlt_code,
                    src.d_9_2_r_1b_hlgt_code,
                    src.d_9_2_r_1b_soc_code,
                    src.d_9_2_r_2,
                    src.d_9_2_r_2_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                    src.d_9_2_r_locallang,   -- HLP-4254: DKMA Custom fields
                    src.seq_num
                from
                    gom_e2br3_d_9_2_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 14. Autopsy-determined Cause of Death
            insert into gom_e2br3_d_9_4_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_9_4_r_1a,
                tgt.d_9_4_r_1b,
                tgt.d_9_4_r_1b_pt_code,
                tgt.d_9_4_r_1b_hlt_code,
                tgt.d_9_4_r_1b_hlgt_code,
                tgt.d_9_4_r_1b_soc_code,
                tgt.d_9_4_r_2,
                tgt.d_9_4_r_2_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                tgt.d_9_4_r_locallang,   -- HLP-4254: DKMA Custom fields
                tgt.seq_num
            )
                select
                    gom_e2br3_d_9_4_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.d_9_4_r_1a,
                    src.d_9_4_r_1b,
                    src.d_9_4_r_1b_pt_code,
                    src.d_9_4_r_1b_hlt_code,
                    src.d_9_4_r_1b_hlgt_code,
                    src.d_9_4_r_1b_soc_code,
                    src.d_9_4_r_2,
                    src.d_9_4_r_2_local,   -- HLP-4254: DKMA Custom fields + HLP-9366 + HLP-10424
                    src.d_9_4_r_locallang,   -- HLP-4254: DKMA Custom fields
                    src.seq_num
                from
                    gom_e2br3_d_9_4_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 15. Parent - table missing
 
        -- 16. Parent Medical History
            insert into gom_e2br3_d_10_7_1_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_10_7_1_r_1a,
                tgt.d_10_7_1_r_1b,
                tgt.d_10_7_1_r_1b_pt_code,
                tgt.d_10_7_1_r_1b_hlt_code,
                tgt.d_10_7_1_r_1b_hlgt_code,
                tgt.d_10_7_1_r_1b_soc_code,
                tgt.d_10_7_1_r_2,
                tgt.d_10_7_1_r_3,
                tgt.d_10_7_1_r_4,
                tgt.d_10_7_1_r_5,
                tgt.seq_num,
                tgt.d_10_7_1_r_5_local --HLP-9366
            )
                select
                    gom_e2br3_d_10_7_1_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                   revision,   -- REVISION
                    src.d_10_7_1_r_1a,
                    src.d_10_7_1_r_1b,
                    src.d_10_7_1_r_1b_pt_code,
                    src.d_10_7_1_r_1b_hlt_code,
                    src.d_10_7_1_r_1b_hlgt_code,
                    src.d_10_7_1_r_1b_soc_code,
                    src.d_10_7_1_r_2,
                    src.d_10_7_1_r_3,
                    src.d_10_7_1_r_4,
                    src.d_10_7_1_r_5,
                    src.seq_num,
                    src.d_10_7_1_r_5_local --HLP-9366
                from
                    gom_e2br3_d_10_7_1_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
        -- 17. Parent Past Drug History
            insert into gom_e2br3_d_10_8_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.d_10_8_r_1,
                tgt.d_10_8_r_2a,
                tgt.d_10_8_r_2b,
                tgt.d_10_8_r_3a,
                tgt.d_10_8_r_3b,
                tgt.d_10_8_r_4,
                tgt.d_10_8_r_5,
                tgt.d_10_8_r_6a,
                tgt.d_10_8_r_6b,
                tgt.d_10_8_r_7a,
                tgt.d_10_8_r_7b,
                tgt.d_10_8_r_6b_pt_code,
                tgt.d_10_8_r_6b_hlt_code,
                tgt.d_10_8_r_6b_hlgt_code,
                tgt.d_10_8_r_6b_soc_code,
                tgt.d_10_8_r_7b_pt_code,
                tgt.d_10_8_r_7b_hlt_code,
                tgt.d_10_8_r_7b_hlgt_code,
                tgt.d_10_8_r_7b_soc_code,
                tgt.d_10_8_r_1_kr_1a,
                tgt.d_10_8_r_1_kr_1b,
                tgt.whodrug_id,
                tgt.whodrug_version,
                tgt.seq_num,
                tgt.map_reported_term_id,   -- HLP-2214: Added missing fields
                tgt.blinded_derived_flag,   -- HLP-2214: Added missing fields
                tgt.drug_name_override,   -- HLP-2214: Added missing fields
                tgt.mpid_target_override,   -- HLP-2214: Added missing fields
                tgt.phpid_target_override,   -- HLP-2214: Added missing fields
                tgt.black_triangle_flag,   -- HLP-2214: Added missing fields
                tgt.atc_code,   -- HLP-2214: Added missing fields
                tgt.formulation_freetext,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_DRUG_CODE   -- HLP-2214: Added missing fields
                tgt.d_10_8_r_1_eu_1_invented_name,
                tgt.d_10_8_r_1_eu_2_scientific_name,
                tgt.d_10_8_r_1_eu_3_trademark_name,
                tgt.d_10_8_r_1_eu_4_strength_name,
                tgt.d_10_8_r_1_eu_5_form_name,
                tgt.formulation_freetext_local, --HLP-9366
                tgt.d_10_8_r_1_local,			--HLP-9771
                tgt.scientific_code,
                tgt.idf_jp_mpid,
                tgt.d_10_8_r_1_eu_6_container_name,
                tgt.d_10_8_r_1_eu_8_intended_use,
                tgt.mpd_st_pharm_form_id,
                tgt.who_pharm_form_id
            )
                select
                    gom_e2br3_d_10_8_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                 revision,   -- REVISION
                    src.d_10_8_r_1,
                    src.d_10_8_r_2a,
                    src.d_10_8_r_2b,
                    src.d_10_8_r_3a,
                    src.d_10_8_r_3b,
                    src.d_10_8_r_4,
                    src.d_10_8_r_5,
                    src.d_10_8_r_6a,
                    src.d_10_8_r_6b,
                    src.d_10_8_r_7a,
                    src.d_10_8_r_7b,
                    src.d_10_8_r_6b_pt_code,
                    src.d_10_8_r_6b_hlt_code,
                    src.d_10_8_r_6b_hlgt_code,
                    src.d_10_8_r_6b_soc_code,
                    src.d_10_8_r_7b_pt_code,
                    src.d_10_8_r_7b_hlt_code,
                    src.d_10_8_r_7b_hlgt_code,
                    src.d_10_8_r_7b_soc_code,
                    src.d_10_8_r_1_kr_1a,
                    src.d_10_8_r_1_kr_1b,
                    src.whodrug_id,
                    src.whodrug_version,
                    src.seq_num,
                    src.map_reported_term_id,   -- HLP-2214: Added missing fields
                    src.blinded_derived_flag,   -- HLP-2214: Added missing fields
                    src.drug_name_override,   -- HLP-2214: Added missing fields
                    src.mpid_target_override,   -- HLP-2214: Added missing fields
                    src.phpid_target_override,   -- HLP-2214: Added missing fields
                    src.black_triangle_flag,   -- HLP-2214: Added missing fields
                    src.atc_code,   -- HLP-2214: Added missing fields
                    src.formulation_freetext,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_DRUG_CODE   -- HLP-2214: Added missing fields
                    src.d_10_8_r_1_eu_1_invented_name,
                    src.d_10_8_r_1_eu_2_scientific_name,
                    src.d_10_8_r_1_eu_3_trademark_name,
                    src.d_10_8_r_1_eu_4_strength_name,
                    src.d_10_8_r_1_eu_5_form_name,
                    src.formulation_freetext_local, --HLP-9366
                    src.d_10_8_r_1_local,			--HLP-9771
                    src.scientific_code,
                    src.idf_jp_mpid,
                    src.d_10_8_r_1_eu_6_container_name,
                    src.d_10_8_r_1_eu_8_intended_use,
                    src.mpd_st_pharm_form_id,
                    src.who_pharm_form_id
                from
                    gom_e2br3_d_10_8_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;

        end if; -- Selective acceptance
 
 
      --------------------------------------------------
        if p_productandeventmode in ( 0, 2 ) then  
      --------------------------------------------------
 
 
 
           -- 18. Reaction/Event
            insert into gom_e2br3_e tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.e_i_1_1a,
                tgt.e_i_1_1b,
                tgt.e_i_1_2,
                tgt.e_i_2_1a,
                tgt.e_i_2_1b,
                tgt.e_i_2_1b_pt_code,
                tgt.e_i_2_1b_hlt_code,
                tgt.e_i_2_1b_hlgt_code,
                tgt.e_i_2_1b_soc_code,
                tgt.e_i_3_1,
                tgt.e_i_3_2a,
                tgt.e_i_3_2b,
                tgt.e_i_3_2c,
                tgt.e_i_4,
                tgt.e_i_5,
                tgt.e_i_6a,
                tgt.e_i_6b,
                tgt.e_i_7,
                tgt.e_i_8,
                tgt.e_i_3_2d,
                tgt.e_i_3_2e,
                tgt.e_i_3_2f,
                tgt.e_i_9,
                tgt.uuid,
                tgt.e_i_intensity,
                tgt.treatment_possible_flag,
                tgt.treatment_description_text,
                tgt.seq_num,
                tgt.e_i_onset_latency,   -- HLP-2214: Added missing fields
                tgt.seriousnessmild,   -- HLP-2214: Added missing fields
                tgt.seriousnessuncomfortable,   -- HLP-2214: Added missing fields
                tgt.seriousnessaffectlifestyle,   -- HLP-2214: Added missing fields
                tgt.alert_term,   -- HLP-2214: Added missing fields
                tgt.always_serious_term,   -- HLP-2214: Added missing fields
                tgt.sequelae_freetext,   -- HLP-2214: Added missing fields
                tgt.sort_order,   -- HLP-2214: Added missing fields
                tgt.is_infection,   --HLP-9366
                tgt.sequelae_freetext_local,			   --HLP_9771
                tgt.e_i_onset_latency_local,            --HLP_9771
                tgt.treatment_description_text_local,   --HLP_9771
			  -- TGT.E_I_1_2_LOCAL,                      --HLP_9771
                tgt.e_i_intensity_local,                 --HLP_9771
                tgt.treatment_period,
                tgt.symptom,
                tgt.symptom_local,
                tgt.auto_calc_yes_no, --HLP_9771
                tgt.hospital_name,
                tgt.hospital_city,
                tgt.hospital_state,
                tgt.hospitalization_start_date,
                tgt.hospitalization_end_date,
                tgt.hospitalization_duration,
                tgt.hospitalization_duration_unit,
                tgt.hosp_auto_calc_yes_no,
                tgt.meddra_version_override,
                tgt.dev_imdrf_code_missing,
                tgt.dev_corona_confirmed_flag,
                tgt.dev_covid_test_confirmed_flag,
                tgt.dev_covid_test_details,
                tgt.dev_injury_status,
                tgt.dev_summary_flag,
                tgt.dev_summary_count,
                tgt.dev_event_procedure_type,
                tgt.dev_breast_capsulectomy_flag,
                tgt.dev_remedial_action,
                tgt.dev_malfunction_flag,
                tgt.dev_seriousness_flag,
                tgt.dev_mw_report_type,
                tgt.dev_remedial_action_hcf,
                tgt.dev_event_desc,
                tgt.dev_adv_event_flag,
                tgt.dev_receipt_date,
                tgt.dev_incident_classification,
                tgt.dev_event_desc_local,
                tgt.fda_e_i_3_2h,
                tgt.dev_covid_test_details_local
            )
                select
                    gom_e2br3_e_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision          revision,   -- REVISION
                    src.e_i_1_1a,
                    src.e_i_1_1b,
                    src.e_i_1_2,
                    src.e_i_2_1a,
                    src.e_i_2_1b,
                    src.e_i_2_1b_pt_code,
                    src.e_i_2_1b_hlt_code,
                    src.e_i_2_1b_hlgt_code,
                    src.e_i_2_1b_soc_code,
                    src.e_i_3_1,
                    src.e_i_3_2a,
                    src.e_i_3_2b,
                    src.e_i_3_2c,
                    src.e_i_4,
                    src.e_i_5,
                    src.e_i_6a,
                    src.e_i_6b,
                    src.e_i_7,
                    src.e_i_8,
                    src.e_i_3_2d,
                    src.e_i_3_2e,
                    src.e_i_3_2f,
                    src.e_i_9,
                    src.uuid,
                    src.e_i_intensity,
                    src.treatment_possible_flag,
                    src.treatment_description_text,
                    src.seq_num,
                    src.e_i_onset_latency,   -- HLP-2214: Added missing fields
                    src.seriousnessmild,   -- HLP-2214: Added missing fields
                    src.seriousnessuncomfortable,   -- HLP-2214: Added missing fields
                    src.seriousnessaffectlifestyle,   -- HLP-2214: Added missing fields
                    src.alert_term,   -- HLP-2214: Added missing fields
                    src.always_serious_term,   -- HLP-2214: Added missing fields
                    src.sequelae_freetext,   -- HLP-2214: Added missing fields
                    src.sort_order,   -- HLP-2214: Added missing fields
                    src.is_infection,   --HLP-9366
                    src.sequelae_freetext_local,			   --HLP_9771
                    src.e_i_onset_latency_local,            --HLP_9771
                    src.treatment_description_text_local,   --HLP_9771
            -- SRC.E_I_1_2_LOCAL,                      --HLP_9771
                    src.e_i_intensity_local,                 --HLP_9771
                    src.treatment_period,
                    src.symptom,
                    src.symptom_local,
                    src.auto_calc_yes_no,
                    src.hospital_name,
                    src.hospital_city,
                    src.hospital_state,
                    src.hospitalization_start_date,
                    src.hospitalization_end_date,
                    src.hospitalization_duration,
                    src.hospitalization_duration_unit,
                    src.hosp_auto_calc_yes_no,
                    src.meddra_version_override,
                    src.dev_imdrf_code_missing,
                    src.dev_corona_confirmed_flag,
                    src.dev_covid_test_confirmed_flag,
                    src.dev_covid_test_details,
                    src.dev_injury_status,
                    src.dev_summary_flag,
                    src.dev_summary_count,
                    src.dev_event_procedure_type,
                    src.dev_breast_capsulectomy_flag,
                    src.dev_remedial_action,
                    src.dev_malfunction_flag,
                    src.dev_seriousness_flag,
                    src.dev_mw_report_type,
                    src.dev_remedial_action_hcf,
                    src.dev_event_desc,
                    src.dev_adv_event_flag,
                    src.dev_receipt_date,
                    src.dev_incident_classification,
                    src.dev_event_desc_local,
                    src.fda_e_i_3_2h,
                    src.dev_covid_test_details_local
                from
                    gom_e2br3_e src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;

        end if;
 
 
       --------------------------------------------------
        if p_productandeventmode in ( 0, 1 ) then  
       --------------------------------------------------
 
 
         -- 19. Tests
            insert into gom_e2br3_f_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.f_r_1,
                tgt.f_r_2_1,
                tgt.f_r_2_2a,
                tgt.f_r_2_2b,
                tgt.f_r_2_2b_pt_code,
                tgt.f_r_2_2b_hlt_code,
                tgt.f_r_2_2b_hlgt_code,
                tgt.f_r_2_2b_soc_code,
                tgt.f_r_3_1,
                tgt.f_r_3_2,
                tgt.f_r_3_3,
                tgt.f_r_3_4,
                tgt.f_r_4,
                tgt.f_r_5,
                tgt.f_r_6,
                tgt.f_r_7,
                tgt.f_r_4_unit,
                tgt.f_r_5_unit,
                tgt.seq_num,
                tgt.f_r_3_4_local,   --HLP_9771
                tgt.f_r_2_1_local,   --HLP_9771
                tgt.f_r_6_local   	 --HLP_9771			
            )
                select
                    gom_e2br3_f_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision            revision,   -- REVISION
                    src.f_r_1,
                    src.f_r_2_1,
                    src.f_r_2_2a,
                    src.f_r_2_2b,
                    src.f_r_2_2b_pt_code,
                    src.f_r_2_2b_hlt_code,
                    src.f_r_2_2b_hlgt_code,
                    src.f_r_2_2b_soc_code,
                    src.f_r_3_1,
                    src.f_r_3_2,
                    src.f_r_3_3,
                    src.f_r_3_4,
                    src.f_r_4,
                    src.f_r_5,
                    src.f_r_6,
                    src.f_r_7,
                    src.f_r_4_unit,
                    src.f_r_5_unit,
                    src.seq_num,
                    src.f_r_3_4_local,   --HLP_9771
                    src.f_r_2_1_local,   --HLP_9771
                    src.f_r_6_local   	 --HLP_9771	
                from
                    gom_e2br3_f_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;

        end if;
 
      --------------------------------------------------
        if p_productandeventmode in ( 0, 2 ) then  
      --------------------------------------------------
 
         -- 20. Drug
            insert into gom_e2br3_g_k tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.seq_num,
                tgt.g_k_1,
                tgt.g_k_2_2,
                tgt.g_k_2_4,
                tgt.g_k_2_5,
                tgt.g_k_3_1,
                tgt.g_k_3_3,
                tgt.g_k_5a,
                tgt.g_k_5b,
                tgt.g_k_6a,
                tgt.g_k_6b,
                tgt.g_k_8,
                tgt.g_k_11,
                tgt.g_k_3_2,
                tgt.g_k_2_1_1a,
                tgt.g_k_2_1_2b,
                tgt.g_k_2_1_2a,
                tgt.g_k_2_1_1b,
                tgt.product_type,
                tgt.unique_safety_db_product_id,
                tgt.uuid,
                tgt.whodrug_id,
                tgt.g_k_2_1_kr_1a,
                tgt.g_k_2_1_kr_1b,
                tgt.whodrug_version,
                tgt.acute_flag,
                tgt.bioavailability_flag,
                tgt.black_triangle_flag,
                tgt.bt_assessor_flag,
                tgt.controlled_release_flag,
                tgt.drug_name_override,
                tgt.mpid_target_override,
                tgt.phpid_target_override,
                tgt.map_reported_term_id,
                tgt.blinded_derived_flag,
                tgt.sort_order,   -- HLP-2214: Added missing field
                tgt.drugsource,   -- HLP-2214: Added missing field
                tgt.drugsourcetext,   -- HLP-2214: Added missing field
                tgt.formulation_freetext,   -- HLP-2214: Added missing field
                tgt.scientific_code,   -- HLP-2214: Added missing field
            --TGT.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing field
            --TGT.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing field
            --TGT.MIGRATION_DRUG_CODE,   -- HLP-2214: Added missing field
                tgt.g_k_cn_1,   -- HLP-2214: Added missing field
                tgt.g_k_cn_2,   -- HLP-2214: Added missing field
                tgt.g_k_cn_3,   -- HLP-2214: Added missing field
                tgt.g_k_cn_4,   -- HLP-2214: Added missing field
                tgt.g_k_2_2_cn,   -- HLP-2214: Added missing field   
                tgt.g_k_2_2_eu_1_invented_name,
                tgt.g_k_2_2_eu_2_scientific_name,
                tgt.g_k_2_2_eu_3_trademark_name,
                tgt.g_k_2_2_eu_4_strength_name,
                tgt.g_k_2_2_eu_5_form_name,
                tgt.drugsourcetext_local,			--HLP_9771
                tgt.g_k_11_local,                   --HLP_9771
                tgt.g_k_3_3_local,                  --HLP_9771
                tgt.formulation_freetext_local,     --HLP_9771
                tgt.g_k_2_2_local,                   --HLP_9771
                tgt.idf_jp_mpid,
                tgt.fda_g_k_1_a,
                tgt.fda_g_k_10a,
                tgt.who_pharm_form_id,
                tgt.mpd_st_pharm_form_id
            )
                select
                    gom_e2br3_g_k_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision            revision,   -- REVISION
                    src.seq_num,
                    src.g_k_1,
                    src.g_k_2_2,
                    src.g_k_2_4,
                    src.g_k_2_5,
                    src.g_k_3_1,
                    src.g_k_3_3,
                    src.g_k_5a,
                    src.g_k_5b,
                    src.g_k_6a,
                    src.g_k_6b,
                    src.g_k_8,
                    src.g_k_11,
                    src.g_k_3_2,
                    src.g_k_2_1_1a,
                    src.g_k_2_1_2b,
                    src.g_k_2_1_2a,
                    src.g_k_2_1_1b,
                    src.product_type,
                    src.unique_safety_db_product_id,
                    src.uuid,
                    src.whodrug_id,
                    src.g_k_2_1_kr_1a,
                    src.g_k_2_1_kr_1b,
                    src.whodrug_version,
                    src.acute_flag,
                    src.bioavailability_flag,
                    src.black_triangle_flag,
                    src.bt_assessor_flag,
                    src.controlled_release_flag,
                    src.drug_name_override,
                    src.mpid_target_override,
                    src.phpid_target_override,
                    src.map_reported_term_id,
                    src.blinded_derived_flag,
                    src.sort_order,   -- HLP-2214: Added missing field
                    src.drugsource,   -- HLP-2214: Added missing field
                    src.drugsourcetext,   -- HLP-2214: Added missing field
                    src.formulation_freetext,   -- HLP-2214: Added missing field
                    src.scientific_code,   -- HLP-2214: Added missing field
            --SRC.MIGRATION_DRUG_TYPE,   -- HLP-2214: Added missing field
            --SRC.MIGRATION_DRUG_TERM,   -- HLP-2214: Added missing field
            --SRC.MIGRATION_DRUG_CODE,   -- HLP-2214: Added missing field
                    src.g_k_cn_1,   -- HLP-2214: Added missing field
                    src.g_k_cn_2,   -- HLP-2214: Added missing field
                    src.g_k_cn_3,   -- HLP-2214: Added missing field
                    src.g_k_cn_4,   -- HLP-2214: Added missing field
                    src.g_k_2_2_cn,   -- HLP-2214: Added missing field   
                    src.g_k_2_2_eu_1_invented_name,
                    src.g_k_2_2_eu_2_scientific_name,
                    src.g_k_2_2_eu_3_trademark_name,
                    src.g_k_2_2_eu_4_strength_name,
                    src.g_k_2_2_eu_5_form_name,			--HLP_9771
                    src.drugsourcetext_local,			--HLP_9771
                    src.g_k_11_local,                   --HLP_9771
                    src.g_k_3_3_local,                  --HLP_9771
                    src.formulation_freetext_local,     --HLP_9771
                    src.g_k_2_2_local,                   --HLP_9771
                    src.idf_jp_mpid,
                    src.fda_g_k_1_a,
                    src.fda_g_k_10a,
                    src.who_pharm_form_id,
                    src.mpd_st_pharm_form_id
                from
                    gom_e2br3_g_k src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
         -- 21. Drug Substances
            insert into gom_e2br3_g_k_2_3_r tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.g_k_2_3_r_1,
                tgt.g_k_2_3_r_3a,
                tgt.g_k_2_3_r_3b,
                tgt.g_k_2_3_r_2a,
                tgt.g_k_2_3_r_2b,
                tgt.g_k_2_3_r_1_kr_1a,
                tgt.g_k_2_3_r_1_kr_1b,
                tgt.whodrug_id,
                tgt.whodrug_version,
                tgt.substance_name_override,
                tgt.subid_target_override,
                tgt.map_icsr_substance_term_id,
                tgt.seq_num,
                tgt.g_k_2_3_r_1_local		--HLP-9771
            --TGT.MIGRATION_SUBSTANCE_TERM,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_SUBSTANCE_TYPE,   -- HLP-2214: Added missing fields
            --TGT.MIGRATION_SUBSTANCE_CODE   -- HLP-2214: Added missing fields
            )
                select
                    gom_e2br3_g_k_2_3_r_seq.nextval id,  -- PK
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                               product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                  revision,   -- REVISION
                    src.g_k_2_3_r_1,
                    src.g_k_2_3_r_3a,
                    src.g_k_2_3_r_3b,
                    src.g_k_2_3_r_2a,
                    src.g_k_2_3_r_2b,
                    src.g_k_2_3_r_1_kr_1a,
                    src.g_k_2_3_r_1_kr_1b,
                    src.whodrug_id,
                    src.whodrug_version,
                    src.substance_name_override,
                    src.subid_target_override,
                    src.map_icsr_substance_term_id,
                    src.seq_num,
                    src.g_k_2_3_r_1_local      --HLP-9771
            --SRC.MIGRATION_SUBSTANCE_TERM,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_SUBSTANCE_TYPE,   -- HLP-2214: Added missing fields
            --SRC.MIGRATION_SUBSTANCE_CODE   -- HLP-2214: Added missing fields
                from
                    gom_e2br3_g_k_2_3_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
           -- Legacy Device-Drug Combination for LEO/FDA:
           -- HLP-2214: Added missing field
           -- R2 table:  GOM_E2BFDA_B_4_K_20 
            insert into gom_e2bfda_b_4_k_20 tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.b_4_k_2_4_fda_1a,
                tgt.b_4_k_2_4_fda_1b,
                tgt.b_4_k_2_fda_5,
                tgt.b_4_k_2_6_fda_1a,
                tgt.b_4_k_2_6_fda_1b,
                tgt.b_4_k_20_fda_1,
                tgt.b_4_k_20_fda_2,
                tgt.b_4_k_20_fda_3,
                tgt.b_4_k_20_fda_4a,
                tgt.b_4_k_20_fda_4b,
                tgt.b_4_k_20_fda_4c,
                tgt.b_4_k_20_fda_4d,
                tgt.b_4_k_20_fda_4e,
                tgt.b_4_k_20_fda_5,
                tgt.b_4_k_20_fda_6,
                tgt.b_4_k_20_fda_7,
                tgt.b_4_k_20_fda_8,
                tgt.b_4_k_20_fda_9a,
                tgt.b_4_k_20_fda_9b,
                tgt.b_4_k_20_fda_10a,
                tgt.b_4_k_20_fda_10b,
                tgt.b_4_k_20_fda_11a,
                tgt.b_4_k_20_fda_11b,
                tgt.b_4_k_20_fda_12,
                tgt.b_4_k_20_fda_13a,
                tgt.b_4_k_20_fda_13b,
                tgt.b_4_k_20_fda_14_1a,
                tgt.b_4_k_20_fda_14_1b,
                tgt.b_4_k_20_fda_14_1c,
                tgt.b_4_k_20_fda_14_1d,
                tgt.b_4_k_20_fda_14_1e,
                tgt.b_4_k_20_fda_14_1f,
                tgt.b_4_k_20_fda_14_1g,
                tgt.b_4_k_20_fda_14_1h,
                tgt.b_4_k_20_fda_14_1i,
                tgt.b_4_k_20_fda_15,
                tgt.b_4_k_20_fda_17,
                tgt.b_4_k_20_fda_18_1a,
                tgt.b_4_k_20_fda_18_1b,
                tgt.b_4_k_20_fda_18_1c,
                tgt.b_4_k_20_fda_18_1d,
                tgt.b_4_k_20_fda_19_1a,
                tgt.b_4_k_20_fda_19_1b,
                tgt.b_4_k_20_fda_20,
                tgt.seq_num,
                tgt.fda_exemption_number
            )
                select
                    gom_e2bfda_b_4_k_20_seq.nextval id,
                    (
                  -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                     -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                               product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision,    -- REVISION
                    src.b_4_k_2_4_fda_1a,
                    src.b_4_k_2_4_fda_1b,
                    src.b_4_k_2_fda_5,
                    src.b_4_k_2_6_fda_1a,
                    src.b_4_k_2_6_fda_1b,
                    src.b_4_k_20_fda_1,
                    src.b_4_k_20_fda_2,
                    src.b_4_k_20_fda_3,
                    src.b_4_k_20_fda_4a,
                    src.b_4_k_20_fda_4b,
                    src.b_4_k_20_fda_4c,
                    src.b_4_k_20_fda_4d,
                    src.b_4_k_20_fda_4e,
                    src.b_4_k_20_fda_5,
                    src.b_4_k_20_fda_6,
                    src.b_4_k_20_fda_7,
                    src.b_4_k_20_fda_8,
                    src.b_4_k_20_fda_9a,
                    src.b_4_k_20_fda_9b,
                    src.b_4_k_20_fda_10a,
                    src.b_4_k_20_fda_10b,
                    src.b_4_k_20_fda_11a,
                    src.b_4_k_20_fda_11b,
                    src.b_4_k_20_fda_12,
                    src.b_4_k_20_fda_13a,
                    src.b_4_k_20_fda_13b,
                    src.b_4_k_20_fda_14_1a,
                    src.b_4_k_20_fda_14_1b,
                    src.b_4_k_20_fda_14_1c,
                    src.b_4_k_20_fda_14_1d,
                    src.b_4_k_20_fda_14_1e,
                    src.b_4_k_20_fda_14_1f,
                    src.b_4_k_20_fda_14_1g,
                    src.b_4_k_20_fda_14_1h,
                    src.b_4_k_20_fda_14_1i,
                    src.b_4_k_20_fda_15,
                    src.b_4_k_20_fda_17,
                    src.b_4_k_20_fda_18_1a,
                    src.b_4_k_20_fda_18_1b,
                    src.b_4_k_20_fda_18_1c,
                    src.b_4_k_20_fda_18_1d,
                    src.b_4_k_20_fda_19_1a,
                    src.b_4_k_20_fda_19_1b,
                    src.b_4_k_20_fda_20,
                    src.seq_num,
                    src.fda_exemption_number
                from
                    gom_e2bfda_b_4_k_20 src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
            -- HLP-2214: Added missing field
            -- R2 Table:  GOM_E2BFDA_B_4_K_20_FDA_19_R 
            insert into gom_e2bfda_b_4_k_20_fda_19_r tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.b_4_k_20_fda_19_1a,
                tgt.b_4_k_20_fda_19_1b,
                tgt.seq_num
            )
                select
                    gom_e2bfda_b_4_k_20_fda_19_r_seq.nextval id,
                    (
                  -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                     -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                                        product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision,    -- REVISION
                    src.b_4_k_20_fda_19_1a,
                    src.b_4_k_20_fda_19_1b,
                    src.seq_num
                from
                    gom_e2bfda_b_4_k_20_fda_19_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
 
         -- 22. Drug Dosage
            insert into gom_e2br3_g_k_4_r tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.g_k_4_r_6a,
                tgt.g_k_4_r_6b,
                tgt.g_k_4_r_1a,
                tgt.g_k_4_r_1b,
                tgt.g_k_4_r_2,
                tgt.g_k_4_r_3,
                tgt.g_k_4_r_10_1,
                tgt.g_k_4_r_4,
                tgt.g_k_4_r_5,
                tgt.g_k_4_r_9_1,
                tgt.g_k_4_r_8,
                tgt.g_k_4_r_7,
                tgt.g_k_4_r_11_1,
                tgt.g_k_4_r_10_1_codelist,
                tgt.g_k_4_r_11_1_codelist,
                tgt.frequency_b_4_k_5_3,
                tgt.g_k_4_r_9_2a,
                tgt.g_k_4_r_9_2b,
                tgt.g_k_4_r_10_2a,
                tgt.g_k_4_r_10_2b,
                tgt.g_k_4_r_11_2a,
                tgt.g_k_4_r_11_2b,
                tgt.seq_num,
                tgt.g_k_4_r_cn_1,   -- HLP-2214: Added missing fields
                tgt.g_k_4_r_9_1_codelist,   -- HLP-2214: Added missing fields
                tgt.g_k_4_r_9_1_local,  --HLP-9366
                tgt.expiration_date,     --HLP-9366
                tgt.g_k_4_r_8_local,			--HLP_9771
                tgt.g_k_4_r_10_1_local,    	--HLP_9771
                tgt.g_k_4_r_7_local,      		--HLP_9771
                tgt.g_k_4_r_11_1_local,			--HLP_9771
                tgt.daily_dosage,                --HLP-10553
                tgt.auto_calc_yes_no,
                tgt.g_k_4_r_2_temp,
                tgt.who_pharm_form_id,
                tgt.mpd_st_pharm_form_id
            )
                select
                    gom_e2br3_g_k_4_r_seq.nextval id,  -- PK
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                             product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.g_k_4_r_6a,
                    src.g_k_4_r_6b,
                    src.g_k_4_r_1a,
                    src.g_k_4_r_1b,
                    src.g_k_4_r_2,
                    src.g_k_4_r_3,
                    src.g_k_4_r_10_1,
                    src.g_k_4_r_4,
                    src.g_k_4_r_5,
                    src.g_k_4_r_9_1,
                    src.g_k_4_r_8,
                    src.g_k_4_r_7,
                    src.g_k_4_r_11_1,
                    src.g_k_4_r_10_1_codelist,
                    src.g_k_4_r_11_1_codelist,
                    src.frequency_b_4_k_5_3,
                    src.g_k_4_r_9_2a,
                    src.g_k_4_r_9_2b,
                    src.g_k_4_r_10_2a,
                    src.g_k_4_r_10_2b,
                    src.g_k_4_r_11_2a,
                    src.g_k_4_r_11_2b,
                    src.seq_num,
                    src.g_k_4_r_cn_1,   -- HLP-2214: Added missing fields
                    src.g_k_4_r_9_1_codelist,   -- HLP-2214: Added missing fields
                    src.g_k_4_r_9_1_local,  --HLP-9366
                    src.expiration_date,     --HLP-9366
                    src.g_k_4_r_8_local,			--HLP_9771
                    src.g_k_4_r_10_1_local,    	--HLP_9771
                    src.g_k_4_r_7_local,      		--HLP_9771
                    src.g_k_4_r_11_1_local,			--HLP_9771
                    src.daily_dosage,                --HLP-10553
                    src.auto_calc_yes_no,
                    src.g_k_4_r_2_temp,
                    src.who_pharm_form_id,
                    src.mpd_st_pharm_form_id
                from
                    gom_e2br3_g_k_4_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
         -- 23. Drug Indication
            insert into gom_e2br3_g_k_7_r tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.g_k_7_r_1,
                tgt.g_k_7_r_2a,
                tgt.g_k_7_r_2b,
                tgt.seq_num,
                tgt.g_k_7_r_2b_soc_code,   -- HLP-2214: Added missing fields
                tgt.g_k_7_r_2b_hlgt_code,   -- HLP-2214: Added missing fields
                tgt.g_k_7_r_2b_hlt_code,   -- HLP-2214: Added missing fields
                tgt.g_k_7_r_2b_pt_code,   -- HLP-2214: Added missing fields
                tgt.g_k_7_r_1_local       --HLP-9771
            )
                select
                    gom_e2br3_g_k_7_r_seq.nextval id,  -- PK
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                             product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.g_k_7_r_1,
                    src.g_k_7_r_2a,
                    src.g_k_7_r_2b,
                    src.seq_num,
                    src.g_k_7_r_2b_soc_code,   -- HLP-2214: Added missing fields
                    src.g_k_7_r_2b_hlgt_code,   -- HLP-2214: Added missing fields
                    src.g_k_7_r_2b_hlt_code,   -- HLP-2214: Added missing fields
                    src.g_k_7_r_2b_pt_code,   -- HLP-2214: Added missing fields
                    src.g_k_7_r_1_local       --HLP-9771
                from
                    gom_e2br3_g_k_7_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
         -- 24. Drug Reaction/Event
            insert into gom_e2br3_g_k_9_i tgt (
                tgt.id,
                tgt.product_id,
                tgt.event_id,
                tgt.master_id,
                tgt.revision,
                tgt.g_k_9_i_1,
                tgt.g_k_9_i_3_1a,
                tgt.g_k_9_i_3_1b,
                tgt.g_k_9_i_3_2a,
                tgt.g_k_9_i_3_2b,
                tgt.g_k_9_i_4,
                tgt.g_k_9_i_2_r_listedness,
                tgt.g_k_9_i_2_r_3,
                tgt.g_k_9_i_2_r_1,
                tgt.g_k_9_i_2_r_2,
                tgt.ae_dechallenge,
                tgt.ae_rechallenge,
                tgt.aer_dechallenge,
                tgt.aer_rechallenge,
                tgt.g_k_9_i_2_r_2_kr_1,
                tgt.g_k_9_i_2_r_3_kr_1,
                tgt.g_k_9_i_2_r_3_kr_2,
                tgt.seq_num,
                tgt.g_k_9_i_2_r_cn_1,  -- HLP-2214: Added missing fields
                tgt.g_k_9_i_2_r_cn_2,  -- HLP-2214: Added missing fields
                tgt.g_k_9_i_cn_1,  -- HLP-2214: Added missing fields
                tgt.g_k_9_i_cn_2,  -- HLP-2214: Added missing fields
                tgt.g_k_9_i_2_r_2_local,   --HLP-9771
                tgt.dev_event_desc_local, --HLP-10439
                tgt.auto_calc_yes_no
            )
                select
                    gom_e2br3_g_k_9_i_seq.nextval id,  -- PK
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                             product_id,
                    (
               -- Get the new FK Reaction/Event
                        select
                            r.id
                        from
                            gom_e2br3_e r
                        where
                                r.master_id = p_new_master_id
                            and r.revision = p_new_revision
                            and r.seq_num = (
                  -- Get the original Reaction/Event sequence number
                                select
                                    r2.seq_num
                                from
                                    gom_e2br3_e r2
                                where
                                    r2.id = src.event_id
                            )
                    )                             event_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                revision,   -- REVISION
                    src.g_k_9_i_1,
                    src.g_k_9_i_3_1a,
                    src.g_k_9_i_3_1b,
                    src.g_k_9_i_3_2a,
                    src.g_k_9_i_3_2b,
                    src.g_k_9_i_4,
                    src.g_k_9_i_2_r_listedness,
                    src.g_k_9_i_2_r_3,
                    src.g_k_9_i_2_r_1,
                    src.g_k_9_i_2_r_2,
                    src.ae_dechallenge,
                    src.ae_rechallenge,
                    src.aer_dechallenge,
                    src.aer_rechallenge,
                    src.g_k_9_i_2_r_2_kr_1,
                    src.g_k_9_i_2_r_3_kr_1,
                    src.g_k_9_i_2_r_3_kr_2,
                    src.seq_num,
                    src.g_k_9_i_2_r_cn_1,  -- HLP-2214: Added missing fields
                    src.g_k_9_i_2_r_cn_2,  -- HLP-2214: Added missing fields
                    src.g_k_9_i_cn_1,  -- HLP-2214: Added missing fields
                    src.g_k_9_i_cn_2,  -- HLP-2214: Added missing fields
                    src.g_k_9_i_2_r_2_local,   --HLP-9771
                    src.dev_event_desc_local, --HLP-10439
                    src.auto_calc_yes_no
                from
                    gom_e2br3_g_k_9_i src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
         -- 26. Drug Additional info
            insert into gom_e2br3_g_k_10_r tgt (
                tgt.id,
                tgt.product_id,
                tgt.master_id,
                tgt.revision,
                tgt.g_k_10_r,
                tgt.seq_num
            )
                select
                    gom_e2br3_g_k_10_r_seq.nextval id,  -- PK
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.product_id
                            )
                    )                              product_id,
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision                 revision,   -- REVISION
                    src.g_k_10_r,
                    src.seq_num
                from
                    gom_e2br3_g_k_10_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;

        end if;
 
      --------------------------------------------------
        if p_productandeventmode in ( 0, 1 ) then  
      --------------------------------------------------
 
         -- 27. Summary
            insert into gom_e2br3_h tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.h_1,
            --TGT.H_1_LOCAL, 		--HLP_9771
                tgt.h_1_comprehend,
                tgt.h_2,
            --TGT.H_2_LOCAL,		--HLP_9771
                tgt.h_4,
            --TGT.H_4_LOCAL,    	--HLP_9771
                tgt.case_ser_calculated,
                tgt.seq_num,
                tgt.additional_notes --HLP-9366
            )
                select
                    gom_e2br3_h_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision          revision,   -- REVISION
                    src.h_1,
            --SRC.H_1_LOCAL, 		--HLP_9771
                    src.h_1_comprehend,
                    src.h_2,
            --SRC.H_2_LOCAL,		--HLP_9771
                    src.h_4,
            --SRC.H_4_LOCAL,    	--HLP_9771
                    src.case_ser_calculated,
                    src.seq_num,
                    src.additional_notes --HLP-9366
                from
                    gom_e2br3_h src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
         -- 28. Sender Diagnosis
            insert into gom_e2br3_h_3_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.h_3_r_1a,
                tgt.h_3_r_1b,
                tgt.seq_num,
                tgt.h_3_r_1b_pt_code,   -- HLP-2214: Added missing fields
                tgt.h_3_r_1b_llt_code,   -- HLP-2214: Added missing fields
                tgt.h_3_r_1b_hlt_code,   -- HLP-2214: Added missing fields
                tgt.h_3_r_1b_hlgt_code,   -- HLP-2214: Added missing fields
                tgt.h_3_r_1b_soc_code   -- HLP-2214: Added missing fields
            )
                select
                    gom_e2br3_h_3_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision              revision,   -- REVISION
                    src.h_3_r_1a,
                    src.h_3_r_1b,
                    src.seq_num,
                    src.h_3_r_1b_pt_code,   -- HLP-2214: Added missing fields
                    src.h_3_r_1b_llt_code,   -- HLP-2214: Added missing fields
                    src.h_3_r_1b_hlt_code,   -- HLP-2214: Added missing fields
                    src.h_3_r_1b_hlgt_code,   -- HLP-2214: Added missing fields
                    src.h_3_r_1b_soc_code   -- HLP-2214: Added missing fields
                from
                    gom_e2br3_h_3_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
         -- 29. Reporter Comments
            insert into gom_e2br3_h_5_r tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.h_5_r_1a,
                tgt.h_5_r_1b,
                tgt.seq_num,
                tgt.h_5_r_1a_narrative,   -- HLP-2214: Added missing fields
                tgt.h_5_r_1a_sender_comment,   -- HLP-2214: Added missing fields
                tgt.h_5_r_1a_reporter_comment,   -- HLP-2214: Added missing fields
                tgt.additional_comment_narrative  -- HLP-9534
            )
                select
                    gom_e2br3_h_5_r_seq.nextval id,  -- PK
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision              revision,   -- REVISION
                    src.h_5_r_1a,
                    src.h_5_r_1b,
                    src.seq_num,
                    src.h_5_r_1a_narrative,   -- HLP-2214: Added missing fields
                    src.h_5_r_1a_sender_comment,   -- HLP-2214: Added missing fields
                    src.h_5_r_1a_reporter_comment,   -- HLP-2214: Added missing fields
                    src.additional_comment_narrative  -- HLP-9534
                from
                    gom_e2br3_h_5_r src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
		 
		 ---- 29. Drug substace
            insert into gom_e2br3_d_8_r_substance tgt (
                tgt.id,
                tgt.master_id,
                tgt.revision,
                tgt.gom_e2br3_d_8_r_id,
                tgt.seq_num,
                tgt.subid,
                tgt.subid_version,
                tgt.subid_target_override,
                tgt.substance_name,
                tgt.substance_name_override,
                tgt.substance_strength_value,
                tgt.substance_strength_unit,
                tgt.whodrug_id,
                tgt.whodrug_version,
                tgt.map_icsr_substance_term_id,
                tgt.migration_substance_term,
                tgt.migration_substance_type,
                tgt.migration_substance_code,
                tgt.substance_name_local
            )
                select
                    halo.seq_gom_e2br3_d_8_r_substance_pk.nextval id,   -- PK
                    p_new_master_id,   				-- MASTER_ID
                    p_new_revision                                revision,      -- REVISION
                    src.gom_e2br3_d_8_r_id,
                    src.seq_num,
                    src.subid,
                    src.subid_version,
                    src.subid_target_override,
                    src.substance_name,
                    src.substance_name_override,
                    src.substance_strength_value,
                    src.substance_strength_unit,
                    src.whodrug_id,
                    src.whodrug_version,
                    src.map_icsr_substance_term_id,
                    src.migration_substance_term,
                    src.migration_substance_type,
                    src.migration_substance_code,
                    src.substance_name_local
                from
                    gom_e2br3_d_8_r_substance src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;	
 
         --GOM_E2BR3_C_X_REFERENCES Batch 5 and 6
            insert into gom_e2br3_c_x_references tgt (
                tgt.master_id,
                tgt.revision,
                tgt.ref_type,
                tgt.ref_value
            )
                select
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision revision,   -- REVISION
                    src.ref_type,
                    src.ref_value
                from
                    gom_e2br3_c_x_references src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
 
        --GOM_E2BR3_E_X_REFERENCES
            insert into gom_e2br3_e_x_references tgt (
                tgt.master_id,
                tgt.revision,
                tgt.ref_type,
                tgt.ref_value
            )
                select
                    p_new_master_id,   -- MASTER_ID
                    p_new_revision revision,   -- REVISION
                    src.ref_type,
                    src.ref_value
                from
                    gom_e2br3_e_x_references src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
 
 
		-- G_K Device HLP-9971 batch 5 and 6
            insert into gom_e2br3_g_k_device tgt (
                tgt.gom_e2br3_g_k_device_id,
                tgt.master_id,
                tgt.revision,
                tgt.gom_e2br3_g_k_id,
                tgt.dev_class_ivdr_id,
                tgt.dev_class_mdr_id,
                tgt.udi_di,
                tgt.udi_pi,
                tgt.udi_di_basic,
                tgt.udi_di_unit_use,
                tgt.nomenclature_system,
                tgt.nomenclature_system_other,
                tgt.nomenclature_code,
                tgt.nomenclature_code_text,
                tgt.trademark_name,
                tgt.trademark_name_override,
                tgt.product_name,
                tgt.product_name_override,
                tgt.dev_description,
                tgt.dev_description_override,
                tgt.model_num,
                tgt.model_num_override,
                tgt.catalog_ref_num,
                tgt.serial_num,
                tgt.lot_batch_num,
                tgt.devid_target_override,
                tgt.dev_software_ver,
                tgt.dev_firmware_ver,
                tgt.dev_mfr_date,
                tgt.dev_expiry_date,
                tgt.implanted_date_from,
                tgt.implanted_date_to,
                tgt.explanted_date_from,
                tgt.explanted_date_to,
                tgt.implant_facility_name,
                tgt.explant_facility_name,
                tgt.implant_duration_years,
                tgt.implant_duration_days,
                tgt.implant_duration_months,
                tgt.implant_filler,
                tgt.implant_profile,
                tgt.dev_market_date_year,
                tgt.dev_market_date_month,
                tgt.dev_market_date_type,
                tgt.dev_class,
                tgt.dev_class_mdd,
                tgt.dev_class_ivdd,
                tgt.dev_class_mdr,
                tgt.dev_class_ivdr,
                tgt.dev_accessories,
                tgt.dev_associated,
                tgt.ce_mark,
                tgt.certifying_auth,
                tgt.certifying_auth_num,
                tgt.defective_qty,
                tgt.created_date,
                tgt.br_implant_surgeon,
                tgt.br_explant_surgeon,
                tgt.dev_implant_reason,
                tgt.covid_related_flag,
                tgt.ivd_device_desc,
                tgt.nomenclature_ct,
                tgt.device_last_maintained_date,
                tgt.explant_indication,
                tgt.implant_volume,
                tgt.implant_leftright,
                tgt.muscle_placement,
                tgt.catalog_ref_num_override,
                tgt.udi_override,
                tgt.dev_age,
                tgt.dev_age_unit,
                tgt.dev_component_name,
                tgt.dev_serv_by3_party,
                tgt.dev_type,
                tgt.dev_avail_for_eval,
                tgt.dev_current_dev_loc,
                tgt.dev_current_dev_loc_other,
                tgt.dev_operator_at_event,
                tgt.dev_operator_at_event_other,
                tgt.dev_usage,
                tgt.dev_usage_other,
                tgt.dev_patient_remedial_action,
                tgt.last_modified_date,
                tgt.map_reported_device_id,
                tgt.num_of_devices_involved,
                tgt.dev_returned_to_mfr,
                tgt.dev_current_dev_loc_local,
                tgt.dev_current_dev_loc_other_local,
                tgt.dev_mfr_date_local,
                tgt.dev_operator_at_event_local,
                tgt.dev_operator_at_event_other_local,
                tgt.dev_software_ver_local,
                tgt.dev_usage_local,
                tgt.dev_usage_other_local,
                tgt.lot_batch_num_local,
                tgt.udi_di_basic_local,
			--HLP-10553
                tgt.fda_exemption_num,
                tgt.remedial_action_flag,
                tgt.medical_device_info,
                tgt.incision_site,
                tgt.remedial_action_initiated_id,
                tgt.remedial_action_initiated_other,
                tgt.report_type_medwatch,
                tgt.distrib_all_countries_flag,
                tgt.seq_num,
            --HLP-11291
                tgt.dev_imdrf_code_missing,
                tgt.dev_remedial_action_hcf,
                tgt.fda_g_k_12_r_1,
                tgt.fda_g_k_12_r_2_r,
                tgt.fda_g_k_12_r_11_r,
                tgt.fda_e_i_3_2h,
                tgt.fda_g_k_10_1,
                tgt.dev_description_local,
                tgt.nomenclature_system_other_local,
                tgt.ivd_device_desc_local,
                tgt.remedial_action_taken
            )
                select
                    halo.seq_gom_e2br3_g_k_device_pk.nextval gom_e2br3_g_k_device_id,  -- PK
                    p_new_master_id                          master_id,  --MASTER_ID
                    p_new_revision                           revision,   --REVISION
                    (
               -- Get the new FK Drug
                        select
                            d.id
                        from
                            gom_e2br3_g_k d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
                  -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k d2
                                where
                                    d2.id = src.gom_e2br3_g_k_id
                            )
                    )                                        gom_e2br3_g_k_id,
                    src.dev_class_ivdr_id,
                    src.dev_class_mdr_id,
                    src.udi_di,
                    src.udi_pi,
                    src.udi_di_basic,
                    src.udi_di_unit_use,
                    src.nomenclature_system,
                    src.nomenclature_system_other,
                    src.nomenclature_code,
                    src.nomenclature_code_text,
                    src.trademark_name,
                    src.trademark_name_override,
                    src.product_name,
                    src.product_name_override,
                    src.dev_description,
                    src.dev_description_override,
                    src.model_num,
                    src.model_num_override,
                    src.catalog_ref_num,
                    src.serial_num,
                    src.lot_batch_num,
                    src.devid_target_override,
                    src.dev_software_ver,
                    src.dev_firmware_ver,
                    src.dev_mfr_date,
                    src.dev_expiry_date,
                    src.implanted_date_from,
                    src.implanted_date_to,
                    src.explanted_date_from,
                    src.explanted_date_to,
                    src.implant_facility_name,
                    src.explant_facility_name,
                    src.implant_duration_years,
                    src.implant_duration_days,
                    src.implant_duration_months,
                    src.implant_filler,
                    src.implant_profile,
                    src.dev_market_date_year,
                    src.dev_market_date_month,
                    src.dev_market_date_type,
                    src.dev_class,
                    src.dev_class_mdd,
                    src.dev_class_ivdd,
                    src.dev_class_mdr,
                    src.dev_class_ivdr,
                    src.dev_accessories,
                    src.dev_associated,
                    src.ce_mark,
                    src.certifying_auth,
                    src.certifying_auth_num,
                    src.defective_qty,
                    src.created_date,
                    src.br_implant_surgeon,
                    src.br_explant_surgeon,
                    src.dev_implant_reason,
                    src.covid_related_flag,
                    src.ivd_device_desc,
                    src.nomenclature_ct,
                    src.device_last_maintained_date,
                    src.explant_indication,
                    src.implant_volume,
                    src.implant_leftright,
                    src.muscle_placement,
                    src.catalog_ref_num_override,
                    src.udi_override,
                    src.dev_age,
                    src.dev_age_unit,
                    src.dev_component_name,
                    src.dev_serv_by3_party,
                    src.dev_type,
                    src.dev_avail_for_eval,
                    src.dev_current_dev_loc,
                    src.dev_current_dev_loc_other,
                    src.dev_operator_at_event,
                    src.dev_operator_at_event_other,
                    src.dev_usage,
                    src.dev_usage_other,
                    src.dev_patient_remedial_action,
                    src.last_modified_date,
                    src.map_reported_device_id,
                    src.num_of_devices_involved,
                    src.dev_returned_to_mfr,
                    src.dev_current_dev_loc_local,
                    src.dev_current_dev_loc_other_local,
                    src.dev_mfr_date_local,
                    src.dev_operator_at_event_local,
                    src.dev_operator_at_event_other_local,
                    src.dev_software_ver_local,
                    src.dev_usage_local,
                    src.dev_usage_other_local,
                    src.lot_batch_num_local,
                    src.udi_di_basic_local,
			   --HLP-10553
                    src.fda_exemption_num,
                    src.remedial_action_flag,
                    src.medical_device_info,
                    src.incision_site,
                    src.remedial_action_initiated_id,
                    src.remedial_action_initiated_other,
                    src.report_type_medwatch,
                    src.distrib_all_countries_flag,
                    src.seq_num,
               --HLP-11291
                    src.dev_imdrf_code_missing,
                    src.dev_remedial_action_hcf,
                    src.fda_g_k_12_r_1,
                    src.fda_g_k_12_r_2_r,
                    src.fda_g_k_12_r_11_r,
                    src.fda_e_i_3_2h,
                    src.fda_g_k_10_1,
                    src.dev_description_local,
                    src.nomenclature_system_other_local,
                    src.ivd_device_desc_local,
                    src.remedial_action_taken
                from
                    gom_e2br3_g_k_device src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;
 
		--GOM_DEV_MFR_INV
            insert into gom_dev_mfr_inv tgt (
                tgt.gom_dev_mfr_inv_id,
                tgt.gom_e2br3_g_k_device_id,
                tgt.initial_correc_action_narrative,
                tgt.further_investigation_narrative,
                tgt.root_cause_confirmed,
                tgt.risk_reviewed_flag,
                tgt.rationale_no_review,
                tgt.risk_adequate_flag,
                tgt.risk_results,
                tgt.imdrf_missing_code_cause_inv_narrative,
                tgt.imdrf_missing_comp_codes_narrative,
                tgt.corrective_action_narrative,
                tgt.corrective_action_schedule_narrative,
                tgt.final_comments_narrative,
                tgt.root_causes,
                tgt.master_id,
                tgt.revision,
                tgt.internal_outcome,
                tgt.internal_outcome_notes,
                tgt.prelim_analysis,
                tgt.reason_non_eval,
                tgt.other_reason_non_eval,
                tgt.corrective_action,
                tgt.dev_eval_by_mfr,
                tgt.investigation_completed_flag,
                tgt.ptc_id_device,
                tgt.proc_causality_reported,
                tgt.proc_causality_company,
                tgt.reportable_malfunction_flag,
                tgt.intervention_required_flag,
                tgt.ptc_flag,
                tgt.why_not_reportable,
                tgt.seq_num,
                tgt.created_date,
                tgt.prelim_analysis_local,
                tgt.initial_correc_action_narrative_local,
                tgt.further_investigation_narrative_local,
                tgt.corrective_action_local,
                tgt.corrective_action_narrative_local,
                tgt.corrective_action_schedule_narrative_local,
                tgt.root_causes_local,
                tgt.why_not_reportable_local,
                tgt.rationale_no_review_local,
                tgt.risk_results_local,
                tgt.reason_non_eval_local,
                tgt.other_reason_non_eval_local,
                tgt.internal_outcome_notes_local,
                tgt.final_comments_narrative_local
            )
                select
                    halo.seq_gom_dev_mfr_inv_pk.nextval,   -- PK  
                    (
            -- Get the new FK Drug
                        select
                            d.gom_e2br3_g_k_device_id
                        from
                            gom_e2br3_g_k_device d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
               -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k_device d2
                                where
                                    d2.gom_e2br3_g_k_device_id = src.gom_e2br3_g_k_device_id
                            )
                    )              gom_e2br3_g_k_device_id, --FK
                    src.initial_correc_action_narrative,
                    src.further_investigation_narrative,
                    src.root_cause_confirmed,
                    src.risk_reviewed_flag,
                    src.rationale_no_review,
                    src.risk_adequate_flag,
                    src.risk_results,
                    src.imdrf_missing_code_cause_inv_narrative,
                    src.imdrf_missing_comp_codes_narrative,
                    src.corrective_action_narrative,
                    src.corrective_action_schedule_narrative,
                    src.final_comments_narrative,
                    src.root_causes,
                    p_new_master_id,   				-- MASTER_ID
                    p_new_revision revision,      -- REVISION 
                    src.internal_outcome,
                    src.internal_outcome_notes,
                    src.prelim_analysis,
                    src.reason_non_eval,
                    src.other_reason_non_eval,
                    src.corrective_action,
                    src.dev_eval_by_mfr,
                    src.investigation_completed_flag,
                    src.ptc_id_device,
                    src.proc_causality_reported,
                    src.proc_causality_company,
                    src.reportable_malfunction_flag,
                    src.intervention_required_flag,
                    src.ptc_flag,
                    src.why_not_reportable,
                    src.seq_num,
                    src.created_date,
                    src.prelim_analysis_local,
                    src.initial_correc_action_narrative_local,
                    src.further_investigation_narrative_local,
                    src.corrective_action_local,
                    src.corrective_action_narrative_local,
                    src.corrective_action_schedule_narrative_local,
                    src.root_causes_local,
                    src.why_not_reportable_local,
                    src.rationale_no_review_local,
                    src.risk_results_local,
                    src.reason_non_eval_local,
                    src.other_reason_non_eval_local,
                    src.internal_outcome_notes_local,
                    src.final_comments_narrative_local
                from
                    gom_dev_mfr_inv src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;	
		 
		 ----GOM_DEV_MFR_INV_CODE_CHOICE		
            insert into gom_dev_mfr_inv_code_choice tgt (
                tgt.gom_dev_mfr_inv_code_choice_id,
                tgt.gom_dev_mfr_inv_id,
                tgt.code_choice_value,
                tgt.code_choice_type_id,
                tgt.seq_significance
            )
                select
                    halo.seq_gom_dev_mfr_inv_code_choice_pk.nextval id,   -- PK
                    (
            -- Get the new FK Drug
                        select
                            d.gom_dev_mfr_inv_id
                        from
                            gom_dev_mfr_inv d
                        where
                                d.master_id = p_new_master_id
                            and d.revision = p_new_revision
                            and d.seq_num = (
               -- Get the original Drug sequence number
                                select
                                    d2.seq_num
                                from
                                    gom_dev_mfr_inv d2
                                where
                                    d2.gom_dev_mfr_inv_id = src.gom_dev_mfr_inv_id
                            )
                    )                                               gom_dev_mfr_inv_id, --FK
                    src.code_choice_value,
                    src.code_choice_type_id,
                    src.seq_significance
                from
                    gom_dev_mfr_inv_code_choice src,
                    gom_dev_mfr_inv             gdmi
                where
                        src.gom_dev_mfr_inv_id = gdmi.gom_dev_mfr_inv_id
                    and gdmi.master_id = p_master_id
                    and gdmi.revision = p_revision;
		 
         
         
         
		 ----GOM_DEV_DISTRIB_COUNTRY		
            insert into gom_dev_distrib_country tgt (
                tgt.gom_dev_distrib_country_id, --HALO.SEQ_GOM_DEV_DISTRIB_COUNTRY_PK.nextVal
                tgt.gom_e2br3_g_k_device_id,
                tgt.country_region_type_id,
                tgt.country_value
            )
                select
                    halo.seq_gom_dev_distrib_country_pk.nextval id,   -- PK
                    (
                        select
                            gom_e2br3_g_k_device_id
                        from
                            gom_e2br3_g_k_device gkd1
                        where
                                gkd1.master_id = p_new_master_id
                            and gkd1.revision = p_new_revision
                            and gkd1.seq_num = (
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k_device d2
                                where
                                    d2.gom_e2br3_g_k_device_id = src.gom_e2br3_g_k_device_id
                            )
                    )                                           gom_e2br3_g_k_device_id, --FK
                    src.country_region_type_id,
                    src.country_value
                from
                    gom_dev_distrib_country src,
                    gom_e2br3_g_k_device    gkd2
                where
                        src.gom_e2br3_g_k_device_id = gkd2.gom_e2br3_g_k_device_id
                    and gkd2.master_id = p_master_id
                    and gkd2.revision = p_revision;
 
		 ----GOM_DEV_NB_NUM		
            insert into gom_dev_nb_num tgt (
                tgt.gom_dev_nb_num_id,
                tgt.gom_e2br3_g_k_device_id,
                tgt.dev_nb_type_id,
                tgt.nb_num_value
            )
                select
                    halo.seq_gom_dev_nb_num_pk.nextval id,   -- PK
                    (
                        select
                            gom_e2br3_g_k_device_id
                        from
                            gom_e2br3_g_k_device gkd3
                        where
                                gkd3.master_id = p_new_master_id
                            and gkd3.revision = p_new_revision
                            and gkd3.seq_num = (
                                select
                                    d2.seq_num
                                from
                                    gom_e2br3_g_k_device d2
                                where
                                    d2.gom_e2br3_g_k_device_id = src.gom_e2br3_g_k_device_id
                            )
                    )                                  gom_e2br3_g_k_device_id, --FK
                    src.dev_nb_type_id,
                    src.nb_num_value
                from
                    gom_dev_nb_num       src,
                    gom_e2br3_g_k_device gkd4
                where
                        src.gom_e2br3_g_k_device_id = gkd4.gom_e2br3_g_k_device_id
                    and gkd4.master_id = p_master_id
                    and gkd4.revision = p_revision;	
		 
		 ---- Event Adjudication batch 10
            insert into gom_event_adjudication tgt (
                tgt.gom_event_adjudication_id,
                tgt.master_id,
                tgt.revision,
                tgt.seq_num,
                tgt.event_adjudication_result,
                tgt.grade
            )
                select
                    halo.seq_gom_event_adjudication_pk.nextval id,   -- PK
                    p_new_master_id,   				-- MASTER_ID
                    p_new_revision                             revision,      -- REVISION                  
                    src.seq_num,
                    src.event_adjudication_result,
                    src.grade
                from
                    gom_event_adjudication src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;	
		 
		                
		 -- Gom Study table batch 10

        --  INSERT
        --  INTO GOM_STUDY TGT
        --  (
		-- 	TGT.GOM_STUDY_ID,              
		-- 	TGT.MASTER_ID,                
		-- 	TGT.REVISION,                  
		-- 	TGT.STATUS,                    
		-- 	TGT.PHASE,                     
		-- 	TGT.START_DATE,                
		-- 	TGT.END_PLANNED_DATE,          
		-- 	TGT.END_DATE,                  
		-- 	TGT.SPONSOR_NAME,              
		-- 	TGT.TERRITORY_NOTES,           
		-- 	TGT.OBJECTIVES,                
		-- 	TGT.KEYWORDS,                  
		-- 	TGT.FOCUS,                     
		-- 	TGT.ENROLMENT,                 
		-- 	TGT.PROTOCOL_NUM,              
		-- 	TGT.PROTOCOL_TITLE,            
		-- 	TGT.PROJECT_ID,                
		-- 	TGT.TRIAL_IDENTIFIER,          
		-- 	TGT.API,                       
		-- 	TGT.API_NOTES,                 
		-- 	TGT.DRUG_IDENTIFIER,           
		-- 	TGT."PASS",                    
		-- 	TGT.PASS_EU,                   
		-- 	TGT.PAES,                      
		-- 	TGT.BLINDING_TYPE,             
		-- 	TGT.BLINDING_STATUS,           
		-- 	TGT.STUDY_TYPE_ID,             
		-- 	TGT.OTHER_STUDY_TYPE        
   		--  )
        --  SELECT
        --     HALO.SEQ_GOM_STUDY_PK.nextVal   ID,   -- PK
		-- 	p_New_Master_ID,   				-- MASTER_ID
        --     p_New_Revision   REVISION,      -- REVISION                  
		-- 	SRC.STATUS,                    
		-- 	SRC.PHASE,                     
		-- 	SRC.START_DATE,                
		-- 	SRC.END_PLANNED_DATE,          
		-- 	SRC.END_DATE,                  
		-- 	SRC.SPONSOR_NAME,              
		-- 	SRC.TERRITORY_NOTES,           
		-- 	SRC.OBJECTIVES,                
		-- 	SRC.KEYWORDS,                  
		-- 	SRC.FOCUS,                     
		-- 	SRC.ENROLMENT,                 
		-- 	SRC.PROTOCOL_NUM ,             
		-- 	SRC.PROTOCOL_TITLE,            
		-- 	SRC.PROJECT_ID,                
		-- 	SRC.TRIAL_IDENTIFIER,          
		-- 	SRC.API,                       
		-- 	SRC.API_NOTES,                 
		-- 	SRC.DRUG_IDENTIFIER,           
		-- 	SRC."PASS",                    
		-- 	SRC.PASS_EU,                   
		-- 	SRC.PAES,                      
		-- 	SRC.BLINDING_TYPE,             
		-- 	SRC.BLINDING_STATUS,           
		-- 	SRC.STUDY_TYPE_ID,             
		-- 	SRC.OTHER_STUDY_TYPE         
		--  FROM  GOM_STUDY SRC
        --  WHERE SRC.MASTER_ID = p_Master_ID
        --  AND   SRC.REVISION = p_Revision;		 
            insert into gom_dev_similar_incidents tgt (
                tgt.gom_dev_similar_incidents_id,
                tgt.master_id,
                tgt.revision,
                tgt.event_id,
                tgt.other_repg_codes_text,
                tgt.md_codes_choice1_code,
                tgt.md_codes_choice1_term,
                tgt.root_cause_codes_choice1_code,
                tgt.root_cause_codes_choice1_term,
                tgt.other_in_house_codes,
                tgt.other_in_house_codes_text,
                tgt.other_repg_codes_flag,
                tgt.similar_variant,
                tgt.similar_variant_details,
                tgt.number_based_on,
                tgt.number_based_on_other_narrative,
                tgt.how_were_determined,
                tgt.imdrf_codes_annex_a_flag,
                tgt.imdrf_codes_annex_c_flag,
                tgt.similar_variant_details_local,
                tgt.number_based_on_other_narrative_local,
                tgt.how_were_determined_local
            )
                select
                    halo.seq_gom_dev_similar_incidents_pk.nextval,
                    p_new_master_id,
                    p_new_revision,
                    (
               -- Get the new FK Reaction/Event
                        select
                            r.id
                        from
                            gom_e2br3_e r
                        where
                                r.master_id = p_new_master_id
                            and r.revision = p_new_revision
                            and r.seq_num = (
                  -- Get the original Reaction/Event sequence number
                                select
                                    r2.seq_num
                                from
                                    gom_e2br3_e r2
                                where
                                    r2.id = src.event_id
                            )
                    ) event_id,
                    src.other_repg_codes_text,
                    src.md_codes_choice1_code,
                    src.md_codes_choice1_term,
                    src.root_cause_codes_choice1_code,
                    src.root_cause_codes_choice1_term,
                    src.other_in_house_codes,
                    src.other_in_house_codes_text,
                    src.other_repg_codes_flag,
                    src.similar_variant,
                    src.similar_variant_details,
                    src.number_based_on,
                    src.number_based_on_other_narrative,
                    src.how_were_determined,
                    src.imdrf_codes_annex_a_flag,
                    src.imdrf_codes_annex_c_flag,
                    src.similar_variant_details_local,
                    src.number_based_on_other_narrative_local,
                    src.how_were_determined_local
                from
                    gom_dev_similar_incidents src
                where
                        src.master_id = p_master_id
                    and src.revision = p_revision;

        end if;

        insert into gom_event_listedness tgt (
            tgt.master_id,
            tgt.revision,
            tgt.product_id,
            tgt.event_id,
            tgt.license_id,
            tgt.datasheet_name,
            tgt.assessment
        )
            select
                p_new_master_id,
                p_new_revision,
                (
        -- Get the new FK Drug
                    select
                        d.id
                    from
                        gom_e2br3_g_k d
                    where
                            d.master_id = p_new_master_id
                        and d.revision = p_new_revision
                        and d.seq_num = (
        -- Get the original Drug sequence number
                            select
                                d2.seq_num
                            from
                                gom_e2br3_g_k d2
                            where
                                d2.id = src.product_id
                        )
                ) product_id,
                (
        -- Get the new FK Reaction/Event
                    select
                        r.id
                    from
                        gom_e2br3_e r
                    where
                            r.master_id = p_new_master_id
                        and r.revision = p_new_revision
                        and r.seq_num = (
        -- Get the original Reaction/Event sequence number
                            select
                                r2.seq_num
                            from
                                gom_e2br3_e r2
                            where
                                r2.id = src.event_id
                        )
                ) event_id,
                src.license_id,
                src.datasheet_name,
                src.assessment
            from
                gom_event_listedness src
            where
                    src.master_id = p_master_id
                and src.revision = p_revision;

        log_debug('CLONE_ICSR', 'END');
 
      -- All good - now commit!
        commit;
        return v_new_icsr_pk;
    exception
        when others then
         -- Log Error
            raise;
            rollback to pre_clone_icsr;
            log_error('CLONE_ICSR',
                      'Unhandled exception: for record id '
                      || p_master_id
                      || ' '
                      || 'p_revision '
                      || p_revision
                      || ' '
                      || 'p_new_record_id '
                      || p_new_master_id
                      || ' '
                      || 'p_new_revision '
                      || p_new_revision
                      || ' '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
    end clone_icsr;

    procedure translate_icsr (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('TRANSLATE_ICSR', 'BEGIN');
        update gom_e2br3_d tgt
        set
            tgt.d_10_1 = nvl(tgt.d_10_1,
                             gom_translate_ws(inputtext => trim(tgt.d_10_1_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_10_1 is null;

        update gom_e2br3_d tgt
        set
            tgt.d_1 = nvl(tgt.d_1,
                          gom_translate_ws(inputtext => trim(tgt.d_1_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_1 is null;

        update gom_e2br3_d tgt
        set
            tgt.d_7_2 = nvl(tgt.d_7_2,
                            gom_translate_ws(inputtext => trim(tgt.d_7_2_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_7_2 is null;

        update gom_e2br3_d tgt
        set
            tgt.d_7_3 = nvl(tgt.d_7_3,
                            gom_translate_ws(inputtext => trim(tgt.d_7_3_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_7_3 is null;
 
--      UPDATE GOM_E2BR3_D TGT SET
--         TGT.PATIENT_MEDICAL_INSTITUTION = NVL(TGT.PATIENT_MEDICAL_INSTITUTION, GOM_TRANSLATE_WS(inputtext => TRIM(TGT.PATIENT_MEDICAL_INSTITUTION_LOCAL)))
--      WHERE TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision
--      AND   TGT.PATIENT_MEDICAL_INSTITUTION IS NULL;
--
--      UPDATE GOM_E2BR3_D TGT SET
--         TGT.PATIENT_PREGNANCY_DESCRIPTION = NVL(TGT.PATIENT_PREGNANCY_DESCRIPTION, GOM_TRANSLATE_WS(inputtext => TRIM(TGT.PATIENT_PREGNANCY_DESCRIPTION_LOCAL)))
--      WHERE TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision
--      AND   TGT.PATIENT_PREGNANCY_DESCRIPTION IS NULL;
        update gom_e2br3_d_8_r tgt
        set
            tgt.formulation_freetext = nvl(tgt.formulation_freetext,
                                           gom_translate_ws(inputtext => trim(tgt.formulation_freetext_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.formulation_freetext is null;
 
-- DL: Why is Pharm Form on PRPD but not on DRUG/PTPD?
--      UPDATE GOM_E2BR3_D_8_R TGT SET
--         TGT.PHARM_FORM_TEXT = NVL(TGT.PHARM_FORM_TEXT, GOM_TRANSLATE_WS(inputtext => TRIM(TGT.PHARM_FORM_TEXT_LOCAL)))
--      WHERE TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision
--      AND   TGT.PHARM_FORM_TEXT IS NULL;
        update gom_e2br3_d_9_2_r tgt
        set
            tgt.d_9_2_r_2 = nvl(tgt.d_9_2_r_2,
                                gom_translate_ws(inputtext => trim(tgt.d_9_2_r_2_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_9_2_r_2 is null;
 
--      UPDATE GOM_E2BR3_D_9_2_R TGT SET
--         TGT.D_9_4_R_2 = NVL(TGT.D_9_4_R_2, GOM_TRANSLATE_WS(inputtext => TRIM(TGT.D_9_4_R_2_LOCAL)))
--      WHERE TGT.MASTER_ID = p_Master_ID
--      AND   TGT.REVISION = p_Revision
--      AND   TGT.D_9_4_R_2 IS NULL;
        update gom_e2br3_d_7_1_r tgt
        set
            tgt.d_7_1_r_5 = nvl(tgt.d_7_1_r_5,
                                gom_translate_ws(inputtext => trim(tgt.d_7_1_r_5_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_7_1_r_5 is null;

        update gom_e2br3_d_10_7_1_r tgt
        set
            tgt.d_10_7_1_r_5 = nvl(tgt.d_10_7_1_r_5,
                                   gom_translate_ws(inputtext => trim(tgt.d_10_7_1_r_5_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.d_10_7_1_r_5 is null;

        update gom_e2br3_d_10_8_r tgt
        set
            tgt.formulation_freetext = nvl(tgt.formulation_freetext,
                                           gom_translate_ws(inputtext => trim(tgt.formulation_freetext_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.formulation_freetext is null;

        update gom_e2br3_g_k tgt
        set
            tgt.g_k_2_2 = nvl(tgt.g_k_2_2,
                              gom_translate_ws(inputtext => trim(tgt.g_k_2_2_cn)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.g_k_2_2 is null;

        update gom_e2br3_g_k_4_r tgt
        set
            tgt.g_k_4_r_9_1 = nvl(tgt.g_k_4_r_9_1,
                                  gom_translate_ws(inputtext => trim(tgt.g_k_4_r_9_1_local)))
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision
            and tgt.g_k_4_r_9_1 is null;

        log_debug('TRANSLATE_ICSR', 'END');
    end translate_icsr;

    procedure truncate_all_bulk is
        v_delete_ts timestamp;
        v_rowcount  number;
    begin
        log_debug('TRUNCATE_ALL_BULK', 'BEGIN');
 
      -- Disable triggers first to avoid any cascades
        log_debug('TRUNCATE_ALL_BULK', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_WF_TASK_INSTANCE');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
        v_delete_ts := current_timestamp;
 
      -- Delete from core tables
 
      -- GOM_PROCESS_MASTER directly related to ICSRs
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER whose parent is an ICSR
        log_debug('TRUNCATE_ALL_BULK', 'Deleting Correspondence records which are parents of ICSR records from GOM_PROCESS_MASTER...'
        );
        delete from gom_process_master tgt
        where
                master_coreprocess = 1
            and not exists (
         /* Parent is no longer present */
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_parent_id
            )
            and exists (
         /* Correspondence */
                select
                    1
                from
                    gom_wf wf
                where
                        wf.wf_type = 2
                    and tgt.master_wf_id = wf.wf_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted Correspondence records which are parents of ICSR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_DELETE_LOG...');
        delete from gom_process_master_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_CHILD
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_CHILD...');
        delete from gom_process_child tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        a.master_id = tgt.child_id
                    and a.revision = tgt.child_revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_CHILD...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_CHILD_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_CHILD_DELETE_LOG...');
        delete from gom_process_child_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_child gpc
                where
                    gpc.rowid = tgt.rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_CHILD_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_LINKED_RECORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS...');
        delete from gom_process_master_linked_records tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG...');
        delete from gom_process_master_linked_records_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master_linked_records gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_X_TERRITORY
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_TERRITORY...');
        delete from gom_process_master_x_territory tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.gxt_master_id = a.master_id
                    and tgt.gxt_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_TERRITORY...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG...');
        delete from gom_process_master_x_territory_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master_x_territory gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_X_KEYWORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_X_KEYWORDS...');
        delete from gom_process_master_x_keywords tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                    tgt.master_id = a.master_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_X_KEYWORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_MASTER_METADATA
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_MASTER_METADATA...');
        delete from gom_master_metadata tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.master_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_MASTER_METADATA...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_MASTER_METADATA_DELETE_LOG
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_MASTER_METADATA_DELETE_LOG...');
        delete from gom_master_metadata_delete_log tgt
        where
            not exists (
                select
                    1
                from
                    gom_master_metadata gpm
                where
                    gpm.rowid = tgt.deleted_rowid
            )
                and tgt.deleted_timestamp >= v_delete_ts;

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_MASTER_METADATA_DELETE_LOG...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_WF_TASK_INSTANCE
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_WF_TASK_INSTANCE...');
        delete from gom_wf_task_instance tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.wf_task_processrecordid = a.master_id
                    and tgt.process_record_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_WF_TASK_INSTANCE...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_AUDIT_CHARS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_AUDIT_CHARS...');
        delete from gom_audit_chars tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.process_record_id = a.master_id
                    and tgt.record_version = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_AUDIT_CHARS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- GOM_PROCESS_MASTER_TEMP_AUDIT
        log_debug('TRUNCATE_ALL_BULK', 'Deleting ICSR records from GOM_PROCESS_MASTER_TEMP_AUDIT...');
        delete from gom_process_master_temp_audit tgt
        where
            exists (
                select
                    1
                from
                    gom_e2br3_c a
                where
                        tgt.master_id = a.master_id
                    and tgt.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted ICSR records from GOM_PROCESS_MASTER_TEMP_AUDIT...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
 
      -- Truncate tables
        log_debug('TRUNCATE_ALL_BULK', 'Truncating ICSR Tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BFDA_B_4_K_20',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BFDA_B_4_K_20_FDA_19_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ACK_IMP_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ARGUS_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_10_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_6_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_1_9_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_2_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_C_5_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_10_7_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_10_8_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_7_1_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_8_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_9_2_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_D_9_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_E',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_E_MIG_GTT',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_F_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_10_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_2_3_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_4_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_7_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_G_K_9_I',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H_3_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_H_5_R',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ICSR_JSON_IMPORT_LOG',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'GOM_E2BR3_ICSR_MESSAGE_QUEUE',
            p_purge        => true,
            p_drop_storage => true
        );
 
      -- Analyze Tables
        log_debug('TRUNCATE_ALL_BULK', 'Analyzing Tables...');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER');
        halo_db_util.analyze_table('GOM_PROCESS_CHILD');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.analyze_table('GOM_MASTER_METADATA');
        halo_db_util.analyze_table('GOM_WF_TASK_INSTANCE');
        halo_db_util.analyze_table('GOM_AUDIT_CHARS');
        halo_db_util.analyze_table('GOM_PROCESS_MASTER_TEMP_AUDIT');
 
      -- Enable triggers
        log_debug('TRUNCATE_ALL_BULK', 'Enabling Triggers...');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_WF_TASK_INSTANCE');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_AUDIT_CHARS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_TEMP_AUDIT');
 
      -- Delete coding maps not required

        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_8_R)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_d_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_8_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_10_8_R)...');
        delete map_reported_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_d_10_8_r d
                where
                    d.map_reported_term_id = tgt.map_reported_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_D_10_8_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
        log_debug('TRUNCATE_ALL_BULK', 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K_2_3_R)...');
        delete map_icsr_substance_term tgt
        where
            not exists (
                select
                    1
                from
                    gom_e2br3_g_k_2_3_r s
                where
                    s.map_icsr_substance_term_id = tgt.map_icsr_substance_term_id
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleting records from MAP_REPORTED_TERM (used by GOM_E2BR3_G_K_2_3_R)...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;
 
      -- Defrag 
      --HALO_DB_UTIL.DEFRAG_TBL ('GOM_PROCESS_MASTER');

        log_debug('TRUNCATE_ALL_BULK', 'END');
    exception
        when others then
         -- Log Error
            log_error('TRUNCATE_ALL_BULK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         -- Make the caller aware
            raise;
    end truncate_all_bulk;

    procedure do_idx is
    begin
 
      -- TODO!
      --CREATE INDEX HALO.IDX_GOM_E2BR3_G_K_4_R_10_1 ON HALO.GOM_E2BR3_G_K_4_R (UPPER(G_K_4_R_10_1));
        null;
    end do_idx;

end icsr_management;
/

