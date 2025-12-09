-- liquibase formatted sql
-- changeset HALO:1764324910515 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_icsr_wwuid.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_icsr_wwuid.sql:null:0db8787f3507b876efb5192ab240472848f4848d:create

create or replace procedure halo.gom_add_icsr_wwuid (
    p_instance_id in number default null,
    p_master_id   in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:           Populates WWUID field for ICSR records
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0, 2023-08-22 Created (VK) HLP-6086
  --                    2.0, 2023-10-27 JD, use E2B_IDENTIFIER configured for owner org to build the wwuid (HLP-6584)
  --                    2.1, 2024-01-24 Changed the regex to allow special characters in the mid section
  --                    3.0, 2024-09-10 LM: HLP-9346 Merged procedures GOM_ADD_ICSR_WWUID and GOM_ADD_ICSR_WWUID_ALWAYS_UPDATE, added switches for WWUID generating and adding reference
  ------------------------------------------------ 
    l_master_id        number := nvl(
        gom_get_instance_master_id(p_instance_id),
        p_master_id
    );
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_wwuid            varchar2(100);
    l_wwuid_valid      number;
    l_c_1_8_1          varchar2(100);
    l_c_1_1            varchar2(100);
    l_country          varchar2(10);
    l_rec_org          number;
    l_sender_id        varchar(100);
    l_exists           number;
    l_reftype          varchar2(1000);
    l_orig_c_1_1       varchar2(1000);
    l_c_1_8_1_valid    number;
    l_generate_wwuid   number := nvl(
        gom_get_common_profile_value(
            parameter => 'GOM_ADD_ICSR_WWUID',
            key       => 'Generate WWUID',
            flip      => 0
        ),
        1
    );
    l_add_reference    number := nvl(
        gom_get_common_profile_value(
            parameter => 'GOM_ADD_ICSR_WWUID',
            key       => 'Add reference',
            flip      => 0
        ),
        0
    );
    l_preservec11_flag varchar2(10 char) := nvl(
        halo.gom_get_common_profile_value('R3 Timestamps and identifiers', 'Preserve original case identifier (c.1.1)'),
        'Yes'
    );
begin 
    --Check if WWUID is valid or if it needs to be generated
    begin
        select
            case
                when regexp_like ( upper(c_1_1),
                                   '^[A-Z]{2}-{1}.{1,}-{1}\S{1}' ) then
                    1
                else
                    0
            end,
            c_1_1,
            case
                when regexp_like ( upper(c_1_8_1),
                                   '^[A-Z]{2}-{1}.{1,}-{1}\S{1}' ) then
                    1
                else
                    0
            end,
            c_1_8_1
        into
            l_wwuid_valid,
            l_c_1_1,
            l_c_1_8_1_valid,
            l_c_1_8_1
        from
            gom_e2br3_c
        where
                master_id = l_master_id
            and revision = l_revision;

    exception
        when no_data_found then
            null; /* Case not yet populated */
    end;

    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ADD_ICSR_WWUID', 1,
                             ' l_wwuid_valid: '
                             || l_wwuid_valid
                             || ' l_generate_wwuid :'
                             || l_generate_wwuid);

    if (
        l_generate_wwuid = 1
        and l_wwuid_valid != 1
    )
    or (
        l_generate_wwuid = 0
        and l_c_1_8_1 is null
    ) then
	
      --Generate WWUID from reporter Country or event country
        begin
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
            halo_db_logger.write_log('Core',
                                     'HALO',
                                     null,
                                     'GOM_ADD_ICSR_WWUID',
                                     1,
                                     'GOM_ADD_ICSR_WWUID: l_country: '
                                     || l_country
                                     || ' l_orig_c_1_1: '
                                     || l_orig_c_1_1
                                     || ' l_master_id: '
                                     || to_char(l_master_id));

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
            
            --get identifier    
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

                if l_preservec11_flag = 'No' then
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ADD_ICSR_WWUID', 2,
                                             'GOM_ADD_ICSR_WWUID: UPDATEING C_1_1 and C_1_8_1 for CASE: '
                                             || l_master_id
                                             || '.');

                    update gom_e2br3_c
                    set
                        c_1_1 = l_wwuid,
                        c_1_8_1 = l_c_1_8_1
                    where
                            master_id = l_master_id
                        and revision = l_revision;

                end if;

                if nvl(l_c_1_1, '-') = nvl(l_c_1_8_1, '-') then  
               -- WWUI is invalid and based on an invalid safety report id > update  
                    l_c_1_8_1 := l_wwuid;
                end if;  
            
            -- Update Safety report ID  
                update gom_e2br3_c
                set
                    c_1_1 = l_wwuid,
                    c_1_8_1 = l_c_1_8_1
                where
                        master_id = l_master_id
                    and revision = l_revision;

                if l_c_1_8_1_valid != 1 then
                    if l_wwuid_valid != 1 then
                        l_c_1_8_1 := l_wwuid;
                    else
                        l_c_1_8_1 := l_c_1_1;
                    end if;
               
               -- Update Safety report ID 
                    update gom_e2br3_c
                    set
                        c_1_8_1 = l_c_1_8_1
                    where
                            master_id = l_master_id
                        and revision = l_revision;

                end if;

                if l_add_reference = 1 then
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

                    if
                        l_exists = 0
                        and l_orig_c_1_1 is not null
                        and l_orig_c_1_1 != l_wwuid
                    then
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

                        exception
                            when others then
                                null;
                        end;

                    end if;

                end if;

                if p_instance_id is not null then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 0,
                        p_notes        => 'WWUID set to: ' || l_wwuid,
                        p_pending_jobs => 1
                    );
                end if;

            end if;

        end;
    end if;

exception
    when no_data_found then
        if p_instance_id is not null then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'Unable to set WWUID. Country is blank ' || l_wwuid,
                p_pending_jobs => 1
            );

        end if;
end;
/

