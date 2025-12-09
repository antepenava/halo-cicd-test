-- liquibase formatted sql
-- changeset HALO:1764246289298 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_management.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_management.sql:null:4b64a8f4cae0561506a2013ae79da4a0b6f49dd2:create

create or replace package body halo.mir_management as
/******************************************************************************
   NAME:       MIR_MANAGEMENT
   PURPOSE:    Do things with Device Cases (MIR, FSCA, PSR, SAE, Trend)
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.97       2022/12/01  lomaxd     20. Added DELETE_FSCA, DELETE_PSR, DELETE_TREND, DELETE_SAE
   2.96       2022/12/01  lomaxd     19. Dont delete from non-MIR tables: PSR_BATCH, PSR_APPROVAL, TREND_BATCH, MIR_TREND
   2.95       2022/11/30  lomaxd     18. Added missing delete for MIR_PSR_PARTICIPATING_COUNTRY
   2.94       2022/11/07  lomaxd     17. HLP-2732: Dont try to create > 1 Contact Info Reporter, as it will fail.  Prefer Mfr, AR, Other. 
   2.93       2022/11/07  lomaxd     16. HLP-2732: Dont commit in DELETE_MIR - it's part of the whole Clone! 
   2.92       2022/11/07  lomaxd     15. HLP-2732: Repair FKs need a BEGIN/END block around each fix so that all fixes run 
   2.91       2022/11/07  lomaxd     14. HLP-2732: Fixed sequence for cloning MIR_EUDAMED_REF_MULTI_DEV 
   2.9        2022/09/22  lomaxd     13. HLP-2324: Patient HCP 1.6.1 + 1.6.2 field extensions for MHRA
   2.8        2022/09/15  lomaxd     12. HLP-2290: Remove MASTER_ID + REVISION from MIR_REPORTER_DETAILS to avoid mismatched data
   2.7        2022/09/13  lomaxd     11. HLP-2214: Added missing fields
   2.6        2022/09/07  lomaxd     10. Added new/missing fields in MIR_DEVICE_INFO (index 57-62) and in MIR_PATIENT_INFO (index 12-14)
   2.5        2022/09/06  lomaxd     9. Added DELETE_MIR without Revision.
   2.4        2022/08/12  lomaxd     8. Improved Savepoint/Rollback consistency.
   2.3        2022/08/11  lomaxd     7. Removed MASTER_ID + REVISION from MIR_DEVICE_INFO_GMDN_CTS
   2.2        2022/07/28  lomaxd     6. Removed ALLOW_CONTACT_FLAG field from MIR_REPORTER_DETAILS as per model.  This field belongs in MIR_INITIAL_REPORTER_INFO only.  
   2.1        2022/06/10  lomaxd     5. Added additional tables to MIR_DELETE
   2.0        2021/04/07  lomaxd     4. Tested import all vs. export all against schema.  Fixed validated version.
   1.2        2020/03/10  lomaxd     3. Added fields for Patient HCP v1.6
   1.1        2021/11/17  psp        2. Added multiple MedDRA levels (HLP-246)
   1.0        2021/10/31  lomaxd     1. Created this package for HAL-185: Clone MIR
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

    function get_mir_id (
        p_master_id in number,
        p_revision  in number
    ) return number is
        v_mir_id number;
    begin
        log_debug('GET_MIR_ID', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision);

      -- Get the MP ID for this Master + Revision (even if nullified)
        select
            i.mir_incident_id
        into v_mir_id
        from
            mir_incident i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_mir_id;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_id;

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
                    i.mir_incident_id,
                    i.revision,
                    row_number()
                    over(partition by i.master_id
                         order by
                             nvl(m.master_approved_revision, 1) desc,
                             i.revision desc,
                             i.mir_incident_id desc
                    ) rn
                from
                         mir_incident i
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
 
   -- Parent -> child references to watch out for:
   -- MIR_INCIDENT.MIR_ADMIN_INFO_ID
   -- MIR_INCIDENT.MIR_DEVICE_INFO_ID
   -- MIR_INCIDENT.MIR_MFR_INVESTIGATION_ID
   -- MIR_INCIDENT.MIR_PATIENT_INFO_ID
   -- MIR_INCIDENT.MIR_CLINICAL_EVENT_INFO_ID
   -- MIR_INCIDENT.MIR_INITIAL_REPORTER_INFO_ID
   -- MIR_INCIDENT.MIR_FSCA_ID
   -- MIR_INCIDENT.MIR_TREND_ID
   -- MIR_INCIDENT.MIR_PSR_ID
   -- MIR_INITIAL_REPORTER_INFO.MIR_REPORTER_DETAILS_ID (no MASTER_ID + REVISION for rescue)
   -- MIR_ADMIN_INFO.MIR_CONTACT_INFO_REPORTER_ID
   -- MIR_CONTACT_INFO_REPORTER.MIR_REPORTER_DETAILS_IDs x 3 consolidated into 1 (see other ticket for this issue)
   -- MIR_DEVICE_INFO.MIR_DEVICE_CLASS_MDR_ID
   -- MIR_DEVICE_INFO.MIR_DEVICE_CLASS_IVDR_ID
   -- MIR_MFR_INVESTIGATION.MIR_SIMILAR_INCIDENTS_ID

    procedure repair_mir_similar_inc (
        p_master_id in number,
        p_revision  in number
    ) is
        v_rowcount number;
    begin

      -- Fix time periods
        merge into mir_similar_incidents_period tgt
        using (
            select
                p.mir_similar_incidents_period_id,
                p.master_id,
                p.revision,
                p.mir_similar_incidents_period_type_id mir_similar_incidents_period_type_id_old,
                row_number()
                over(partition by p.master_id, p.revision
                     order by
                         mir_similar_incidents_period_type_id nulls last, start_date, end_date
                ) - 1                                  mir_similar_incidents_period_type_id_new
            from
                mir_similar_incidents_period p
            where
                    p.master_id = p_master_id
                and p.revision = p_revision
        ) src on ( src.mir_similar_incidents_period_id = tgt.mir_similar_incidents_period_id )
        when matched then update
        set tgt.mir_similar_incidents_period_type_id = src.mir_similar_incidents_period_type_id_new
        where
            nvl(tgt.mir_similar_incidents_period_type_id, -1) <> nvl(src.mir_similar_incidents_period_type_id_new, -1);

        v_rowcount := sql%rowcount;
        log_debug('REPAIR_MIR_FKS',
                  'Update Similar Incidents Time Period types...   ...fixed '
                  || to_char(v_rowcount)
                  || ' records!');

      -- Update Similar Incidents, for Time Period 0
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 0
                )
            where
                p.mir_time_period_sid_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Similar Incidents --> Similar Incident Time Period 0 ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;      

      -- Update Similar Incidents, for Time Period 1
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n1_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 1
                )
            where
                p.mir_time_period_n1_sid_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Similar Incidents --> Similar Incident Time Period 1 ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Similar Incidents, for Time Period 2
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n2_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 2
                )
            where
                p.mir_time_period_n2_sid_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Similar Incidents --> Similar Incident Time Period 2 ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Similar Incidents, for Time Period 3
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n3_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 3
                )
            where
                p.mir_time_period_n3_sid_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Similar Incidents --> Similar Incident Time Period 3 ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

    end;

    procedure repair_mir_fks (
        p_master_id in number,
        p_revision  in number
    ) is
        v_rowcount number;
    begin
        log_debug('REPAIR_MIR_FKS', 'BEGIN p_Master_ID='
                                    || p_master_id
                                    || ', p_Revision='
                                    || p_revision);
      
      -- Set PKs which are missing

      -- Savepoint in case of error
        savepoint pre_repair_mir_fks;

      -- Update MIR Incident --> Admin Info
        begin
            update mir_incident tgt
            set
                tgt.mir_admin_info_id = (
                    select
                        a.mir_admin_info_id
                    from
                        mir_admin_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_admin_info_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_ADMIN_INFO ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Clinical Event Info
        begin
            update mir_incident tgt
            set
                tgt.mir_clinical_event_info_id = (
                    select
                        a.mir_clinical_event_info_id
                    from
                        mir_clinical_event_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_clinical_event_info_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_CLINICAL_EVENT_INFO ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Device Info
        begin
            update mir_incident tgt
            set
                tgt.mir_device_info_id = (
                    select
                        a.mir_device_info_id
                    from
                        mir_device_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_device_info_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_DEVICE_INFO ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Initial Reporter
        begin
            update mir_incident tgt
            set
                tgt.mir_initial_reporter_info_id = (
                    select
                        a.mir_initial_reporter_info_id
                    from
                        mir_initial_reporter_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_initial_reporter_info_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_INITIAL_REPORTER_INFO ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Manufacturer Investigation
        begin
            update mir_incident tgt
            set
                tgt.mir_mfr_investigation_id = (
                    select
                        a.mir_mfr_investigation_id
                    from
                        mir_mfr_investigation a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_mfr_investigation_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_MFR_INVESTIGATION ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Patient Info
        begin
            update mir_incident tgt
            set
                tgt.mir_patient_info_id = (
                    select
                        a.mir_patient_info_id
                    from
                        mir_patient_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_patient_info_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_PATIENT_INFO ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> FSCA
        begin
            update mir_incident tgt
            set
                tgt.mir_fsca_id = (
                    select
                        a.mir_fsca_id
                    from
                        mir_fsca a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_fsca_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_FSCA ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> PSR
        begin
            update mir_incident tgt
            set
                tgt.mir_psr_id = (
                    select
                        a.mir_psr_id
                    from
                        mir_psr a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_psr_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_PSR ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update MIR Incident --> Trend
        begin
            update mir_incident tgt
            set
                tgt.mir_trend_id = (
                    select
                        a.mir_trend_id
                    from
                        mir_trend a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_trend_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_INCIDENT --> MIR_TREND ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Admin Info -> Contact Info Reporter (AR)
        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_ar_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_rep_ar_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_ADMIN_INFO --> MIR_CONTACT_INFO_REPORTER (AR) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Admin Info -> Contact Info Reporter (Mfr)
        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_mfr_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_mfr
                )
            where
                tgt.mir_contact_info_rep_mfr_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_ADMIN_INFO --> MIR_CONTACT_INFO_REPORTER (Mfr) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Admin Info -> Contact Info Reporter (Other)
        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_other_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_other
                )
            where
                tgt.mir_contact_info_rep_other_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update MIR_ADMIN_INFO --> MIR_CONTACT_INFO_REPORTER (Other) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Contact Info Reporter -> Reporter Details (AR)
        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_auth_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_auth_rep_details_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Contact Info Reporter -> Reporter Details (AR) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Contact Info Reporter -> Reporter Details (Mfr)
        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_mfr_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_mfr
                )
            where
                tgt.mir_contact_info_mfr_rep_details_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Contact Info Reporter -> Reporter Details (Mfr) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Contact Info Reporter -> Reporter Details (Other)
        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_other_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_other_rep_details_id is null
                and tgt.master_id = p_master_id
                and tgt.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Contact Info Reporter -> Reporter Details (Other) ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Device Info --> MDR flags child table ref
        begin
            update mir_device_info p
            set
                p.mir_device_class_mdr_id = (
                    select
                        mir_device_class_mdr_id
                    from
                        mir_device_class_mdr c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                )
            where
                p.mir_device_class_mdr_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Device Info --> MDR flags child table ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Device Info --> IVDR flags child table ref      
        begin
            update mir_device_info p
            set
                p.mir_device_class_ivdr_id = (
                    select
                        mir_device_class_ivdr_id
                    from
                        mir_device_class_ivdr c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                )
            where
                p.mir_device_class_ivdr_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Device Info --> IVDR flags child table ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

      -- Update Mfr. Investigation -> Similar Incidents
        begin
            update mir_mfr_investigation p
            set
                p.mir_similar_incidents_id = (
                    select
                        c.mir_similar_incidents_id
                    from
                        mir_similar_incidents c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                )
            where
                p.mir_similar_incidents_id is null
                and p.master_id = p_master_id
                and p.revision = p_revision;

            v_rowcount := sql%rowcount;
            log_debug('REPAIR_MIR_FKS',
                      'Update Mfr Investigation --> Similar Incidents ref...   ...fixed '
                      || to_char(v_rowcount)
                      || ' records!');
        exception
            when others then
                null;
        end;

        repair_mir_similar_inc(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        log_debug('REPAIR_MIR_FKS', 'END');
    exception
        when others then
         -- Log Error
            rollback to pre_repair_mir_fks;
            log_error('REPAIR_MIR_FKS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end repair_mir_fks;

    procedure repair_mir_fks_bulk is
    begin
        log_debug('REPAIR_MIR_FKS_BULK', 'BEGIN');
      
      -- Set PKs which are missing

      -- Top level blocks
        begin
            update mir_incident tgt
            set
                tgt.mir_admin_info_id = (
                    select
                        a.mir_admin_info_id
                    from
                        mir_admin_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_admin_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_clinical_event_info_id = (
                    select
                        a.mir_clinical_event_info_id
                    from
                        mir_clinical_event_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_clinical_event_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_device_info_id = (
                    select
                        a.mir_device_info_id
                    from
                        mir_device_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_device_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_initial_reporter_info_id = (
                    select
                        a.mir_initial_reporter_info_id
                    from
                        mir_initial_reporter_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_initial_reporter_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_mfr_investigation_id = (
                    select
                        a.mir_mfr_investigation_id
                    from
                        mir_mfr_investigation a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_mfr_investigation_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_patient_info_id = (
                    select
                        a.mir_patient_info_id
                    from
                        mir_patient_info a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_patient_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Admin Info
        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_ar_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_rep_ar_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_mfr_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_mfr
                )
            where
                tgt.mir_contact_info_rep_mfr_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_admin_info tgt
            set
                tgt.mir_contact_info_rep_other_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_other
                )
            where
                tgt.mir_contact_info_rep_other_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Contact Info Reporter
        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_auth_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_auth_rep_details_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_mfr_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_mfr
                )
            where
                tgt.mir_contact_info_mfr_rep_details_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_contact_info_reporter tgt
            set
                tgt.mir_contact_info_other_rep_details_id = (
                    select
                        a.mir_contact_info_reporter_id
                    from
                        mir_contact_info_reporter a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                        and a.mir_reporter_details_type_id = k_rd_type_ar
                )
            where
                tgt.mir_contact_info_other_rep_details_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- MIR Incident Sub-types
        begin
            update mir_incident tgt
            set
                tgt.mir_fsca_id = (
                    select
                        a.mir_fsca_id
                    from
                        mir_fsca a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_fsca_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_psr_id = (
                    select
                        a.mir_psr_id
                    from
                        mir_psr a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_psr_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            update mir_incident tgt
            set
                tgt.mir_trend_id = (
                    select
                        a.mir_trend_id
                    from
                        mir_trend a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_trend_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Device Info
        begin
            update mir_device_info tgt
            set
                tgt.mir_device_info_id = (
                    select
                        a.mir_device_info_id
                    from
                        mir_incident a
                    where
                            a.master_id = tgt.master_id
                        and a.revision = tgt.revision
                )
            where
                tgt.mir_device_info_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Device Info --> MDR flags child table ref      
        begin
            update mir_device_info tgt
            set
                mir_device_class_mdr_id = (
                    select
                        mir_device_class_mdr_id
                    from
                        mir_device_class_mdr dc
                    where
                            dc.master_id = tgt.master_id
                        and dc.revision = tgt.revision
                )
            where
                tgt.mir_device_class_mdr_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Device Info --> IVDR flags child table ref      
        begin
            update mir_device_info tgt
            set
                mir_device_class_ivdr_id = (
                    select
                        mir_device_class_ivdr_id
                    from
                        mir_device_class_ivdr dc
                    where
                            dc.master_id = tgt.master_id
                        and dc.revision = tgt.revision
                )
            where
                tgt.mir_device_class_ivdr_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Update Mfr. Investigation -> Similar Incidents
        begin
            update mir_mfr_investigation p
            set
                p.mir_similar_incidents_id = (
                    select
                        c.mir_similar_incidents_id
                    from
                        mir_similar_incidents c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                )
            where
                p.mir_similar_incidents_id is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_FKS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      -- Fix time periods
        merge into mir_similar_incidents_period tgt
        using (
            select
                p.mir_similar_incidents_period_id,
                p.master_id,
                p.revision,
                p.mir_similar_incidents_period_type_id mir_similar_incidents_period_type_id_old,
                row_number()
                over(partition by p.master_id, p.revision
                     order by
                         mir_similar_incidents_period_type_id, start_date, end_date
                ) - 1                                  mir_similar_incidents_period_type_id_new
            from
                mir_similar_incidents_period p
        ) src on ( src.mir_similar_incidents_period_id = tgt.mir_similar_incidents_period_id )
        when matched then update
        set tgt.mir_similar_incidents_period_type_id = src.mir_similar_incidents_period_type_id_new
        where
            nvl(tgt.mir_similar_incidents_period_type_id, -1) <> nvl(src.mir_similar_incidents_period_type_id_new, -1);

      -- Update Similar Incidents, for Time Period 0
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 0
                )
            where
                p.mir_time_period_sid_id is null;

        exception
            when others then
                null;
        end;      

      -- Update Similar Incidents, for Time Period 1
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n1_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 1
                )
            where
                p.mir_time_period_n1_sid_id is null;

        exception
            when others then
                null;
        end;

      -- Update Similar Incidents, for Time Period 2
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n2_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 2
                )
            where
                p.mir_time_period_n2_sid_id is null;

        exception
            when others then
                null;
        end;
      -- Update Similar Incidents, for Time Period 3
        begin
            update mir_similar_incidents p
            set
                p.mir_time_period_n3_sid_id = (
                    select
                        c.mir_similar_incidents_period_id
                    from
                        mir_similar_incidents_period c
                    where
                            c.master_id = p.master_id
                        and c.revision = p.revision
                        and c.mir_similar_incidents_period_type_id = 3
                )
            where
                p.mir_time_period_n3_sid_id is null;

        exception
            when others then
                null;
        end;

        log_debug('REPAIR_MIR_FKS_BULK', 'END');
    end repair_mir_fks_bulk;

    procedure repair_mir_master_ids (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('REPAIR_MIR_MASTER_IDS', 'BEGIN p_Master_ID='
                                           || p_master_id
                                           || ', p_Revision='
                                           || p_revision);

      -- Set missing MASTER_ID + REVISION

      -- Savepoint in case of error
        savepoint pre_repair_mir_master_ids;

      -- Top level blocks
        update mir_admin_info tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_admin_info_id = (
                    select
                        i.mir_admin_info_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_patient_info tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_patient_info_id = (
                    select
                        i.mir_patient_info_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_device_info tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_device_info_id = (
                    select
                        i.mir_device_info_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_mfr_investigation tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_mfr_investigation_id = (
                    select
                        i.mir_mfr_investigation_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_clinical_event_info tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_clinical_event_info_id = (
                    select
                        i.mir_clinical_event_info_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_fsca tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_fsca_id = (
                    select
                        i.mir_fsca_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_trend tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_trend_id = (
                    select
                        i.mir_trend_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        update mir_psr tgt
        set
            tgt.master_id = p_master_id,
            tgt.revision = p_revision
        where
                tgt.mir_psr_id = (
                    select
                        i.mir_psr_id
                    from
                        mir_incident i
                    where
                            i.master_id = p_master_id
                        and i.revision = p_revision
                )
            and tgt.master_id is null
            and tgt.revision is null;

        log_debug('REPAIR_MIR_MASTER_IDS', 'END');
    exception
        when others then
         -- Log Error
            rollback to pre_repair_mir_master_ids;
            log_error('REPAIR_MIR_MASTER_IDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end repair_mir_master_ids;

    procedure repair_mir_master_ids_bulk is
    begin
        begin
            merge into mir_admin_info tgt
            using (
                select
                    i.mir_admin_info_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_admin_info_id = tgt.mir_admin_info_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            merge into mir_clinical_event_info tgt
            using (
                select
                    i.mir_clinical_event_info_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_clinical_event_info_id = tgt.mir_clinical_event_info_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            merge into mir_device_info tgt
            using (
                select
                    i.mir_device_info_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            merge into mir_mfr_investigation tgt
            using (
                select
                    i.mir_mfr_investigation_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_mfr_investigation_id = tgt.mir_mfr_investigation_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            merge into mir_patient_info tgt
            using (
                select
                    i.mir_patient_info_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_patient_info_id = tgt.mir_patient_info_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        begin
            merge into mir_initial_reporter_info tgt
            using (
                select
                    i.mir_initial_reporter_info_id,
                    i.master_id,
                    i.revision
                from
                    mir_incident i
                where
                    i.master_id is not null
                    and i.revision is not null
            ) src on ( src.mir_initial_reporter_info_id = tgt.mir_initial_reporter_info_id )
            when matched then update
            set tgt.master_id = src.master_id,
                tgt.revision = src.revision
            where
                tgt.master_id is null
                and tgt.revision is null;

            commit;
        exception
            when others then
                log_error('REPAIR_MIR_MASTER_IDS_BULK',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

    end repair_mir_master_ids_bulk;

--   PROCEDURE REPAIR_MIR_MISMATCHED_MASTER_IDS_BULK IS
--
--   BEGIN
--      UPDATE MIR_CONTACT_INFO_REPORTER CI
--      SET    MIR_CONTACT_INFO_AUTH_REP_DETAILS_ID = NULL
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MIR_REPORTER_DETAILS RD
--         WHERE  ((CI.MIR_CONTACT_INFO_AUTH_REP_DETAILS_ID = RD.MIR_REPORTER_DETAILS_ID) AND (RD.MASTER_ID <> CI.MASTER_ID))
--      );
--
--      UPDATE MIR_CONTACT_INFO_REPORTER CI
--      SET    MIR_CONTACT_INFO_MFR_REP_DETAILS_ID = NULL
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MIR_REPORTER_DETAILS RD
--         WHERE  ((CI.MIR_CONTACT_INFO_MFR_REP_DETAILS_ID = RD.MIR_REPORTER_DETAILS_ID) AND (RD.MASTER_ID <> CI.MASTER_ID))
--      );
--
--      UPDATE MIR_CONTACT_INFO_REPORTER CI
--      SET    MIR_CONTACT_INFO_OTHER_REP_DETAILS_ID = NULL
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MIR_REPORTER_DETAILS RD
--         WHERE  ((CI.MIR_CONTACT_INFO_OTHER_REP_DETAILS_ID = RD.MIR_REPORTER_DETAILS_ID) AND (RD.MASTER_ID <> CI.MASTER_ID))
--      );
--
--      UPDATE MIR_INITIAL_REPORTER_INFO CI
--      SET    MIR_REPORTER_DETAILS_ID = NULL
--      WHERE EXISTS
--      (
--         SELECT 1
--         FROM   MIR_REPORTER_DETAILS RD
--         WHERE  ((CI.MIR_REPORTER_DETAILS_ID = RD.MIR_REPORTER_DETAILS_ID) AND (RD.MASTER_ID <> CI.MASTER_ID))
--      );
--   END REPAIR_MIR_MISMATCHED_MASTER_IDS_BULK;

    procedure repair_sequences_bulk is
        v_max_val number;
        v_seq_val number;
    begin
        log_debug('REPAIR_SEQUENCES_BULK', 'BEGIN');
        select
            max(nvl(mir_admin_info_id, 0))
        into v_max_val
        from
            mir_admin_info;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_ADMIN_INFO_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_ADMIN_INFO_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_clinical_event_info_id, 0))
        into v_max_val
        from
            mir_clinical_event_info;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_CLINICAL_EVENT_INFO_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_CLINICAL_EVENT_INFO_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_clinical_event_info_code_choice_id, 0))
        into v_max_val
        from
            mir_clinical_event_info_code_choice;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_contact_info_reporter_id, 0))
        into v_max_val
        from
            mir_contact_info_reporter;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_CONTACT_INFO_REPORTER_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_CONTACT_INFO_REPORTER_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_device_class_ivdr_id, 0))
        into v_max_val
        from
            mir_device_class_ivdr;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEVICE_CLASS_IVDR_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEVICE_CLASS_IVDR_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_device_class_mdr_id, 0))
        into v_max_val
        from
            mir_device_class_mdr;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEVICE_CLASS_MDR_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEVICE_CLASS_MDR_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_device_info_id, 0))
        into v_max_val
        from
            mir_device_info;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEVICE_INFO_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEVICE_INFO_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_device_info_distrib_id, 0))
        into v_max_val
        from
            mir_device_info_distrib;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEVICE_INFO_DISTRIB_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEVICE_INFO_DISTRIB_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_device_info_gmdn_cts_id, 0))
        into v_max_val
        from
            mir_device_info_gmdn_cts;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEVICE_INFO_GMDN_CTS_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEVICE_INFO_GMDN_CTS_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_dev_distrib_country_id, 0))
        into v_max_val
        from
            mir_dev_distrib_country;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEV_DISTRIB_COUNTRY_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEV_DISTRIB_COUNTRY_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_dev_nb_cert_num_id, 0))
        into v_max_val
        from
            mir_dev_nb_cert_num;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEV_NB_CERT_NUM_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEV_NB_CERT_NUM_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_dev_nb_id_num_id, 0))
        into v_max_val
        from
            mir_dev_nb_id_num;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_DEV_NB_ID_NUM_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_DEV_NB_ID_NUM_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_eudamed_ref_fsca_id, 0))
        into v_max_val
        from
            mir_eudamed_ref_fsca;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_EUDAMED_REF_FSCA_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_EUDAMED_REF_FSCA_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_eudamed_ref_multi_dev_id, 0))
        into v_max_val
        from
            mir_eudamed_ref_multi_dev;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_EUDAMED_REF_MULTI_DEV_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_EUDAMED_REF_MULTI_DEV_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_fsca_id, 0))
        into v_max_val
        from
            mir_fsca;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_FSCA_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_FSCA_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_incident_id, 0))
        into v_max_val
        from
            mir_incident;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_INCIDENT_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_INCIDENT_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_initial_reporter_info_id, 0))
        into v_max_val
        from
            mir_initial_reporter_info;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_INITIAL_REPORTER_INFO_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_INITIAL_REPORTER_INFO_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_mfr_investigation_id, 0))
        into v_max_val
        from
            mir_mfr_investigation;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_MFR_INVESTIGATION_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_MFR_INVESTIGATION_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_mfr_inv_code_choice_id, 0))
        into v_max_val
        from
            mir_mfr_inv_code_choice;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_MFR_INV_CODE_CHOICE_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_MFR_INV_CODE_CHOICE_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_mfr_ref_fsca_id, 0))
        into v_max_val
        from
            mir_mfr_ref_fsca;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_MFR_REF_FSCA_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_MFR_REF_FSCA_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_mfr_ref_multi_dev_id, 0))
        into v_max_val
        from
            mir_mfr_ref_multi_dev;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_MFR_REF_MULTI_DEV_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_MFR_REF_MULTI_DEV_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_nca_ref_fsca_id, 0))
        into v_max_val
        from
            mir_nca_ref_fsca;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_NCA_REF_FSCA_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_NCA_REF_FSCA_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_nca_ref_multi_dev_id, 0))
        into v_max_val
        from
            mir_nca_ref_multi_dev;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_NCA_REF_MULTI_DEV_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_NCA_REF_MULTI_DEV_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_patient_info_id, 0))
        into v_max_val
        from
            mir_patient_info;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_PATIENT_INFO_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_PATIENT_INFO_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_patient_info_code_choice_id, 0))
        into v_max_val
        from
            mir_patient_info_code_choice;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_PATIENT_INFO_CODE_CHOICE_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_PATIENT_INFO_CODE_CHOICE_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_pmcfpmpf_id_id, 0))
        into v_max_val
        from
            mir_pmcfpmpf_id;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_PMCFPMPF_ID_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_PMCFPMPF_ID_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_psr_id, 0))
        into v_max_val
        from
            mir_psr;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_PSR_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_PSR_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

      --SELECT MAX(NVL(MIR_PSR_APPROVAL_ID, 0)) INTO v_max_val FROM MIR_PSR_APPROVAL;
      --SELECT NVL(LAST_NUMBER, 0) INTO v_seq_val FROM USER_SEQUENCES WHERE SEQUENCE_NAME = 'SEQ_MIR_PSR_APPROVAL_PK';
      --IF v_max_val > v_seq_val THEN HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'REPAIR_SEQUENCES', p_Cmd => 'ALTER SEQUENCE SEQ_MIR_PSR_APPROVAL_PK RESTART START WITH ' || to_char(v_max_val + 1) || ';'); END IF;

        select
            max(nvl(mir_psr_id_id, 0))
        into v_max_val
        from
            mir_psr_id;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_PSR_ID_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_PSR_ID_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

      --SELECT MAX(NVL(MIR_PSR_PARTICIPATING_COUNTRY_ID, 0)) INTO v_max_val FROM MIR_PSR_PARTICIPATING_COUNTRY;
      --SELECT NVL(LAST_NUMBER, 0) INTO v_seq_val FROM USER_SEQUENCES WHERE SEQUENCE_NAME = 'SEQ_MIR_PSR_PARTICIPATING_COUNTRY_PK';
      --IF v_max_val > v_seq_val THEN HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'REPAIR_SEQUENCES', p_Cmd => 'ALTER SEQUENCE SEQ_MIR_PSR_PARTICIPATING_COUNTRY_PK RESTART START WITH ' || to_char(v_max_val + 1) || ';'); END IF;

        select
            max(nvl(mir_reporter_details_id, 0))
        into v_max_val
        from
            mir_reporter_details;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_REPORTER_DETAILS_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_REPORTER_DETAILS_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

      --SELECT MAX(NVL(MIR_SAE_ID, 0)) INTO v_max_val FROM MIR_SAE;
      --SELECT NVL(LAST_NUMBER, 0) INTO v_seq_val FROM USER_SEQUENCES WHERE SEQUENCE_NAME = 'SEQ_MIR_SAE_PK';
      --IF v_max_val > v_seq_val THEN HALO_DB_UTIL.EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'REPAIR_SEQUENCES', p_Cmd => 'ALTER SEQUENCE SEQ_MIR_SAE_PK RESTART START WITH ' || to_char(v_max_val + 1) || ';'); END IF;

        select
            max(nvl(mir_similar_incidents_id, 0))
        into v_max_val
        from
            mir_similar_incidents;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_SIMILAR_INCIDENTS_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_SIMILAR_INCIDENTS_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_similar_incidents_period_id, 0))
        into v_max_val
        from
            mir_similar_incidents_period;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_SIMILAR_INCIDENTS_PERIOD_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_SIMILAR_INCIDENTS_PERIOD_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(mir_trend_id, 0))
        into v_max_val
        from
            mir_trend;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'SEQ_MIR_TREND_PK';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE SEQ_MIR_TREND_PK RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        select
            max(nvl(id, 0))
        into v_max_val
        from
            gom_master_metadata;

        select
            nvl(last_number, 0)
        into v_seq_val
        from
            user_sequences
        where
            sequence_name = 'GOM_MASTER_METADATA_SEQ';

        if v_max_val > v_seq_val then
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'REPAIR_SEQUENCES',
                p_cmd         => 'ALTER SEQUENCE GOM_MASTER_METADATA_SEQ RESTART START WITH '
                         || to_char(v_max_val + 1)
                         || ';'
            );
        end if;

        log_debug('REPAIR_SEQUENCES_BULK', 'END');
    end repair_sequences_bulk;

    procedure delete_mir (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('DELETE_MIR', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision);

      -- Repair FKs + MASTER_IDs first
        repair_mir_master_ids(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        repair_mir_fks(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        savepoint pre_delete_mir;
        delete from mir_incident
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_patient_info_code_choice
        where
            mir_patient_info_id = (
                select
                    mir_patient_info_id
                from
                    mir_patient_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_patient_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_initial_reporter_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_trend
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_clinical_event_info_code_choice
        where
            mir_clinical_event_info_id = (
                select
                    mir_clinical_event_info_id
                from
                    mir_clinical_event_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_clinical_event_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_psr_participating_country tgt
        where
            tgt.mir_psr_id in (
                select
                    p.mir_psr_id
                from
                    mir_psr p
                where
                        p.master_id = p_master_id
                    and p.revision = p_revision
            );

        delete from mir_device_info_distrib
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_dev_nb_cert_num
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_dev_nb_id_num
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_dev_distrib_country
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_device_info_gmdn_cts
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_device_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_device_class_ivdr
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_device_class_mdr
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_mfr_inv_code_choice
        where
            mir_mfr_investigation_id = (
                select
                    mir_mfr_investigation_id
                from
                    mir_mfr_investigation
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_mfr_investigation
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_similar_incidents
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_similar_incidents_period
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_nca_ref_multi_dev
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_eudamed_ref_multi_dev
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_mfr_ref_multi_dev
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_nca_ref_fsca
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_eudamed_ref_fsca
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_mfr_ref_fsca
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_psr_id
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_pmcfpmpf_id
        where
            mir_admin_info_id = (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_admin_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_contact_info_reporter
        where
                master_id = p_master_id
            and revision = p_revision;
      --DELETE FROM MIR_REPORTER_DETAILS WHERE MASTER_ID = p_Master_ID AND REVISION = p_Revision;
        delete from mir_reporter_details tgt
        where
            exists (
                select
                    1
                from
                    mir_contact_info_reporter ci
                where
                        ci.master_id = p_master_id
                    and ci.revision = p_revision
                    and ( ci.mir_contact_info_auth_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_mfr_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_other_rep_details_id = tgt.mir_reporter_details_id )
            );

        log_debug('DELETE_MIR', 'END');
    exception
        when others then
            rollback to pre_delete_mir;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_mir;

    procedure delete_mir (
        p_master_id in number
    ) is
    begin
        log_debug('DELETE_MIR', 'BEGIN p_Master_ID=' || p_master_id);
        savepoint pre_delete_mir;
        delete from mir_incident
        where
            master_id = p_master_id;

        delete from mir_patient_info_code_choice
        where
            mir_patient_info_id in (
                select
                    mir_patient_info_id
                from
                    mir_patient_info
                where
                    master_id = p_master_id
            );

        delete from mir_patient_info
        where
            master_id = p_master_id;

        delete from mir_initial_reporter_info
        where
            master_id = p_master_id;

        delete from mir_trend
        where
            master_id = p_master_id;

        delete from mir_clinical_event_info_code_choice
        where
            mir_clinical_event_info_id in (
                select
                    mir_clinical_event_info_id
                from
                    mir_clinical_event_info
                where
                    master_id = p_master_id
            );

        delete from mir_clinical_event_info
        where
            master_id = p_master_id;

        delete from mir_psr_participating_country tgt
        where
            tgt.mir_psr_id in (
                select
                    p.mir_psr_id
                from
                    mir_psr p
                where
                    p.master_id = p_master_id
            );

        delete from mir_psr
        where
            master_id = p_master_id;

        delete from mir_fsca
        where
            master_id = p_master_id;

        delete from mir_device_info_distrib
        where
            mir_device_info_id in (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                    master_id = p_master_id
            );

        delete from mir_dev_nb_cert_num
        where
            mir_device_info_id in (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                    master_id = p_master_id
            );

        delete from mir_dev_nb_id_num
        where
            mir_device_info_id in (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                    master_id = p_master_id
            );

        delete from mir_dev_distrib_country
        where
            mir_device_info_id in (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                    master_id = p_master_id
            );

        delete from mir_device_info_gmdn_cts
        where
            mir_device_info_id in (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                    master_id = p_master_id
            );

        delete from mir_device_info
        where
            master_id = p_master_id;

        delete from mir_device_class_ivdr
        where
            master_id = p_master_id;

        delete from mir_device_class_mdr
        where
            master_id = p_master_id;

        delete from mir_mfr_inv_code_choice
        where
            mir_mfr_investigation_id in (
                select
                    mir_mfr_investigation_id
                from
                    mir_mfr_investigation
                where
                    master_id = p_master_id
            );

        delete from mir_mfr_investigation
        where
            master_id = p_master_id;

        delete from mir_similar_incidents
        where
            master_id = p_master_id;

        delete from mir_similar_incidents_period
        where
            master_id = p_master_id;

        delete from mir_nca_ref_multi_dev
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_eudamed_ref_multi_dev
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_mfr_ref_multi_dev
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_nca_ref_fsca
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_eudamed_ref_fsca
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_mfr_ref_fsca
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_psr_id
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_pmcfpmpf_id
        where
            mir_admin_info_id in (
                select
                    mir_admin_info_id
                from
                    mir_admin_info
                where
                    master_id = p_master_id
            );

        delete from mir_admin_info
        where
            master_id = p_master_id;

        delete from mir_contact_info_reporter
        where
            master_id = p_master_id;
      --DELETE FROM MIR_REPORTER_DETAILS WHERE MASTER_ID = p_Master_ID;
        delete from mir_reporter_details tgt
        where
            exists (
                select
                    1
                from
                    mir_contact_info_reporter ci
                where
                        ci.master_id = p_master_id
                    and ( ci.mir_contact_info_auth_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_mfr_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_other_rep_details_id = tgt.mir_reporter_details_id )
            );

      --DELETE FROM PSR_BATCH  WHERE MASTER_ID = p_Master_ID;
      --DELETE FROM PSR_APPROVAL WHERE MASTER_ID = p_Master_ID;
      --DELETE FROM TREND_BATCH  WHERE MASTER_ID = p_Master_ID;
      --DELETE FROM MIR_TREND WHERE MASTER_ID = p_Master_ID;
      --DELETE FROM MIR_SAE  WHERE MASTER_ID = p_Master_ID;
      --DELETE FROM SAE_BATCH  WHERE MASTER_ID = p_Master_ID;
        log_debug('DELETE_MIR', 'END');
    exception
        when others then
            rollback to pre_delete_mir;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_mir;

--   Depends on temporary table:  TMP_DELETE_CASES 
--   PROCEDURE DELETE_MIR_BULK IS
--
--   BEGIN
--      DELETE FROM MIR_INCIDENT TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_PATIENT_INFO_CODE_CHOICE WHERE MIR_PATIENT_INFO_ID IN (SELECT MIR_PATIENT_INFO_ID FROM MIR_PATIENT_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_PATIENT_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_INITIAL_REPORTER_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_TREND TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_CLINICAL_EVENT_INFO_CODE_CHOICE WHERE MIR_CLINICAL_EVENT_INFO_ID IN (SELECT MIR_CLINICAL_EVENT_INFO_ID FROM MIR_CLINICAL_EVENT_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_CLINICAL_EVENT_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      --DELETE FROM MIR_PSR_PARTICIPATING_COUNTRY WHERE MASTER_ID = p_Master_ID;
--      DELETE FROM MIR_PSR TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_FSCA TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_DEVICE_INFO_DISTRIB WHERE MIR_DEVICE_INFO_ID IN (SELECT MIR_DEVICE_INFO_ID FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_DEV_NB_CERT_NUM WHERE MIR_DEVICE_INFO_ID IN (SELECT MIR_DEVICE_INFO_ID FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_DEV_NB_ID_NUM WHERE MIR_DEVICE_INFO_ID IN (SELECT MIR_DEVICE_INFO_ID FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_DEV_DISTRIB_COUNTRY WHERE MIR_DEVICE_INFO_ID IN (SELECT MIR_DEVICE_INFO_ID FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_DEVICE_INFO_GMDN_CTS WHERE MIR_DEVICE_INFO_ID IN (SELECT MIR_DEVICE_INFO_ID FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_DEVICE_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_DEVICE_CLASS_IVDR TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_DEVICE_CLASS_MDR TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_MFR_INV_CODE_CHOICE WHERE MIR_MFR_INVESTIGATION_ID IN (SELECT MIR_MFR_INVESTIGATION_ID FROM MIR_MFR_INVESTIGATION TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_MFR_INVESTIGATION TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_SIMILAR_INCIDENTS TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_SIMILAR_INCIDENTS_PERIOD TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_NCA_REF_MULTI_DEV WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_EUDAMED_REF_MULTI_DEV WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_MFR_REF_MULTI_DEV WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_NCA_REF_FSCA WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_EUDAMED_REF_FSCA WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_MFR_REF_FSCA WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_PSR_ID WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_PMCFPMPF_ID WHERE MIR_ADMIN_INFO_ID IN (SELECT MIR_ADMIN_INFO_ID FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID));
--      DELETE FROM MIR_ADMIN_INFO TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_CONTACT_INFO_REPORTER TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--
--      DELETE FROM MIR_REPORTER_DETAILS TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM PSR_BATCH TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM PSR_APPROVAL TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM TREND_BATCH TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_TREND TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM MIR_SAE TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM SAE_BATCH TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--
--      DELETE FROM GOM_MASTER_METADATA TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--      DELETE FROM GOM_PROCESS_CHILD TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.CHILD_ID);
--      DELETE FROM GOM_PROCESS_MASTER TGT WHERE EXISTS (SELECT 1 FROM TMP_DELETE_CASES T WHERE T.MASTER_ID = TGT.MASTER_ID);
--
--   END DELETE_MIR_BULK;

    procedure delete_fsca (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('DELETE_FSCA', 'BEGIN p_Master_ID=' || p_master_id);
        savepoint pre_delete_fsca;
        delete from mir_incident
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_fsca
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_device_info_distrib
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_dev_nb_id_num
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_dev_distrib_country
        where
            mir_device_info_id = (
                select
                    mir_device_info_id
                from
                    mir_device_info
                where
                        master_id = p_master_id
                    and revision = p_revision
            );

        delete from mir_device_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_admin_info
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_contact_info_reporter
        where
                master_id = p_master_id
            and revision = p_revision;
      --DELETE FROM MIR_REPORTER_DETAILS WHERE MASTER_ID = p_Master_ID AND REVISION = p_Revision;
        delete from mir_reporter_details tgt
        where
            exists (
                select
                    1
                from
                    mir_contact_info_reporter ci
                where
                        ci.master_id = p_master_id
                    and ci.revision = p_revision
                    and ( ci.mir_contact_info_auth_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_mfr_rep_details_id = tgt.mir_reporter_details_id
                          or ci.mir_contact_info_other_rep_details_id = tgt.mir_reporter_details_id )
            );

        delete from mir_sae
        where
                master_id = p_master_id
            and revision = p_revision;

        log_debug('DELETE_FSCA', 'END');
    exception
        when others then
            rollback to pre_delete_fsca;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_fsca;

    procedure delete_psr (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('DELETE_PSR', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision);

      -- Also delete the MIR tables
        delete_mir(p_master_id, p_revision);
        savepoint pre_delete_psr;
        delete from mir_psr
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from psr_batch
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from psr_approval
        where
                master_id = p_master_id
            and revision = p_revision;

        log_debug('DELETE_PSR', 'END');
    exception
        when others then
            rollback to pre_delete_psr;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_PSR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_psr;

    procedure delete_trend (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('DELETE_TREND', 'BEGIN p_Master_ID='
                                  || p_master_id
                                  || ', p_Revision='
                                  || p_revision);

      -- Also delete the MIR tables
        delete_mir(p_master_id, p_revision);
        savepoint pre_delete_trend;
        delete from trend_batch
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from mir_trend
        where
                master_id = p_master_id
            and revision = p_revision;

        log_debug('DELETE_TREND', 'END');
    exception
        when others then
            rollback to pre_delete_trend;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_TREND',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_trend;

    procedure delete_sae (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('DELETE_SAE', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision);

      -- Also delete the MIR tables
        delete_mir(p_master_id, p_revision);
        savepoint pre_delete_sae;
        delete from mir_sae
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from sae_batch
        where
                master_id = p_master_id
            and revision = p_revision;

        log_debug('DELETE_SAE', 'END');
    exception
        when others then
            rollback to pre_delete_sae;   -- Allows the developer to understand and fix the order of deletion
            log_error('DELETE_SAE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_sae;

    procedure truncate_all_bulk is
        v_rowcount number;
    begin
        log_debug('TRUNCATE_ALL_BULK', 'BEGIN');

      -- Disable triggers first to avoid any cascades
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.disable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');

      -- GOM_PROCESS_MASTER
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER...');
        delete from gom_process_master gpm
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                        gpm.master_id = a.master_id
                    and gpm.revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_PROCESS_MASTER...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_MASTER_METADATA
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_MASTER_METADATA...');
        delete from gom_master_metadata gmm
        where
            exists (
                select
                    1
                from
                    mir_admin_info a
                where
                        gmm.master_id = a.master_id
                    and gmm.master_revision = a.revision
            );

        v_rowcount := sql%rowcount;
        log_info('TRUNCATE_ALL_BULK',
                 'Deleted MIR records from GOM_MASTER_METADATA...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_LINKED_RECORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER_LINKED_RECORDS...');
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
                 'Deleted MIR records from GOM_PROCESS_MASTER_LINKED_RECORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- GOM_PROCESS_MASTER_X_KEYWORDS
        log_debug('TRUNCATE_ALL_BULK', 'Deleting MIR records from GOM_PROCESS_MASTER_X_KEYWORDS...');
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
                 'Deleted MIR records from GOM_PROCESS_MASTER_X_KEYWORDS...   ...deleted '
                 || to_char(v_rowcount)
                 || ' records!');
        commit;

      -- MIR_INCIDENT
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_INCIDENT...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_INCIDENT',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_ADMIN_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_ADMIN_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_EUDAMED_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_NCA_REF_MULTI_DEV',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_NCA_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_EUDAMED_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_REF_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR_ID',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PMCFPMPF_ID',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_ADMIN_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_CLINICAL_EVENT_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_CLINICAL_EVENT_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CLINICAL_EVENT_INFO_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CLINICAL_EVENT_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_DEVICE_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_DEVICE_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO_DISTRIB',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO_GMDN_CTS',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_DISTRIB_COUNTRY',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_CLASS_IVDR',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_CLASS_MDR',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_NB_CERT_NUM',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEV_NB_ID_NUM',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_DEVICE_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_MFR_INVESTIGATION group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_MFR_INVESTIGATION group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_INV_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_MFR_INVESTIGATION',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SIMILAR_INCIDENTS',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SIMILAR_INCIDENTS_PERIOD',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_PATIENT_INFO group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_PATIENT_INFO group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PATIENT_INFO_CODE_CHOICE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PATIENT_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_TREND',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_PSR group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_PSR group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR_PARTICIPATING_COUNTRY',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_PSR',
            p_purge        => true,
            p_drop_storage => true
        );

      -- PSR_BATCH group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating PSR_BATCH group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'PSR_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'PSR_APPROVAL',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_SAE group of tables 
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_SAE group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_SAE',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'SAE_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

      -- Other kinds
        log_debug('TRUNCATE_ALL_BULK', 'Truncating other kinds of Device Incident tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_FSCA',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'TREND_BATCH',
            p_purge        => true,
            p_drop_storage => true
        );

      -- MIR_REPORTER_DETAILS group of tables
      -- N.B. Also used by PSR/SAE/Trend, etc.
        log_debug('TRUNCATE_ALL_BULK', 'Truncating MIR_REPORTER_DETAILS group of tables...');
        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_CONTACT_INFO_REPORTER',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_INITIAL_REPORTER_INFO',
            p_purge        => true,
            p_drop_storage => true
        );

        halo_db_util.truncate_and_analyze(
            p_tablename    => 'MIR_REPORTER_DETAILS',
            p_purge        => true,
            p_drop_storage => true
        );

      -- Enable triggers
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_MASTER_METADATA');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        log_debug('TRUNCATE_ALL_BULK', 'END');
    end truncate_all_bulk;

   -- Clone specified MIR Incident and child tables under specified new Master ID + Revision
    function clone_mir (
        p_mir_incident_id in number,
        p_new_master_id   in number,
        p_new_revision    in number
    ) return number is

        v_old_master_id                      number;
        v_old_revision                       number;
        v_old_incident_pk                    number;
        v_new_incident_pk                    number;
        v_old_admin_info_pk                  number;
        v_new_admin_info_pk                  number;
        v_old_device_info_pk                 number;
        v_new_device_info_pk                 number;
        v_old_mfr_investigation_pk           number;
        v_new_mfr_investigation_pk           number;
        v_old_patient_info_pk                number;
        v_new_patient_info_pk                number;
        v_old_clinical_event_info_pk         number;
        v_new_clinical_event_info_pk         number;
        v_old_initial_reporter_info_pk       number;
        v_new_initial_reporter_info_pk       number;
        v_old_fsca_pk                        number;
        v_new_fsca_pk                        number;
        v_old_trend_batch_pk                 number;
        v_new_trend_batch_pk                 number;
        v_old_trend_pk                       number;
        v_new_trend_pk                       number;
        v_old_psr_approval_pk                number;
        v_new_psr_approval_pk                number;
        v_old_psr_batch_pk                   number;
        v_new_psr_batch_pk                   number;
        v_old_psr_pk                         number;
        v_new_psr_pk                         number;
        v_old_sae_batch_pk                   number;
        v_new_sae_batch_pk                   number;
        v_old_sae_pk                         number;
        v_new_sae_pk                         number;
        v_old_contact_info_reporter_ar_pk    number;
        v_new_contact_info_reporter_ar_pk    number;
        v_old_contact_info_reporter_mfr_pk   number;
        v_new_contact_info_reporter_mfr_pk   number;
        v_old_contact_info_reporter_other_pk number;
        v_new_contact_info_reporter_other_pk number;
        v_new_cir_ar_ar_pk                   number;
        v_new_cir_ar_mfr_pk                  number;
        v_new_cir_ar_other_pk                number;
        v_new_cir_mfr_ar_pk                  number;
        v_new_cir_mfr_mfr_pk                 number;
        v_new_cir_mfr_other_pk               number;
        v_new_cir_other_ar_pk                number;
        v_new_cir_other_mfr_pk               number;
        v_new_cir_other_other_pk             number;
        v_time_period_n0_pk                  number;
        v_time_period_n1_pk                  number;
        v_time_period_n2_pk                  number;
        v_time_period_n3_pk                  number;
        v_old_similar_incidents_pk           number;
        v_new_similar_incidents_pk           number;
        v_old_initial_reporter_details_pk    number;
        v_new_initial_reporter_details_pk    number;
        v_new_dev_class_mdr_pk               number;
        v_new_dev_class_ivdr_pk              number;
        v_rowcount                           number;
    begin
        log_debug('CLONE_MIR', 'BEGIN v_old_master_id='
                               || v_old_master_id
                               || ', v_old_revision='
                               || v_old_revision
                               || ', p_New_Master_ID='
                               || p_new_master_id
                               || ', p_New_Revision='
                               || p_new_revision);

      -- Get Master ID + Revision
        begin
            select
                src.master_id,
                src.revision
            into
                v_old_master_id,
                v_old_revision
            from
                mir_incident src
            where
                src.mir_incident_id = p_mir_incident_id;

        exception
            when others then
                null;
        end;

      -- Repair FKs + MASTER_IDs first
        repair_mir_fks(
            p_master_id => v_old_master_id,
            p_revision  => v_old_revision
        );
        repair_mir_master_ids(
            p_master_id => v_old_master_id,
            p_revision  => v_old_revision
        );

      -- Get Incident FKs
        begin
            select
                src.mir_incident_id,
                src.mir_admin_info_id,
                src.mir_device_info_id,
                src.mir_mfr_investigation_id,
                src.mir_patient_info_id,
                src.mir_clinical_event_info_id,
                src.mir_initial_reporter_info_id,
                src.mir_fsca_id,
                src.mir_trend_id,
                src.mir_psr_id
            into
                v_old_incident_pk,                   -- MIR_INCIDENT_ID,
                v_old_admin_info_pk,                 -- MIR_ADMIN_INFO_ID,
                v_old_device_info_pk,                -- MIR_DEVICE_INFO_ID,
                v_old_mfr_investigation_pk,          -- MIR_MFR_INVESTIGATION_ID,
                v_old_patient_info_pk,               -- MIR_PATIENT_INFO_ID,
                v_old_clinical_event_info_pk,        -- MIR_CLINICAL_EVENT_INFO_ID,
                v_old_initial_reporter_info_pk,      -- MIR_INITIAL_REPORTER_INFO_ID,
                v_old_fsca_pk,                       -- MIR_FSCA_ID,
                v_old_trend_pk,                      -- MIR_TREND_ID,
                v_old_psr_pk                         -- MIR_PSR_ID
            from
                mir_incident src
            where
                src.mir_incident_id = p_mir_incident_id;

        exception
            when others then
                null;
        end;

      -- Roll back to here in case of error
        savepoint sp_before_clone_mir;
        if v_old_incident_pk > 0 then

         -- Delete target (overwrite, not merge)
            delete_mir(
                p_master_id => p_new_master_id,
                p_revision  => p_new_revision
            );

         -- Conditionally Clone Admin Info
            if v_old_admin_info_pk > 0 then

            -- Parent tables for Admin Info:

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (AR -> AR) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (AR -> AR)...');
                v_new_cir_ar_ar_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_ar_ar_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp  created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_auth_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_ar_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_ar_ar_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (AR -> Mfr) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (AR -> Mfr)...');
                v_new_cir_ar_mfr_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_ar_mfr_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp   created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_mfr_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_ar_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_ar_mfr_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (AR -> Other) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (AR -> Other)...');
                v_new_cir_ar_other_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_ar_other_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp     created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1                --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_other_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_ar_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_ar_other_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Mfr -> AR) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Mfr -> AR)...');
                v_new_cir_mfr_ar_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_mfr_ar_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp   created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_auth_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_mfr_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_mfr_ar_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Mfr -> Mfr) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Mfr -> Mfr)...');
                v_new_cir_mfr_mfr_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_mfr_mfr_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp    created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_mfr_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_mfr_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_mfr_mfr_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Mfr -> Other) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Mfr -> Other)...');
                v_new_cir_mfr_other_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_mfr_other_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp      created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_other_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_mfr_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_mfr_other_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Other -> AR) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Other -> AR)...');
                v_new_cir_other_ar_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_other_ar_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp     created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_auth_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_other_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_other_ar_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Other -> Mfr) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Other -> Mfr)...');
                v_new_cir_other_mfr_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_other_mfr_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp      created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_mfr_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_other_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_other_mfr_pk := null;
                end if;

            -- Clone the MIR_REPORTER_DETAILS Contact Info Reporter Details (Other -> Other) record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (Other -> Other)...');
                v_new_cir_other_other_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                )
                    select
                        v_new_cir_other_other_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp        created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HLP-2214: Added missing fields
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                cir.mir_contact_info_other_rep_details_id
                            from
                                mir_contact_info_reporter cir
                            where
                                cir.mir_contact_info_reporter_id = (
                                    select
                                        ar.mir_contact_info_rep_other_id
                                    from
                                        mir_admin_info ar
                                    where
                                        ar.mir_admin_info_id = v_old_admin_info_pk
                                )
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_cir_other_other_pk := null;
                end if;

            -- N.B. Only 1 Contact info is allowed per Incident (MASTER_ID + REVISION).  Prefer Mfr, then AR, then Other.

            -- Clone the MIR_CONTACT_INFO_REPORTER Contact Info Reporter Details (Mfr) record
                log_debug('CLONE_MIR', 'Cloning MIR_CONTACT_INFO_REPORTER (Mfr)...');
                v_new_contact_info_reporter_mfr_pk := seq_mir_contact_info_reporter_pk.nextval;
                insert into mir_contact_info_reporter tgt (
                    tgt.mir_contact_info_reporter_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_contact_info_auth_rep_details_id,
                    tgt.mir_contact_info_mfr_rep_details_id,
                    tgt.mir_contact_info_other_rep_details_id,
                    tgt.status_reporter,
                    tgt.mir_reporter_details_type_id,
                    tgt.other_reporter_type_text,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_contact_info_reporter_mfr_pk mir_contact_info_reporter_id,
                        p_new_master_id                    master_id,
                        p_new_revision                     revision,
                        v_new_cir_mfr_ar_pk                mir_contact_info_auth_rep_details_id,
                        v_new_cir_mfr_mfr_pk               mir_contact_info_mfr_rep_details_id,
                        v_new_cir_mfr_other_pk             mir_contact_info_other_rep_details_id,
                        src.status_reporter,
                        src.mir_reporter_details_type_id,
                        src.other_reporter_type_text,
                        current_timestamp                  created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_contact_info_reporter src
                    where
                        src.mir_contact_info_reporter_id = (
                            select
                                p.mir_contact_info_rep_mfr_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_contact_info_reporter_mfr_pk := null;
                end if;

            -- Clone the MIR_CONTACT_INFO_REPORTER Contact Info Reporter Details (AR) record
                if v_new_contact_info_reporter_mfr_pk is null then
                    log_debug('CLONE_MIR', 'Cloning MIR_CONTACT_INFO_REPORTER (AR)...');
                    v_new_contact_info_reporter_ar_pk := seq_mir_contact_info_reporter_pk.nextval;
                    insert into mir_contact_info_reporter tgt (
                        tgt.mir_contact_info_reporter_id,
                        tgt.master_id,
                        tgt.revision,
                        tgt.mir_contact_info_auth_rep_details_id,
                        tgt.mir_contact_info_mfr_rep_details_id,
                        tgt.mir_contact_info_other_rep_details_id,
                        tgt.status_reporter,
                        tgt.mir_reporter_details_type_id,
                        tgt.other_reporter_type_text,
                        tgt.created_date
                  --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    )
                        select
                            v_new_contact_info_reporter_ar_pk mir_contact_info_reporter_id,
                            p_new_master_id                   master_id,
                            p_new_revision                    revision,
                            v_new_cir_ar_ar_pk                mir_contact_info_auth_rep_details_id,
                            v_new_cir_ar_mfr_pk               mir_contact_info_mfr_rep_details_id,
                            v_new_cir_ar_other_pk             mir_contact_info_other_rep_details_id,
                            src.status_reporter,
                            src.mir_reporter_details_type_id,
                            src.other_reporter_type_text,
                            current_timestamp                 created_date
                  --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        from
                            mir_contact_info_reporter src
                        where
                            src.mir_contact_info_reporter_id = (
                                select
                                    p.mir_contact_info_rep_ar_id
                                from
                                    mir_admin_info p
                                where
                                    p.mir_admin_info_id = v_old_admin_info_pk
                            );

                    v_rowcount := sql%rowcount;
                    if nvl(v_rowcount, 0) = 0 then
                        v_new_contact_info_reporter_ar_pk := null;
                    end if;
                end if;

            -- Clone the MIR_CONTACT_INFO_REPORTER Contact Info Reporter Details (Other) record
                if
                    v_new_contact_info_reporter_mfr_pk is null
                    and v_new_contact_info_reporter_ar_pk is null
                then
                    log_debug('CLONE_MIR', 'Cloning MIR_CONTACT_INFO_REPORTER (Other)...');
                    v_new_contact_info_reporter_other_pk := seq_mir_contact_info_reporter_pk.nextval;
                    insert into mir_contact_info_reporter tgt (
                        tgt.mir_contact_info_reporter_id,
                        tgt.master_id,
                        tgt.revision,
                        tgt.mir_contact_info_auth_rep_details_id,
                        tgt.mir_contact_info_mfr_rep_details_id,
                        tgt.mir_contact_info_other_rep_details_id,
                        tgt.status_reporter,
                        tgt.mir_reporter_details_type_id,
                        tgt.other_reporter_type_text,
                        tgt.created_date
                  --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    )
                        select
                            v_new_contact_info_reporter_other_pk mir_contact_info_reporter_id,
                            p_new_master_id                      master_id,
                            p_new_revision                       revision,
                            v_new_cir_other_ar_pk                mir_contact_info_auth_rep_details_id,
                            v_new_cir_other_mfr_pk               mir_contact_info_mfr_rep_details_id,
                            v_new_cir_other_other_pk             mir_contact_info_other_rep_details_id,
                            src.status_reporter,
                            src.mir_reporter_details_type_id,
                            src.other_reporter_type_text,
                            current_timestamp                    created_date
                  --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        from
                            mir_contact_info_reporter src
                        where
                            src.mir_contact_info_reporter_id = (
                                select
                                    p.mir_contact_info_rep_other_id
                                from
                                    mir_admin_info p
                                where
                                    p.mir_admin_info_id = v_old_admin_info_pk
                            );

                    v_rowcount := sql%rowcount;
                    if nvl(v_rowcount, 0) = 0 then
                        v_new_contact_info_reporter_other_pk := null;
                    end if;
                end if;

            -- Create Admin Route record
                log_debug('CLONE_MIR', 'Cloning MIR_ADMIN_INFO...');
                v_new_admin_info_pk := seq_mir_admin_info_pk.nextval;
                insert into mir_admin_info tgt (
                    tgt.mir_admin_info_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_contact_info_rep_ar_id,
                    tgt.mir_contact_info_rep_mfr_id,
                    tgt.mir_contact_info_rep_other_id,
                    tgt.nca_name,
                    tgt.nca_address,
                    tgt.nca_eudamed_num,
                    tgt.nca_ref_num,
                    tgt.eudamed_ref_num,
                    tgt.report_date,
                    tgt.adverse_event_date_from,
                    tgt.adverse_event_date_to,
                    tgt.mfr_awareness_date,
                    tgt.report_type,
                    tgt.report_next_date,
                    tgt.event_classification,
                    tgt.mfr_ref_num,
                    tgt.fsca_mfr_internal_num,
                    tgt.fsca_incidence_ref_num,
                    tgt.fsca_nca_coordinating,
                    tgt.trend_other_nca_recipients,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_admin_info_pk                  mir_admin_info_id,
                        p_new_master_id                      master_id,
                        p_new_revision                       revision,
                        v_new_contact_info_reporter_ar_pk    mir_contact_info_rep_ar_id,
                        v_new_contact_info_reporter_mfr_pk   mir_contact_info_rep_mfr_id,
                        v_new_contact_info_reporter_other_pk mir_contact_info_rep_other_id,
                        src.nca_name,
                        src.nca_address,
                        src.nca_eudamed_num,
                        src.nca_ref_num,
                        src.eudamed_ref_num,
                        src.report_date,
                        src.adverse_event_date_from,
                        src.adverse_event_date_to,
                        src.mfr_awareness_date,
                        src.report_type,
                        src.report_next_date,
                        src.event_classification,
                        src.mfr_ref_num,
                        src.fsca_mfr_internal_num,
                        src.fsca_incidence_ref_num,
                        src.fsca_nca_coordinating,
                        src.trend_other_nca_recipients,
                        current_timestamp                    created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_admin_info src
                    where
                        src.mir_admin_info_id = v_old_admin_info_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_admin_info_pk := null;
                end if;

            -- Admin Info child tables:

            -- Clone the MIR_NCA_REF_MULTI_DEV record
                log_debug('CLONE_MIR', 'Cloning MIR_NCA_REF_MULTI_DEV (child of MIR_ADMIN_INFO)...');
                insert into mir_nca_ref_multi_dev tgt (
                    tgt.mir_nca_ref_multi_dev_id,
                    tgt.mir_admin_info_id,
                    tgt.nca_ref_multi_dev_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_nca_ref_multi_dev_pk.nextval mir_mfr_ref_multi_dev_id,
                        v_new_admin_info_pk                  mir_admin_info_id,
                        src.nca_ref_multi_dev_value          mfr_ref_multi_dev_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_nca_ref_multi_dev src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_EUDAMED_REF_MULTI_DEV record
                log_debug('CLONE_MIR', 'Cloning MIR_EUDAMED_REF_MULTI_DEV (child of MIR_ADMIN_INFO)...');
                insert into mir_eudamed_ref_multi_dev tgt (
                    tgt.mir_eudamed_ref_multi_dev_id,
                    tgt.mir_admin_info_id,
                    tgt.eudamed_ref_multi_dev_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_eudamed_ref_multi_dev_pk.nextval mir_mfr_ref_multi_dev_id,
                        v_new_admin_info_pk                      mir_admin_info_id,
                        src.eudamed_ref_multi_dev_value          eudamed_ref_multi_dev_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_eudamed_ref_multi_dev src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_MFR_REF_MULTI_DEV record
                log_debug('CLONE_MIR', 'Cloning MIR_MFR_REF_MULTI_DEV (child of MIR_ADMIN_INFO)...');
                insert into mir_mfr_ref_multi_dev tgt (
                    tgt.mir_mfr_ref_multi_dev_id,
                    tgt.mir_admin_info_id,
                    tgt.mfr_ref_multi_dev_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_mfr_ref_multi_dev_pk.nextval mir_mfr_ref_multi_dev_id,
                        v_new_admin_info_pk                  mir_admin_info_id,
                        src.mfr_ref_multi_dev_value          mfr_ref_multi_dev_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_mfr_ref_multi_dev src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_NCA_REF_FSCA record
                log_debug('CLONE_MIR', 'Cloning MIR_NCA_REF_FSCA (child of MIR_ADMIN_INFO)...');
                insert into mir_nca_ref_fsca tgt (
                    tgt.mir_nca_ref_fsca_id,
                    tgt.mir_admin_info_id,
                    tgt.nca_ref_fsca_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_nca_ref_fsca_pk.nextval mir_nca_ref_fsca_id,
                        v_new_admin_info_pk             mir_admin_info_id,
                        src.nca_ref_fsca_value          nca_ref_fsca_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_nca_ref_fsca src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_EUDAMED_REF_FSCA record
                log_debug('CLONE_MIR', 'Cloning MIR_EUDAMED_REF_FSCA (child of MIR_ADMIN_INFO)...');
                insert into mir_eudamed_ref_fsca tgt (
                    tgt.mir_eudamed_ref_fsca_id,
                    tgt.mir_admin_info_id,
                    tgt.eudamed_ref_fsca_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_eudamed_ref_fsca_pk.nextval mir_eudamed_ref_fsca_id,
                        v_new_admin_info_pk                 mir_admin_info_id,
                        src.eudamed_ref_fsca_value          eudamed_ref_fsca_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_eudamed_ref_fsca src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_MFR_REF_FSCA record
                log_debug('CLONE_MIR', 'Cloning MIR_MFR_REF_FSCA (child of MIR_ADMIN_INFO)...');
                insert into mir_mfr_ref_fsca tgt (
                    tgt.mir_mfr_ref_fsca_id,
                    tgt.mir_admin_info_id,
                    tgt.mfr_ref_fsca_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_mfr_ref_fsca_pk.nextval mir_mfr_ref_fsca_id,
                        v_new_admin_info_pk             mir_admin_info_id,
                        src.mfr_ref_fsca_value          mfr_ref_fsca_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_mfr_ref_fsca src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_PSR_ID record
                log_debug('CLONE_MIR', 'Cloning MIR_PSR_ID (child of MIR_ADMIN_INFO)...');
                insert into mir_psr_id tgt (
                    tgt.mir_psr_id_id,
                    tgt.mir_admin_info_id,
                    tgt.psrid_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_psr_id_pk.nextval mir_psr_id_id,
                        v_new_admin_info_pk       mir_admin_info_id,
                        src.psrid_value           psrid_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_psr_id src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            -- Clone the MIR_PMCFPMPF_ID record
                log_debug('CLONE_MIR', 'Cloning MIR_PMCFPMPF_ID (child of MIR_ADMIN_INFO)...');
                insert into mir_pmcfpmpf_id tgt (
                    tgt.mir_pmcfpmpf_id_id,
                    tgt.mir_admin_info_id,
                    tgt.pmcfpmpfid_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_pmcfpmpf_id_pk.nextval mir_pmcfpmpf_id_id,
                        v_new_admin_info_pk            mir_admin_info_id,
                        src.pmcfpmpfid_value           psrid_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_pmcfpmpf_id src
                    where
                        src.mir_admin_info_id = (
                            select
                                p.mir_admin_info_id
                            from
                                mir_admin_info p
                            where
                                p.mir_admin_info_id = v_old_admin_info_pk
                        );

            end if;

         -- Clone Device Info
            if v_old_device_info_pk > 0 then

            -- Parent tables for Device Info:

            -- Clone the MIR_DEVICE_CLASS_MDR record
                log_debug('CLONE_MIR', 'Cloning MIR_DEVICE_CLASS_MDR (parent of MIR_DEVICE_INFO)...');
                v_new_dev_class_mdr_pk := seq_mir_device_class_mdr_pk.nextval;
                insert into mir_device_class_mdr tgt (
                    tgt.mir_device_class_mdr_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.implantable_flag,
                    tgt.active_device_flag,
                    tgt.intended_to_admin_flag,
                    tgt.sterile_conditions_flag,
                    tgt.measuring_function_flag,
                    tgt.reusable_flag,
                    tgt.software_flag,
                    tgt.systems_flag,
                    tgt.procedure_packs_flag,
                    tgt.custom_made_flag,
                    tgt.non_medical_flag,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_dev_class_mdr_pk mir_device_class_mdr_id,
                        p_new_master_id        master_id,
                        p_new_revision         revision,
                        src.implantable_flag,
                        src.active_device_flag,
                        src.intended_to_admin_flag,
                        src.sterile_conditions_flag,
                        src.measuring_function_flag,
                        src.reusable_flag,
                        src.software_flag,
                        src.systems_flag,
                        src.procedure_packs_flag,
                        src.custom_made_flag,
                        src.non_medical_flag,
                        current_timestamp      created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_device_class_mdr src
                    where
                        src.mir_device_class_mdr_id = (
                            select
                                p.mir_device_class_mdr_id
                            from
                                mir_device_info p
                            where
                                p.mir_device_info_id = v_old_device_info_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_dev_class_mdr_pk := null;
                end if;

            -- Clone the MIR_DEVICE_CLASS_IVDR record
                log_debug('CLONE_MIR', 'Cloning MIR_DEVICE_CLASS_IVDR (parent of MIR_DEVICE_INFO)...');
                v_new_dev_class_ivdr_pk := seq_mir_device_class_ivdr_pk.nextval;
                insert into mir_device_class_ivdr tgt (
                    tgt.mir_device_class_ivdr_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.self_testing_flag,
                    tgt.near_patient_testing_flag,
                    tgt.professional_testing_flag,
                    tgt.companion_diagnostics_flag,
                    tgt.reagent_flag,
                    tgt.software_flag,
                    tgt.instrument_flag,
                    tgt.sterile_conditions_flag,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_dev_class_ivdr_pk mir_device_class_ivdr_id,
                        p_new_master_id         master_id,
                        p_new_revision          revision,
                        src.self_testing_flag,
                        src.near_patient_testing_flag,
                        src.professional_testing_flag,
                        src.companion_diagnostics_flag,
                        src.reagent_flag,
                        src.software_flag,
                        src.instrument_flag,
                        src.sterile_conditions_flag,
                        current_timestamp       created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_device_class_ivdr src
                    where
                        src.mir_device_class_ivdr_id = (
                            select
                                p.mir_device_class_ivdr_id
                            from
                                mir_device_info p
                            where
                                p.mir_device_info_id = v_old_device_info_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_dev_class_ivdr_pk := null;
                end if;

            -- Clone the Device Info record
                log_debug('CLONE_MIR', 'Cloning MIR_DEVICE_INFO...');
                v_new_device_info_pk := seq_mir_device_info_pk.nextval;
                insert into mir_device_info tgt (
                    tgt.mir_device_info_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_device_class_ivdr_id,
                    tgt.mir_device_class_mdr_id,
                    tgt.udi_di,
                    tgt.udi_pi,
                    tgt.udi_di_basic,
                    tgt.udi_di_unit_use,
                    tgt.nomenclature_system,
                    tgt.nomenclature_system_other,
                    tgt.nomenclature_code,
                    tgt.nomenclature_code_text,
                    tgt.nomenclature_ct,   -- HLP-2324: Patient HCP v1.6.1.
                    tgt.trademark_name,
                    tgt.dev_description,
                    tgt.model_num,
                    tgt.catalog_ref_num,
                    tgt.serial_num,
                    tgt.lot_batch_num,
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
                    tgt.certifying_auth,
                    tgt.certifying_auth_num,
                    tgt.defective_qty,
                    tgt.created_date,
                    tgt.trademark_name_override,  -- HLP-2214: Added missing fields
                    tgt.dev_description_override,  -- HLP-2214: Added missing fields
                    tgt.model_num_override,  -- HLP-2214: Added missing fields
                    tgt.map_reported_device_id,  -- HLP-2214: Added missing field
                    tgt.br_implant_surgeon,   -- Patient HCP v1.6
                    tgt.br_explant_surgeon,   -- Patient HCP v1.6
                    tgt.explant_indication,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.breast_ipi,   -- Patient HCP v1.6
                    tgt.covid_related_flag,   -- Patient HCP v1.6
                    tgt.ce_mark,   -- Patient HCP v1.6
                    tgt.ivd_device_desc,   -- Patient HCP v1.6
                    tgt.product_name,   -- Patient HCP v1.6
                    tgt.devid_target_override,
                    tgt.product_name_override,
                    tgt.device_last_maintained_date,   -- HLP-2324: Patient HCP v1.6.1.
                    tgt.implant_filler,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.implant_profile,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.implant_volume,   -- HLP-2324: Patient HCP v1.6.2.
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    tgt.catalog_ref_num_override,
                    tgt.udi_override,
                    tgt.udi_issuing_entity
                )
                    select
                        v_new_device_info_pk    mir_device_info_id,
                        p_new_master_id         master_id,
                        p_new_revision          revision,
                        v_new_dev_class_ivdr_pk mir_device_class_ivdr_id,
                        v_new_dev_class_mdr_pk  mir_device_class_mdr_id,
                        src.udi_di,
                        src.udi_pi,
                        src.udi_di_basic,
                        src.udi_di_unit_use,
                        src.nomenclature_system,
                        src.nomenclature_system_other,
                        src.nomenclature_code,
                        src.nomenclature_code_text,
                        src.nomenclature_ct,   -- HLP-2324: Patient HCP v1.6.1.
                        src.trademark_name,
                        src.dev_description,
                        src.model_num,
                        src.catalog_ref_num,
                        src.serial_num,
                        src.lot_batch_num,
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
                        src.certifying_auth,
                        src.certifying_auth_num,
                        src.defective_qty,
                        current_timestamp       created_date,
                        src.trademark_name_override,  -- HLP-2214: Added missing fields
                        src.dev_description_override,  -- HLP-2214: Added missing fields
                        src.model_num_override,  -- HLP-2214: Added missing fields
                        src.map_reported_device_id,  -- HLP-2214: Added missing fields
                        src.br_implant_surgeon,   -- Patient HCP v1.6
                        src.br_explant_surgeon,   -- Patient HCP v1.6
                        src.explant_indication,   -- HLP-2324: Patient HCP v1.6.2.
                        src.breast_ipi,   -- Patient HCP v1.6
                        src.covid_related_flag,   -- Patient HCP v1.6
                        src.ce_mark,   -- Patient HCP v1.6
                        src.ivd_device_desc,   -- Patient HCP v1.6
                        src.product_name,   -- Patient HCP v1.6
                        src.devid_target_override,
                        src.product_name_override,
                        src.device_last_maintained_date,   -- HLP-2324: Patient HCP v1.6.1.
                        src.implant_filler,   -- HLP-2324: Patient HCP v1.6.2.
                        src.implant_profile,   -- HLP-2324: Patient HCP v1.6.2.
                        src.implant_volume,   -- HLP-2324: Patient HCP v1.6.2.
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        src.catalog_ref_num_override,
                        src.udi_override,
                        src.udi_issuing_entity
                    from
                        mir_device_info src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_device_info_pk := null;
                end if;

            -- Child tables for MIR_DEVICE_INFO:

            -- Clone the MIR_DEV_DISTRIB_COUNTRY record
                log_debug('CLONE_MIR', 'Cloning MIR_DEV_DISTRIB_COUNTRY (child of MIR_DEVICE_INFO)...');
                insert into mir_dev_distrib_country tgt (
                    tgt.mir_dev_distrib_country_id,
                    tgt.mir_device_info_id,
                    tgt.country_region_type_id,
                    tgt.country_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_dev_distrib_country_pk.nextval mir_dev_distrib_country_id,
                        v_new_device_info_pk                   mir_device_info_id,
                        src.country_region_type_id             country_region_type_id,
                        src.country_value                      country_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_dev_distrib_country src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

            -- Clone the MIR_DEV_NB_ID_NUM record
                log_debug('CLONE_MIR', 'Cloning MIR_DEV_NB_ID_NUM (child of MIR_DEVICE_INFO)...');
                insert into mir_dev_nb_id_num tgt (
                    tgt.mir_dev_nb_id_num_id,
                    tgt.mir_device_info_id,
                    tgt.nb_id_num_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_dev_nb_id_num_pk.nextval mir_dev_nb_id_num_id,
                        v_new_device_info_pk             mir_device_info_id,
                        src.nb_id_num_value              nb_id_num_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_dev_nb_id_num src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

            -- Clone the MIR_DEV_NB_CERT_NUM record
                log_debug('CLONE_MIR', 'Cloning MIR_DEV_NB_CERT_NUM (child of MIR_DEVICE_INFO)...');
                insert into mir_dev_nb_cert_num tgt (
                    tgt.mir_dev_nb_cert_num_id,
                    tgt.mir_device_info_id,
                    tgt.nb_cert_num_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_dev_nb_cert_num_pk.nextval mir_dev_nb_cert_num_id,
                        v_new_device_info_pk               mir_device_info_id,
                        src.nb_cert_num_value              nb_cert_num_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_dev_nb_cert_num src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

            -- Clone the MIR_DEVICE_INFO_DISTRIB record
                log_debug('CLONE_MIR', 'Cloning MIR_DEVICE_INFO_DISTRIB (child of MIR_DEVICE_INFO)...');
                insert into mir_device_info_distrib tgt (
                    tgt.mir_device_info_distrib_id,
                    tgt.mir_device_info_id,
                    tgt.distrib_outside_eu,
                    tgt.distrib_all_countries_flag
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_device_info_distrib_pk.nextval mir_device_info_distrib_id,
                        v_new_device_info_pk                   mir_device_info_id,
                        src.distrib_outside_eu                 distrib_outside_eu,
                        src.distrib_all_countries_flag         distrib_all_countries_flag
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_device_info_distrib src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

            -- Clone the MIR_DEVICE_INFO_GMDN_CTS record
                log_debug('CLONE_MIR', 'Cloning MIR_DEVICE_INFO_GMDN_CTS (child of MIR_DEVICE_INFO)...');
                insert into mir_device_info_gmdn_cts tgt (
                    tgt.mir_device_info_gmdn_cts_id,
                    tgt.mir_device_info_id,
                    tgt.gmdn_ct_id,
                    tgt.gmdn_ct_code
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_device_info_gmdn_cts_pk.nextval mir_device_info_gmdn_cts_id,
                        v_new_device_info_pk                    mir_device_info_id,
                        src.gmdn_ct_id                          gmdn_ct_id,
                        src.gmdn_ct_code                        gmdn_ct_code
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_device_info_gmdn_cts src
                    where
                        src.mir_device_info_id = v_old_device_info_pk;

            end if;   -- Device Info exists

         -- Clone Mfr Investigation
            if v_old_mfr_investigation_pk > 0 then

            -- Get Similar Incidents PK
                begin
                    select
                        mir_similar_incidents_id
                    into v_old_similar_incidents_pk
                    from
                        mir_mfr_investigation src
                    where
                        mir_mfr_investigation_id = v_old_mfr_investigation_pk;

                exception
                    when others then
                        null;
                end;

            -- Parent tables to MIR_MFR_INVESTIGATION:

            -- Clone the MIR_SIMILAR_INCIDENTS_PERIOD record - n0
                log_debug('CLONE_MIR', 'Cloning MIR_SIMILAR_INCIDENTS_PERIOD n0 (parent of MIR_MFR_INVESTIGATION)...');
                v_time_period_n0_pk := seq_mir_similar_incidents_period_pk.nextval;
                insert into mir_similar_incidents_period tgt (
                    tgt.mir_similar_incidents_period_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.start_date,
                    tgt.end_date,
                    tgt.country_sim_inc,
                    tgt.eea_ch_tr_sim_inc,
                    tgt.world_sim_inc,
                    tgt.country_sim_dev,
                    tgt.eea_ch_tr_sim_dev,
                    tgt.world_sim_dev,
                    tgt.mir_similar_incidents_period_type_id,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_time_period_n0_pk mir_similar_incidents_period_id,
                        p_new_master_id     master_id,
                        p_new_revision      revision,
                        src.start_date,
                        src.end_date,
                        src.country_sim_inc,
                        src.eea_ch_tr_sim_inc,
                        src.world_sim_inc,
                        src.country_sim_dev,
                        src.eea_ch_tr_sim_dev,
                        src.world_sim_dev,
                        src.mir_similar_incidents_period_type_id,
                        current_timestamp   created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_similar_incidents_period src
                    where
                        src.mir_similar_incidents_period_id = (
                            select
                                p.mir_time_period_sid_id
                            from
                                mir_similar_incidents p
                            where
                                p.mir_similar_incidents_id = v_old_similar_incidents_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_time_period_n0_pk := null;
                end if;

            -- Clone the MIR_SIMILAR_INCIDENTS_PERIOD record - n1
                log_debug('CLONE_MIR', 'Cloning MIR_SIMILAR_INCIDENTS_PERIOD n1 (parent of MIR_MFR_INVESTIGATION)...');
                v_time_period_n1_pk := seq_mir_similar_incidents_period_pk.nextval;
                insert into mir_similar_incidents_period tgt (
                    tgt.mir_similar_incidents_period_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.start_date,
                    tgt.end_date,
                    tgt.country_sim_inc,
                    tgt.eea_ch_tr_sim_inc,
                    tgt.world_sim_inc,
                    tgt.country_sim_dev,
                    tgt.eea_ch_tr_sim_dev,
                    tgt.world_sim_dev,
                    tgt.mir_similar_incidents_period_type_id,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_time_period_n1_pk mir_similar_incidents_period_id,
                        p_new_master_id     master_id,
                        p_new_revision      revision,
                        src.start_date,
                        src.end_date,
                        src.country_sim_inc,
                        src.eea_ch_tr_sim_inc,
                        src.world_sim_inc,
                        src.country_sim_dev,
                        src.eea_ch_tr_sim_dev,
                        src.world_sim_dev,
                        src.mir_similar_incidents_period_type_id,
                        current_timestamp   created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_similar_incidents_period src
                    where
                        src.mir_similar_incidents_period_id = (
                            select
                                p.mir_time_period_n1_sid_id
                            from
                                mir_similar_incidents p
                            where
                                p.mir_similar_incidents_id = v_old_similar_incidents_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_time_period_n1_pk := null;
                end if;

            -- Clone the MIR_SIMILAR_INCIDENTS_PERIOD record - n2
                log_debug('CLONE_MIR', 'Cloning MIR_SIMILAR_INCIDENTS_PERIOD n2 (parent of MIR_MFR_INVESTIGATION)...');
                v_time_period_n2_pk := seq_mir_similar_incidents_period_pk.nextval;
                insert into mir_similar_incidents_period tgt (
                    tgt.mir_similar_incidents_period_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.start_date,
                    tgt.end_date,
                    tgt.country_sim_inc,
                    tgt.eea_ch_tr_sim_inc,
                    tgt.world_sim_inc,
                    tgt.country_sim_dev,
                    tgt.eea_ch_tr_sim_dev,
                    tgt.world_sim_dev,
                    tgt.mir_similar_incidents_period_type_id,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_time_period_n2_pk mir_similar_incidents_period_id,
                        p_new_master_id     master_id,
                        p_new_revision      revision,
                        src.start_date,
                        src.end_date,
                        src.country_sim_inc,
                        src.eea_ch_tr_sim_inc,
                        src.world_sim_inc,
                        src.country_sim_dev,
                        src.eea_ch_tr_sim_dev,
                        src.world_sim_dev,
                        src.mir_similar_incidents_period_type_id,
                        current_timestamp   created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_similar_incidents_period src
                    where
                        src.mir_similar_incidents_period_id = (
                            select
                                p.mir_time_period_n2_sid_id
                            from
                                mir_similar_incidents p
                            where
                                p.mir_similar_incidents_id = v_old_similar_incidents_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_time_period_n2_pk := null;
                end if;

            -- Clone the MIR_SIMILAR_INCIDENTS_PERIOD record - n3
                log_debug('CLONE_MIR', 'Cloning MIR_SIMILAR_INCIDENTS_PERIOD n3 (parent of MIR_MFR_INVESTIGATION)...');
                v_time_period_n3_pk := seq_mir_similar_incidents_period_pk.nextval;
                insert into mir_similar_incidents_period tgt (
                    tgt.mir_similar_incidents_period_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.start_date,
                    tgt.end_date,
                    tgt.country_sim_inc,
                    tgt.eea_ch_tr_sim_inc,
                    tgt.world_sim_inc,
                    tgt.country_sim_dev,
                    tgt.eea_ch_tr_sim_dev,
                    tgt.world_sim_dev,
                    tgt.mir_similar_incidents_period_type_id,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_time_period_n3_pk mir_similar_incidents_period_id,
                        p_new_master_id     master_id,
                        p_new_revision      revision,
                        src.start_date,
                        src.end_date,
                        src.country_sim_inc,
                        src.eea_ch_tr_sim_inc,
                        src.world_sim_inc,
                        src.country_sim_dev,
                        src.eea_ch_tr_sim_dev,
                        src.world_sim_dev,
                        src.mir_similar_incidents_period_type_id,
                        current_timestamp   created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_similar_incidents_period src
                    where
                        src.mir_similar_incidents_period_id = (
                            select
                                p.mir_time_period_n3_sid_id
                            from
                                mir_similar_incidents p
                            where
                                p.mir_similar_incidents_id = v_old_similar_incidents_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_time_period_n3_pk := null;
                end if;

            -- Clone the MIR_SIMILAR_INCIDENTS record
                log_debug('CLONE_MIR', 'Cloning MIR_SIMILAR_INCIDENTS (parent to MIR_MFR_INVESTIGATION)...');
                v_new_similar_incidents_pk := seq_mir_similar_incidents_pk.nextval;
                insert into mir_similar_incidents tgt (
                    tgt.mir_similar_incidents_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_time_period_sid_id,
                    tgt.mir_time_period_n1_sid_id,
                    tgt.mir_time_period_n2_sid_id,
                    tgt.mir_time_period_n3_sid_id,
                    tgt.similar_inc_imdrf_codes_annex_a_flag,
                    tgt.similar_inc_imdrf_codes_annex_c_flag,
                    tgt.similar_inc_other_repg_codes_flag,
                    tgt.similar_inc_other_repg_codes_text,
                    tgt.similar_inc_md_codes_choice1_code,
                    tgt.similar_inc_md_codes_choice1_term,
                    tgt.similar_inc_root_cause_codes_choice1_code,
                    tgt.similar_inc_root_cause_codes_choice1_term,
                    tgt.similar_inc_other_in_house_codes,
                    tgt.similar_inc_other_in_house_codes_text,
                    tgt.similar_variant,
                    tgt.similar_variant_details,
                    tgt.number_based_on,
                    tgt.number_based_on_other_narrative,
                    tgt.how_were_determined,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_similar_incidents_pk mir_similar_incidents_id,
                        p_new_master_id            master_id,
                        p_new_revision             revision,
                        v_time_period_n0_pk        mir_time_period_sid_id,
                        v_time_period_n1_pk        mir_time_period_n1_sid_id,
                        v_time_period_n2_pk        mir_time_period_n2_sid_id,
                        v_time_period_n3_pk        mir_time_period_n3_sid_id,
                        src.similar_inc_imdrf_codes_annex_a_flag,
                        src.similar_inc_imdrf_codes_annex_c_flag,
                        src.similar_inc_other_repg_codes_flag,
                        src.similar_inc_other_repg_codes_text,
                        src.similar_inc_md_codes_choice1_code,
                        src.similar_inc_md_codes_choice1_term,
                        src.similar_inc_root_cause_codes_choice1_code,
                        src.similar_inc_root_cause_codes_choice1_term,
                        src.similar_inc_other_in_house_codes,
                        src.similar_inc_other_in_house_codes_text,
                        src.similar_variant,
                        src.similar_variant_details,
                        src.number_based_on,
                        src.number_based_on_other_narrative,
                        src.how_were_determined,
                        current_timestamp          created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_similar_incidents src
                    where
                        src.mir_similar_incidents_id = v_old_similar_incidents_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_similar_incidents_pk := null;
                end if;

            -- Clone Mfr. Investigation
                log_debug('CLONE_MIR', 'Cloning MIR_MFR_INVESTIGATION...');
                v_new_mfr_investigation_pk := seq_mir_mfr_investigation_pk.nextval;
                insert into mir_mfr_investigation tgt (
                    tgt.mir_mfr_investigation_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_similar_incidents_id,
                    tgt.mfr_prelim_analysis,
                    tgt.mfr_initial_correc_action_narrative,
                    tgt.further_investigation_narrative,
                    tgt.mfr_why_not_reportable,
                    tgt.root_cause_confirmed,
                    tgt.risk_ass_reviewed,
                    tgt.rationale_no_review,
                    tgt.risk_ass_adequate,
                    tgt.risk_ass_results,
                    tgt.imdrf_missing_code_cause_inv_narrative,
                    tgt.imdrf_missing_comp_codes_narrative,
                    tgt.corrective_action_narrative,
                    tgt.corrective_action_schedule_narrative,
                    tgt.mfr_final_comments_narrative,
                    tgt.root_causes,
                    tgt.created_date,
                    tgt.internal_outcome,
                    tgt.internal_outcome_notes
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_mfr_investigation_pk mir_mfr_investigation_id,
                        p_new_master_id            master_id,
                        p_new_revision             revision,
                        v_new_similar_incidents_pk mir_similar_incidents_id,
                        src.mfr_prelim_analysis,
                        src.mfr_initial_correc_action_narrative,
                        src.further_investigation_narrative,
                        src.mfr_why_not_reportable,
                        src.root_cause_confirmed,
                        src.risk_ass_reviewed,
                        src.rationale_no_review,
                        src.risk_ass_adequate,
                        src.risk_ass_results,
                        src.imdrf_missing_code_cause_inv_narrative,
                        src.imdrf_missing_comp_codes_narrative,
                        src.corrective_action_narrative,
                        src.corrective_action_schedule_narrative,
                        src.mfr_final_comments_narrative,
                        src.root_causes,
                        current_timestamp          created_date,
                        src.internal_outcome,
                        src.internal_outcome_notes
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_mfr_investigation src
                    where
                        src.mir_mfr_investigation_id = v_old_mfr_investigation_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_mfr_investigation_pk := null;
                end if;

            -- Child tables for Mfr. Investigation:

            -- Clone the MIR_MFR_INV_CODE_CHOICE record
                if v_new_mfr_investigation_pk is not null then
                    log_debug('CLONE_MIR', 'Cloning MIR_MFR_INV_CODE_CHOICE (child of MIR_MFR_INVESTIGATION)...');
                    insert into mir_mfr_inv_code_choice tgt (
                        tgt.mir_mfr_inv_code_choice_id,
                        tgt.mir_mfr_investigation_id,
                        tgt.mir_mfr_inv_code_choice_value,
                        tgt.mir_mfr_inv_code_choice_type_id,
                        tgt.seq_significance
                  --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    )
                        select
                            seq_mir_mfr_inv_code_choice_pk.nextval mir_mfr_inv_code_choice_id,
                            v_new_mfr_investigation_pk             mir_mfr_investigation_id,
                            src.mir_mfr_inv_code_choice_value      mir_mfr_inv_code_choice_value,
                            src.mir_mfr_inv_code_choice_type_id    mir_mfr_inv_code_choice_type_id,
                            src.seq_significance                   seq_significance
                  --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        from
                            mir_mfr_inv_code_choice src
                        where
                            src.mir_mfr_investigation_id = v_old_mfr_investigation_pk;

                end if;

            end if;   -- Mfr Investigation exists

         -- PATIENT INFO

         -- Conditionally Clone Patient Info
            if v_old_patient_info_pk > 0 then

            -- Clone the MIR_PATIENT_INFO record
                log_debug('CLONE_MIR', 'Cloning MIR_PATIENT_INFO...');
                v_new_patient_info_pk := seq_mir_patient_info_pk.nextval;
                insert into mir_patient_info tgt (
                    tgt.mir_patient_info_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.imdrf_missing_code_health_effect,
                    tgt.age_years,
                    tgt.age_months,
                    tgt.age_days,
                    tgt.gender,
                    tgt.mass_kg,
                    tgt.patient_prior_medication_narrative,
                    tgt.breast_capsulectomy_flag,   -- HLP-2324: Patient HCP v1.6.1.
                    tgt.implant_leftright,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.incision_site,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.muscle_placement,   -- HLP-2324: Patient HCP v1.6.2.
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_patient_info_pk mir_patient_info_id,
                        p_new_master_id       master_id,
                        p_new_revision        revision,
                        src.imdrf_missing_code_health_effect,
                        src.age_years,
                        src.age_months,
                        src.age_days,
                        src.gender,
                        src.mass_kg,
                        src.patient_prior_medication_narrative,
                        src.breast_capsulectomy_flag,   -- HLP-2324: Patient HCP v1.6.1.
                        src.implant_leftright,   -- HLP-2324: Patient HCP v1.6.2.
                        src.incision_site,   -- HLP-2324: Patient HCP v1.6.2.
                        src.muscle_placement,   -- HLP-2324: Patient HCP v1.6.2.
                        current_timestamp     created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_patient_info src
                    where
                        src.mir_patient_info_id = v_old_patient_info_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_patient_info_pk := null;
                end if;

            -- Child table for MIR_PATIENT_INFO:

            -- Clone the MIR_PATIENT_INFO_CODE_CHOICE record
                if v_new_patient_info_pk is not null then
                    log_debug('CLONE_MIR', 'Cloning MIR_PATIENT_INFO_CODE_CHOICE (child of MIR_PATIENT_INFO)...');
                    insert into mir_patient_info_code_choice tgt (
                        tgt.mir_patient_info_code_choice_id,
                        tgt.mir_patient_info_id,
                        tgt.mir_patient_info_choice_value,
                        tgt.mir_patient_info_choice_type_id,
                        tgt.seq_significance
                  --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    )
                        select
                            seq_mir_patient_info_code_choice_pk.nextval mir_patient_info_code_choice_id,
                            v_new_patient_info_pk                       mir_patient_info_id,
                            src.mir_patient_info_choice_value           mir_patient_info_choice_value,
                            src.mir_patient_info_choice_type_id         mir_patient_info_choice_type_id,
                            src.seq_significance                        seq_significance
                  --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        from
                            mir_patient_info_code_choice src
                        where
                            src.mir_patient_info_id = (
                                select
                                    p.mir_patient_info_id
                                from
                                    mir_patient_info p
                                where
                                    p.mir_patient_info_id = v_old_patient_info_pk
                            );

                end if;

            end if;   -- Patient Info exists

         -- CLINICAL EVENT INFO

         -- Clone Clinical Event Info
            if v_old_clinical_event_info_pk > 0 then

            -- Clone the MIR_CLINICAL_EVENT_INFO_ID record
                log_debug('CLONE_MIR', 'Cloning MIR_CLINICAL_EVENT_INFO...');
                v_new_clinical_event_info_pk := seq_mir_clinical_event_info_pk.nextval;
                insert into mir_clinical_event_info tgt (
                    tgt.mir_clinical_event_info_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.event_description_narrative,
                    tgt.imdrf_code_missing,
                    tgt.num_patients_involved,
                    tgt.current_dev_loc,
                    tgt.current_dev_loc_other_text,
                    tgt.dev_operator_at_event,
                    tgt.dev_operator_at_event_other,
                    tgt.dev_usage,
                    tgt.dev_usage_other,
                    tgt.patient_remedial_action,
                    tgt.created_date,
                    tgt.corona_confirmed_flag,   -- Patient HCP v1.6
                    tgt.devices_involved,   -- Patient HCP v1.6
                    tgt.mfr_contacted_flag,   -- Patient HCP v1.6
                    tgt.covid_test_confirmed_flag,   -- Patient HCP v1.6
                    tgt.covid_test_details,   -- Patient HCP v1.6
                    tgt.injury_status,   -- Patient HCP v1.6
                    tgt.mp_supplier,   -- Patient HCP v1.6
                    tgt.summary_flag,   -- Patient HCP v1.6
                    tgt.summary_count,   -- Patient HCP v1.6
                    tgt.event_procedure_type   -- Patient HCP v1.6.1
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_clinical_event_info_pk mir_clinical_event_info_id,
                        p_new_master_id              master_id,
                        p_new_revision               revision,
                        src.event_description_narrative,
                        src.imdrf_code_missing,
                        src.num_patients_involved,
                        src.current_dev_loc,
                        src.current_dev_loc_other_text,
                        src.dev_operator_at_event,
                        src.dev_operator_at_event_other,
                        src.dev_usage,
                        src.dev_usage_other,
                        src.patient_remedial_action,
                        current_timestamp            created_date,
                        src.corona_confirmed_flag,   -- Patient HCP v1.6
                        src.devices_involved,   -- Patient HCP v1.6
                        src.mfr_contacted_flag,   -- Patient HCP v1.6
                        src.covid_test_confirmed_flag,   -- Patient HCP v1.6
                        src.covid_test_details,   -- Patient HCP v1.6
                        src.injury_status,   -- Patient HCP v1.6
                        src.mp_supplier,   -- Patient HCP v1.6
                        src.summary_flag,   -- Patient HCP v1.6
                        src.summary_count,   -- Patient HCP v1.6
                        src.event_procedure_type   -- Patient HCP v1.6.1
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_clinical_event_info src
                    where
                        src.mir_clinical_event_info_id = v_old_clinical_event_info_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_clinical_event_info_pk := null;
                end if;

            -- Clone the MIR_CLINICAL_EVENT_INFO_CODE_CHOICE record
                if v_new_clinical_event_info_pk is not null then
                    log_debug('CLONE_MIR', 'Cloning MIR_CLINICAL_EVENT_INFO_CODE_CHOICE (child of MIR_CLINICAL_EVENT_INFO)...');
                    insert into mir_clinical_event_info_code_choice tgt (
                        tgt.mir_clinical_event_info_code_choice_id,
                        tgt.mir_clinical_event_info_id,
                        tgt.imdrf_code_choice_value,
                        tgt.seq_significance
                  --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                    )
                        select
                            seq_mir_clinical_event_info_code_choice_pk.nextval mir_clinical_event_info_code_choice_id,
                            v_new_clinical_event_info_pk                       mir_clinical_event_info_id,
                            src.imdrf_code_choice_value                        imdrf_code_choice_value,
                            src.seq_significance                               seq_significance
                  --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                        from
                            mir_clinical_event_info_code_choice src
                        where
                            src.mir_clinical_event_info_id = v_old_clinical_event_info_pk;

                end if;

            end if;   -- Clinical Event Info exists

         -- Clone Initial Reporter Info
            if v_old_initial_reporter_info_pk > 0 then

            -- Clone the MIR_REPORTER_DETAILS Initial Reporter Details record
                log_debug('CLONE_MIR', 'Cloning MIR_REPORTER_DETAILS (parent of of MIR_INITIAL_REPORTER_INFO)...');
                v_new_initial_reporter_details_pk := seq_mir_reporter_details_pk.nextval;
                insert into mir_reporter_details tgt (
                    tgt.mir_reporter_details_id,
                    tgt.org_name,
                    tgt.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.single_reg_num,
                    tgt.contact_first_name,
                    tgt.contact_last_name,
                    tgt.address,
                    tgt.street,
                    tgt.street_num,
                    tgt.city,
                    tgt.country,
                    tgt.po_box,
                    tgt.postcode,
                    tgt.phone,
                    tgt.fax,
                    tgt.email_address,
                    tgt.mir_reporter_details_type_id,
                    tgt.map_org_entities_id,
                    tgt.phone_extension,
                    tgt.created_date,
                    tgt.allow_contact_flag,   -- HLP-2214: Added missing fields
                    tgt.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                    tgt.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_initial_reporter_details_pk mir_reporter_details_id,
                        src.org_name,
                        src.parent_org_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.single_reg_num,
                        src.contact_first_name,
                        src.contact_last_name,
                        src.address,
                        src.street,
                        src.street_num,
                        src.city,
                        src.country,
                        src.po_box,
                        src.postcode,
                        src.phone,
                        src.fax,
                        src.email_address,
                        src.mir_reporter_details_type_id,
                        src.map_org_entities_id,
                        src.phone_extension,
                        current_timestamp                 created_date,
                        src.allow_contact_flag,   -- HLP-2214: Added missing fields
                        src.alt_contact_first_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_contact_last_name,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_email,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone,   -- HLP-2324: Patient HCP 1.6.1
                        src.alt_phone_extension,   -- HLP-2324: Patient HCP 1.6.1
                        src.inform_mdso_flag   -- HLP-2324: Patient HCP 1.6.1 
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_reporter_details src
                    where
                        src.mir_reporter_details_id = (
                            select
                                p.mir_reporter_details_id
                            from
                                mir_initial_reporter_info p
                            where
                                p.mir_initial_reporter_info_id = v_old_initial_reporter_info_pk
                        );

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_initial_reporter_details_pk := null;
                end if;

            -- Clone the MIR_INITIAL_REPORTER_INFO record
                log_debug('CLONE_MIR', 'Cloning MIR_INITIAL_REPORTER_INFO...');
                v_new_initial_reporter_info_pk := seq_mir_initial_reporter_info_pk.nextval;
                insert into mir_initial_reporter_info tgt (
                    tgt.mir_initial_reporter_info_id,
                    tgt.master_id,
                    tgt.revision,
                    tgt.mir_reporter_details_id,
                    tgt.initial_reporter_role,
                    tgt.initial_reporter_role_other,
                    tgt.hc_fac_report_num,
                    tgt.allow_contact_flag,
                    tgt.created_date
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        v_new_initial_reporter_info_pk    mir_initial_reporter_info_id,
                        p_new_master_id                   master_id,
                        p_new_revision                    revision,
                        v_new_initial_reporter_details_pk mir_reporter_details_id,
                        src.initial_reporter_role         initial_reporter_role,
                        src.initial_reporter_role_other   initial_reporter_role_other,
                        src.hc_fac_report_num             hc_fac_report_num,
                        src.allow_contact_flag            allow_contact_flag,
                        current_timestamp                 created_date
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_initial_reporter_info src
                    where
                        src.mir_initial_reporter_info_id = v_old_initial_reporter_info_pk;

                v_rowcount := sql%rowcount;
                if nvl(v_rowcount, 0) = 0 then
                    v_new_initial_reporter_info_pk := null;
                end if;
            end if;   -- Initial Reporter Info exists
      

         -- Clone MIR_FSCA
         -- May not be referenced from MIR_INCIDENT
            log_debug('CLONE_MIR', 'Cloning MIR_FSCA...');
            v_new_fsca_pk := seq_mir_fsca_pk.nextval;
            insert into mir_fsca tgt (
                tgt.mir_fsca_id,
                tgt.master_id,
                tgt.revision,
                tgt.advice,
                tgt.time_schedule,
                tgt.att_fsn_english_flag,
                tgt.att_fsn_nat_flag,
                tgt.att_fsn_other_flag,
                tgt.att_fsn_other_text,
                tgt.att_status,
                tgt.comments,
                tgt.description,
                tgt.progress,
                tgt.background,
                tgt.created_date
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_fsca_pk     mir_fsca_id,
                    p_new_master_id   master_id,
                    p_new_revision    revision,
                    src.advice,
                    src.time_schedule,
                    src.att_fsn_english_flag,
                    src.att_fsn_nat_flag,
                    src.att_fsn_other_flag,
                    src.att_fsn_other_text,
                    src.att_status,
                    src.comments,
                    src.description,
                    src.progress,
                    src.background,
                    current_timestamp created_date
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    mir_fsca src
                where
                    ( ( src.master_id = v_old_master_id )
                      and ( src.revision = v_old_revision ) )
                    or ( mir_fsca_id = v_old_fsca_pk );

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_fsca_pk := null;
            end if;

         -- Clone MIR_TREND
         -- May not be referenced from MIR_INCIDENT
            log_debug('CLONE_MIR', 'Cloning MIR_TREND...');
            v_new_trend_pk := seq_mir_trend_pk.nextval;
            insert into mir_trend tgt (
                tgt.mir_trend_id,
                tgt.master_id,
                tgt.revision,
                tgt.identified_date,
                tgt.desc_narrative,
                tgt.analysis_time_period,
                tgt.est_trigger_level,
                tgt.subm_individually_flag,
                tgt.subm_to_ncas_details,
                tgt.created_date
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_trend_pk    mir_trend_id,
                    p_new_master_id   master_id,
                    p_new_revision    revision,
                    src.identified_date,
                    src.desc_narrative,
                    src.analysis_time_period,
                    src.est_trigger_level,
                    src.subm_individually_flag,
                    src.subm_to_ncas_details,
                    current_timestamp created_date
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    mir_trend src
                where
                    ( ( src.master_id = v_old_master_id )
                      and ( src.revision = v_old_revision ) )
                    or ( mir_trend_id = v_old_trend_pk );

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_trend_pk := null;
            end if;

         -- Clone MIR_PSR
         -- May not be referenced from MIR_INCIDENT
            log_debug('CLONE_MIR', 'Cloning MIR_PSR...');
            v_new_psr_pk := seq_mir_psr_pk.nextval;
            insert into mir_psr tgt (
                tgt.mir_psr_id,
                tgt.master_id,
                tgt.revision,
                tgt.mir_psr_type_id,
                tgt.stage_based_on_id,
                tgt.psr_ref_num,
                tgt.created_date,
                tgt.submission_date,
                tgt.period_from,
                tgt.period_to,
                tgt.contact_first_name,
                tgt.contact_last_name,
                tgt.contact_email,
                tgt.gmdn_code,
                tgt.device_model,
                tgt.manufacturer,
                tgt.rationale_type_id,
                tgt.fsca_mfr_internal_num,
                tgt.fsca_eudamed_num,
                tgt.dsvg_ref,
                tgt.mir_based_rationale,
                tgt.mir_psr_imdrf_codes,
                tgt.imdrf_missing_narrative,
                tgt.requested_frequency,
                tgt.requested_frequency_rationale,
                tgt.important_change,
                tgt.important_change_rationale,
                tgt.mfr_analysis_changes,
                tgt.relevant_documentation_att
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_psr_pk      mir_psr_id,
                    p_new_master_id   master_id,
                    p_new_revision    revision,
                    src.mir_psr_type_id,
                    src.stage_based_on_id,
                    src.psr_ref_num,
                    current_timestamp created_date,
                    src.submission_date,
                    src.period_from,
                    src.period_to,
                    src.contact_first_name,
                    src.contact_last_name,
                    src.contact_email,
                    src.gmdn_code,
                    src.device_model,
                    src.manufacturer,
                    src.rationale_type_id,
                    src.fsca_mfr_internal_num,
                    src.fsca_eudamed_num,
                    src.dsvg_ref,
                    src.mir_based_rationale,
                    src.mir_psr_imdrf_codes,
                    src.imdrf_missing_narrative,
                    src.requested_frequency,
                    src.requested_frequency_rationale,
                    src.important_change,
                    src.important_change_rationale,
                    src.mfr_analysis_changes,
                    src.relevant_documentation_att
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    mir_psr src
                where
                    ( ( src.master_id = v_old_master_id )
                      and ( src.revision = v_old_revision ) )
                    or ( mir_psr_id = v_old_psr_pk );

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_psr_pk := null;
            end if;

         -- Clone MIR_PSR_PARTICIPATING_COUNTRY
            if v_new_psr_pk is not null then
                log_debug('CLONE_MIR', 'Cloning MIR_PSR -> MIR_PSR_PARTICIPATING_COUNTRY...');
                insert into mir_psr_participating_country tgt (
                    tgt.mir_psr_participating_country_id,
                    tgt.mir_psr_id,
                    tgt.country_value
               --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
                )
                    select
                        seq_mir_psr_participating_country_pk.nextval mir_psr_participating_country_id,
                        v_new_psr_pk                                 mir_psr_id,
                        src.country_value
               --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                    from
                        mir_psr_participating_country src
                    where
                        src.mir_psr_id = (
                            select
                                psr.mir_psr_id
                            from
                                mir_psr psr
                            where
                                ( ( psr.master_id = v_old_master_id )
                                  and ( psr.revision = v_old_revision ) )
                                or ( mir_psr_id = v_old_psr_pk )
                        );

                v_rowcount := sql%rowcount;
            end if;

         -- Clone PSR_APPROVAL (Parent)
         -- PSR Approval is a different Master ID
         -- Not referenced from MIR_INCIDENT.  Referenced from PSR_BATCH
            log_debug('CLONE_MIR', 'Cloning PSR_APPROVAL...');
            v_new_psr_approval_pk := seq_psr_approval_pk.nextval;
            insert into psr_approval tgt (
                tgt.psr_approval_id,
                tgt.master_id,
                tgt.revision,
                tgt.psr_identifier,
                tgt.approval_status,
                tgt.approval_start_date,
                tgt.approval_end_date,
                tgt.gmdn_code,
                tgt.created_date,
                tgt.model_num,
                tgt.report_date,
                tgt.api_response
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_psr_approval_pk,
                    p_new_master_id master_id,
                    p_new_revision  revision,
                    src.psr_identifier,
                    src.approval_status,
                    src.approval_start_date,
                    src.approval_end_date,
                    src.gmdn_code,
                    src.created_date,
                    src.model_num,
                    src.report_date,
                    src.api_response
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    psr_approval src
                where
                        src.master_id = v_old_master_id
                    and src.revision = v_old_revision;

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_psr_approval_pk := null;
            end if;

         -- Clone PSR_BATCH (Child)
         -- Not referenced from MIR_INCIDENT.
         -- references PSR_APPROVAL as a shared parent
            log_debug('CLONE_MIR', 'Cloning PSR_APPROVAL -> PSR_BATCH...');
            v_new_psr_batch_pk := seq_psr_batch_pk.nextval;
            insert into psr_batch tgt (
                tgt.psr_batch_id,
                tgt.psr_approval_id,
                tgt.master_id,
                tgt.revision,
                tgt.psr_identifier,
                tgt.created_date,
                tgt.submission_date,
                tgt.ae_from_date,
                tgt.ae_to_date,
                tgt.contact_first_name,
                tgt.contact_last_name,
                tgt.contact_email,
                tgt.gmdn_code,
                tgt.model_num,
                tgt.manufacturer,
                tgt.api_response
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_psr_batch_pk    psr_batch_id,
                    v_new_psr_approval_pk psr_approval_id,
                    p_new_master_id       master_id,
                    p_new_revision        revision,
                    src.psr_identifier,
                    src.created_date,
                    src.submission_date,
                    src.ae_from_date,
                    src.ae_to_date,
                    src.contact_first_name,
                    src.contact_last_name,
                    src.contact_email,
                    src.gmdn_code,
                    src.model_num,
                    src.manufacturer,
                    src.api_response
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    psr_batch src
                where
                        src.master_id = v_old_master_id
                    and src.revision = v_old_revision;

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_psr_batch_pk := null;
            end if;

         -- SAE BATCH (Parent)
         -- Not referenced from MIR_INCIDENT.
            log_debug('CLONE_MIR', 'Cloning SAE_BATCH...');
            v_new_sae_batch_pk := seq_sae_batch_pk.nextval;
            insert into sae_batch tgt (
                tgt.sae_batch_id,
                tgt.master_id,
                tgt.revision,
                tgt.sae_identifier,
                tgt.gbni_clinical_investigation,
                tgt.eudamed_id,
                tgt.ci_title,
                tgt.cip_number,
                tgt.report_type,
                tgt.reporting_period_quarter,
                tgt.reporting_period_annual,
                tgt.iras_project_id,
                tgt.mhra_ci_id,
                tgt.org_name,
                tgt.contact_first_name,
                tgt.contact_last_name,
                tgt.contact_email,
                tgt.reference_numbers,
                tgt.reference_member_states,
                tgt.devices_used_to_date,
                tgt.devices_used_to_date_per_country,
                tgt.patient_enrolled_to_date,
                tgt.patient_enrolled_to_date_per_country,
                tgt.report_date,
                tgt.device_type,
                tgt.model_num,
                tgt.api_response
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_sae_batch_pk,
                    p_new_master_id master_id,
                    p_new_revision  revision,
                    src.sae_identifier,
                    src.gbni_clinical_investigation,
                    src.eudamed_id,
                    src.ci_title,
                    src.cip_number,
                    src.report_type,
                    src.reporting_period_quarter,
                    src.reporting_period_annual,
                    src.iras_project_id,
                    src.mhra_ci_id,
                    src.org_name,
                    src.contact_first_name,
                    src.contact_last_name,
                    src.contact_email,
                    src.reference_numbers,
                    src.reference_member_states,
                    src.devices_used_to_date,
                    src.devices_used_to_date_per_country,
                    src.patient_enrolled_to_date,
                    src.patient_enrolled_to_date_per_country,
                    src.report_date,
                    src.device_type,
                    src.model_num,
                    src.api_response
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    sae_batch src
                where
                        src.master_id = v_old_master_id
                    and src.revision = v_old_revision;

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_sae_batch_pk := null;
            end if;

         -- Clone MIR_SAE (Child)
         -- Not referenced from MIR_INCIDENT.
            log_debug('CLONE_MIR', 'Cloning SAE_BATCH -> MIR_SAE...');
            v_new_sae_pk := seq_mir_sae_pk.nextval;
            insert into mir_sae tgt (
                tgt.mir_sae_id,
                tgt.sae_batch_id,   -- MISSING FK
                tgt.master_id,
                tgt.revision,
                tgt.status,
                tgt.subject_id,
                tgt.country_code,
                tgt.sae_dd,
                tgt.event_classification,
                tgt.procedure_sponsor_assessment,
                tgt.procedure_inv_assessment,
                tgt.device_sponsor_assessment,
                tgt.device_inv_assessment,
                tgt.unanticipated_sade,
                tgt.investigation_arm,
                tgt.event_status,
                tgt.event_resolution_date,
                tgt.sae_id_code,
                tgt.patient_onset_age
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_sae_pk    mir_sae_id,
                    v_new_sae_batch_pk,   -- MISSING FK
                    p_new_master_id master_id,
                    p_new_revision  revision,
                    src.status,
                    src.subject_id,
                    src.country_code,
                    src.sae_dd,
                    src.event_classification,
                    src.procedure_sponsor_assessment,
                    src.procedure_inv_assessment,
                    src.device_sponsor_assessment,
                    src.device_inv_assessment,
                    src.unanticipated_sade,
                    src.investigation_arm,
                    src.event_status,
                    src.event_resolution_date,
                    src.sae_id_code,
                    src.patient_onset_age
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    mir_sae src
                where
                        src.master_id = v_old_master_id
                    and src.revision = v_old_revision;

            v_rowcount := sql%rowcount;
            if nvl(v_rowcount, 0) = 0 then
                v_new_sae_pk := null;
            end if;

         -- TREND_BATCH
         -- Not referenced from MIR_INCIDENT.
            log_debug('CLONE_MIR', 'Cloning TREND_BATCH...');
            v_new_trend_batch_pk := seq_trend_batch_pk.nextval;
            insert into trend_batch tgt (
                tgt.trend_batch_id,
            --TGT.TREND_ID,
                tgt.master_id,
                tgt.revision,
                tgt.report_date,
                tgt.org_name,
                tgt.contact_first_name,
                tgt.contact_last_name,
                tgt.contact_email,
                tgt.report_type,
                tgt.adverse_event_from_date,
                tgt.adverse_event_to_date,
                tgt.adverse_event_from_date_format,
                tgt.adverse_event_to_date_format,
                tgt.nca_report_num,
                tgt.mfr_ref_num,
                tgt.nomenclature_code,
                tgt.model_num,
                tgt.imdrf_code_choice1,
                tgt.imdrf_clinical_code_choice1,
                tgt.imdrf_health_code_choice1
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_trend_batch_pk trend_batch_id,
            --SRC.TREND_ID,
                    p_new_master_id      master_id,
                    p_new_revision       revision,
                    src.report_date,
                    src.org_name,
                    src.contact_first_name,
                    src.contact_last_name,
                    src.contact_email,
                    src.report_type,
                    src.adverse_event_from_date,
                    src.adverse_event_to_date,
                    src.adverse_event_from_date_format,
                    src.adverse_event_to_date_format,
                    src.nca_report_num,
                    src.mfr_ref_num,
                    src.nomenclature_code,
                    src.model_num,
                    src.imdrf_code_choice1,
                    src.imdrf_clinical_code_choice1,
                    src.imdrf_health_code_choice1
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    trend_batch src
                where
                        src.master_id = v_old_master_id
                    and src.revision = v_old_revision;

            v_rowcount := sql%rowcount;
         --IF NVL(v_rowcount, 0) = 0 THEN v_new_PSR_pk := NULL; END IF;

         -- ROOT INCIDENT

         -- Clone the MIR_INCIDENT record
            log_debug('CLONE_MIR', 'Cloning MIR_INCIDENT...');
            v_new_incident_pk := seq_mir_incident_pk.nextval;
            insert into mir_incident tgt (
                tgt.mir_incident_id,
                tgt.master_id,
                tgt.revision,
                tgt.mir_admin_info_id,
                tgt.mir_device_info_id,
                tgt.mir_mfr_investigation_id,
                tgt.mir_patient_info_id,
                tgt.mir_clinical_event_info_id,
                tgt.mir_initial_reporter_info_id,
                tgt.version,
                tgt.creation_date,
                tgt.form_language,
                tgt.additional_comments_narrative,
                tgt.created_date,
                tgt.mir_fsca_id,
                tgt.mir_trend_id,
                tgt.mir_psr_id
            --TGT.LAST_MODIFIED_DATE   -- HALO_MART change column
            )
                select
                    v_new_incident_pk              mir_incident_id,
                    p_new_master_id                master_id,
                    p_new_revision                 revision,
                    v_new_admin_info_pk            mir_admin_info_id,
                    v_new_device_info_pk           mir_device_info_id,
                    v_new_mfr_investigation_pk     mir_mfr_investigation_id,
                    v_new_patient_info_pk          mir_patient_info_id,
                    v_new_clinical_event_info_pk   mir_clinical_event_info_id,
                    v_new_initial_reporter_info_pk mir_initial_reporter_info_id,
                    src.version,
                    src.creation_date              creation_date,
                    src.form_language,
                    src.additional_comments_narrative,
                    current_timestamp              created_date,
                    v_new_fsca_pk                  mir_fsca_id,
                    v_new_trend_pk                 mir_trend_id,
                    v_new_psr_pk                   mir_psr_id
            --SRC.LAST_MODIFIED_DATE   -- HALO_MART change column
                from
                    mir_incident src
                where
                    mir_incident_id = v_old_incident_pk;

        end if;

        commit;

      -- Code the cloned MIR (not strictly necessary)
      --MIR_CODING.CODE_MIR (v_old_master_id => p_New_Master_ID, v_old_revision => p_New_Revision);
        return v_new_incident_pk;
    exception
        when others then
         -- Log Error
            rollback to sp_before_clone_mir;
            log_error('CLONE_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_mir;

   -- Overload taking MASTER_ID + REVISION as input parameters
    function clone_mir (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number is
        v_old_incident_pk number;
        v_new_incident_pk number;
    begin
        log_debug('CLONE_MIR', 'BEGIN p_Master_ID='
                               || p_master_id
                               || ', p_Revision='
                               || p_revision
                               || ', p_New_Master_ID='
                               || p_new_master_id
                               || ', p_New_Revision='
                               || p_new_revision);

      -- Look up the MASTER_ID + REVISION of existing incident recod
        select
            mir_incident_id
        into v_old_incident_pk
        from
            mir_incident
        where
                master_id = p_master_id
            and revision = p_revision;

        v_new_incident_pk := clone_mir(
            p_mir_incident_id => v_old_incident_pk,
            p_new_master_id   => p_new_master_id,
            p_new_revision    => p_new_revision
        );

        return v_new_incident_pk;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('CLONE_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end clone_mir;

end mir_management;
/

