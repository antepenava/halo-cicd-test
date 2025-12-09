-- liquibase formatted sql
-- changeset HALO:1764246455599 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_icsr_wwuid_always_update.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_icsr_wwuid_always_update.sql:null:2223f7ad23ce254e58beae0aca74d9643c3c2bd7:create

create or replace procedure halo.gom_add_icsr_wwuid_always_update (
    p_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:           Populates WWUID field for ICSR records
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0, HLP-8892, created as a copy of GOM_ADD_ICSR_WWUID - this version of the automation ALWAYS update c.1.1 (re-generates) and push the original value into c.1.9.1.r
  ------------------------------------------------ 
    l_master_id  number := gom_get_instance_master_id(p_instance_id);
    l_revision   number := gom_current_prec_revision(l_master_id);
    l_wwuid      varchar2(100);
    l_orig_c_1_1 varchar2(1000);
    l_country    varchar2(10);
    l_rec_org    number;
    l_sender_id  varchar(100);
    l_exists     number;
    l_reftype    varchar2(1000);
begin  

    -- Generate WWUID from reporter Country or event country
    select
        nvl(rep.c_2_r_3,(
            select
                e_i_9
            from
                gom_e2br3_e
            where
                    master_id = l_master_id
                and revision = l_revision
                and e_i_9 is not null
            order by
                seq_num
            fetch first 1 rows only
        )),
        c.c_1_1
    into
        l_country,
        l_orig_c_1_1
    from
        gom_process_master gm
        left join gom_e2br3_c        c on c.master_id = gm.master_id
                                   and c.revision = gm.revision
        left join gom_e2br3_c_2_r    rep on gm.master_id = rep.master_id
                                         and rep.revision = gm.revision
                                         and rep.c_2_r_5 = 1 /* Primary reporter */
    where
            gm.master_id = l_master_id
        and gm.current_revision = 1
        and rownum = 1; /* Safe as there should only be one primary reporter in the case */
    if l_country is not null then
        -- get record organization
        begin
            select
                master_orgentity_id
            into l_rec_org
            from
                gom_process_master
            where
                    master_id = l_master_id
                and current_revision = 1;

        exception
            when others then
                l_rec_org := null;
        end;
        -- get identifier    
        begin
            select
                go.e2b_identifier
            into l_sender_id
            from
                gom_process_master gm,
                gom_orgentities    go
            where
                    go.orgentities_id = gm.master_id
                and go.revision = gm.revision
                and gm.current_revision = 1
                and gm.master_id = l_rec_org;

        exception
            when others then
                l_sender_id := null;
        end;

        l_wwuid := l_country
                   || '-'
                   || nvl(l_sender_id,
                          gom_get_common_profile_value('Submission', 'DEFAULT R3 SENDERIDENTIFIER'))
                   || '-'
                   || l_master_id;

        -- Add reference
        select
            count(1)
        into l_exists
        from
            gom_e2br3_c_1_9_1_r
        where
                master_id = l_master_id
            and revision = l_revision
            and c_1_9_1_r_2 = l_orig_c_1_1;

        dbms_output.put_line('l_exists: '
                             || l_exists
                             || ' l_orig_c_1_1: '
                             || l_orig_c_1_1
                             || ' l_wwuid: ' || l_wwuid);

        if
            l_exists = 0
            and l_orig_c_1_1 is not null
            and l_orig_c_1_1 != l_wwuid
        then
            dbms_output.put_line(' Inside if ');
            begin
                begin
                    -- Use the configured duplicate search ref. type for this workflow - or default to 'Original c.1.1 identifier'
                    select
                        nvl(lv_charval6, 'Original c.1.1 identifier')
                    into l_reftype
                    from
                        gom_lv
                    where
                            lv_refid = 744
                        and lv_numval3 = (
                            select
                                master_wf_id
                            from
                                gom_process_master
                            where
                                    current_revision = 1
                                and master_id = l_master_id
                        );

                exception
                    when others then
                        l_reftype := 'Original c.1.1 identifier';
                end;

                dbms_output.put_line('l_refType: ' || l_reftype);
                insert into gom_e2br3_c_1_9_1_r (
                    id,
                    master_id,
                    revision,
                    c_1_9_1_r_1,
                    c_1_9_1_r_2,
                    last_modified_date
                ) values ( gom_e2br3_c_1_9_1_r_seq.nextval,
                           l_master_id,
                           l_revision,
                           l_reftype,
                           l_orig_c_1_1,
                           current_timestamp );

                dbms_output.put_line('After insert in GOM_E2BR3_C_1_9_1_R');
            exception
                when others then
                    dbms_output.put_line('Error ' || sqlerrm);  
				--null;
            end;

        end if;
        -- Update Safety report ID  
        update gom_e2br3_c
        set
            c_1_1 = l_wwuid
        where
                master_id = l_master_id
            and revision = l_revision;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'WWUID set to: ' || l_wwuid,
            p_pending_jobs => 0
        );

        commit;
    end if;

exception
    when no_data_found then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Unable to set WWUID. Country is blank ' || l_wwuid,
            p_pending_jobs => 0
        );
end;
/

