-- liquibase formatted sql
-- changeset HALO:1764324689669 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_metadata.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_metadata.sql:null:463c937ddf834236004f776bf1f06bfaa4c37797:create

create or replace package body halo.gom_metadata as /****************************************************************************** 
   NAME:       GOM_METADATA 
   PURPOSE:    Imports metadata values (accept / reject) via page 671 
   REVISIONS: 
   Ver        Date          Author                  Description 
   ---------  ----------    -----------             ------------------------------------ 
   17.0       2025-01-28    Amit Kumar              HLP-11483: Added GOM_E2BR3_G_K_DEVICE table and removed hardcoded MIR data-element
   16.1       2024-11-29    VK                      HLP-11221 Added trim to format values in the metadata table before insert
   16.0       2024-07-22    PSP                     Added gom_process_master table - HLP-9822  
   15.0       2024-05-09    PSP                     HLP-XXX Added fix for erroneous seq2 values (mitagating errors in extraction where possible) 
   14.0       2024-04-23    PSP                     HLP-XXX Added l_G_K_9_I_2_R_table support (causality)     
   13.0       2024-04-04    PSP                     HLP-8617 Added Clob support
   12.0       2024-03-24    PSP                     Updated score logic for ICSR  
   11.0       2024-03-04    PSP                     Updated logic to avoid multiple processing of non-repeatable fields (Narrative and C-tables)  
   10.0       2024-02-14    PSP                     Completed Refactored and simplified. FU detection changed and only partially available. Removing definition of a primary key as concept (all elements at same level treated the same) 
   9.0        2024-02-14    PSP                     HLP-8014: Added new unique element name attribute support   
   8.0        2023-06-13    psp                     HLP-3950, Fixed matching logic to ignore upper/lower case for product primary key column  
   7.0        2023-05-22    psp                     HLP-4658, Added support for past history (drug/event) 
                                                              Refactored to fix issues in various scenarios (insert / full update / partial update, mixed insert/updates, auto-accept, manual partial accept)   
   6.0        2023-05-04	Ajay Jain				HLP-3908 Change POST_PROCESS_ELEMENTS to use confidence score for ICSR cases. 
   5.0		  2023-02-23	Ajay Jain				HLP-3790 Change ACCEPT_ELEMENT to user override value for device elements 
   4.4		  2022-09-23    Ajay Jain				Added code for auto accept and auto reject based on Threshold. 
   3.0		  2022-08-24    Ajay Jain				Remove code to load Device AI data to Halo tables as it handled in genric section now. 
   2.0		  2022-07-27    Ajay Jain				Added code to load Device AI data to Halo tables. 
   1.0        2022-02-22    Peter Stroyer Pallesen  Created 
******************************************************************************/
    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;

    function format_values (
        p_input clob
    ) return clob is
        l_formatted clob;
    begin
        l_formatted := replace(p_input, ';', '');
        l_formatted := trim(replace(l_formatted, '''', ''''''));
        return l_formatted;
    end; 

/****************************************************************************** 
   NAME:       POST_PROCESS_ELEMENTS 
   PURPOSE:    Prepares the sequence numbers to align with existing HALO data including matching of existing vs. new elements. The PROC. auto-accepts items above the threshold. 
   REVISIONS: 
   Ver        Date          Author                  Description 
   ---------  ----------    -----------             ------------------------------------ 
   1.0        2022-02-22    Peter Stroyer Pallesen  Created (added Substance and product tables) 
   1.1        2022-02-23    Peter Stroyer Pallesen  Added Dosage tables 
   1.2        2022-07-04    psp, Removed case sentitiveness in primary key comparisons 
******************************************************************************/
    procedure post_process_elements (
        p_wf_task_instance_id number default null,
        p_master_id           number default null,
        p_master_revision     number default null
    ) is

        l_halo_seq          number;
        l_master_id         number := nvl(p_master_id,
                                  gom_get_instance_master_id(p_wf_task_instance_id));
        l_revision          number := nvl(p_master_revision,
                                 gom_current_prec_revision(l_master_id));  

    -- General items 
        l_seq1              gom_master_metadata.seq1%type;
        l_score             gom_master_metadata.score%type;
        l_confidence_score  gom_master_metadata.confidence_score%type;
        l_parent_id         gom_master_metadata.parent_id%type;
        l_halo_parent_pk_id gom_master_metadata.halo_parent_pk_id%type;
        l_halo_pk_id        gom_master_metadata.halo_pk_id%type;
        l_dataelement_name  gom_master_metadata.dataelement_name%type;
        l_seq2              gom_master_metadata.seq2%type;
        l_seq3              gom_master_metadata.seq3%type;
        l_dataelement_value gom_master_metadata.dataelement_value%type;
        l_id                gom_master_metadata.id%type;
    begin 

        -- Clean erroneous seq2 numbers if added for tables where seq2 never applies. This resolves issues with extracted values.
        update gom_master_metadata
        set
            seq2 = seq1
        where
                master_id = l_master_id
            and master_revision = l_revision
            and dataelement_name in (
                select
                    unique_element_name
                from
                    view_dataelements
                where
                    tablename in ( l_patient_table, l_case_table, l_narrative_table )
                union
                select
                    elementname
                from
                    view_dataelements
                where
                    tablename in ( l_patient_table, l_case_table, l_narrative_table )
            )
            and nvl(seq2, seq1) != seq1;

        -- clean metadata first which master has no confidence_score
        delete from gom_master_metadata
        where
                master_id = l_master_id
            and confidence_score is null;

        commit;

        ---------------------------------------------- 
        -- Re-map sequences to HALO PKs (reserve sequences up front) 
        ---------------------------------------------- 
        l_halo_pk_id := null; 

        -- Add HALO primary keys (reserve sequences) 
        for rec in (
            select distinct
                m.seq1             seq1,
                upper(d.tablename) tablename,
                m.dataelement_name
            from
                     gom_master_metadata m
                join view_dataelements d on ( d.unique_element_name = m.dataelement_name
                                              or d.elementname = m.dataelement_name )
            where
                    m.master_id = l_master_id
                and m.master_revision = l_revision
        ) loop                                                     

            -- Reserve unique sequences (PK) for each target type

            -- ADD NEW ELEMENTS HERE AS NEEDED --

            if rec.tablename = l_product_table then
                l_halo_pk_id := gom_e2br3_g_k_seq.nextval;
            elsif rec.tablename = l_event_table then
                l_halo_pk_id := gom_e2br3_e_seq.nextval;
            elsif rec.tablename = l_past_event_table then
                l_halo_pk_id := gom_e2br3_d_7_1_r_seq.nextval;
            elsif rec.tablename = l_past_drug_table then
                l_halo_pk_id := gom_e2br3_d_8_r_seq.nextval;
            elsif rec.tablename = l_product_substance_table then
                l_halo_pk_id := gom_e2br3_g_k_2_3_r_seq.nextval;
            elsif rec.tablename = l_product_dosage_table then
                l_halo_pk_id := gom_e2br3_g_k_4_r_seq.nextval;
            elsif rec.tablename = l_c_1_10_r_table then
                l_halo_pk_id := gom_e2br3_c_1_10_r_seq.nextval;
            elsif rec.tablename = l_c_1_9_1_r_table then
                l_halo_pk_id := gom_e2br3_c_1_9_1_r_seq.nextval;
            elsif rec.tablename = l_c_2_r_table then
                l_halo_pk_id := gom_e2br3_c_2_r_seq.nextval;
            elsif rec.tablename = l_c_4_r_table then
                l_halo_pk_id := gom_e2br3_c_4_r_seq.nextval;
            elsif rec.tablename = l_c_5_1_r_table then
                l_halo_pk_id := gom_e2br3_c_5_1_r_seq.nextval;
            elsif rec.tablename = l_d_10_7_1_r_table then
                l_halo_pk_id := gom_e2br3_d_10_7_1_r_seq.nextval;
            elsif rec.tablename = l_d_10_8_r_table then
                l_halo_pk_id := gom_e2br3_d_10_8_r_seq.nextval;
            elsif rec.tablename = l_d_7_1_r_table then
                l_halo_pk_id := gom_e2br3_d_7_1_r_seq.nextval;
            elsif rec.tablename = l_d_8_r_table then
                l_halo_pk_id := gom_e2br3_d_8_r_seq.nextval;
            elsif rec.tablename = l_d_9_2_r_table then
                l_halo_pk_id := gom_e2br3_d_9_2_r_seq.nextval;
            elsif rec.tablename = l_d_9_4_r_table then
                l_halo_pk_id := gom_e2br3_d_9_4_r_seq.nextval;
            elsif rec.tablename = l_gom_e2br3_f_r_table then
                l_halo_pk_id := gom_e2br3_f_r_seq.nextval;
            elsif rec.tablename = l_gom_e2br3_g_k_7_r_table then
                l_halo_pk_id := gom_e2br3_g_k_7_r_seq.nextval;
            elsif rec.tablename = l_gom_ee2br3_g_k_9_i_2_r_table then
                l_halo_pk_id := gom_e2br3_g_k_9_i_seq.nextval;
            elsif rec.tablename = l_product_device_table then
                l_halo_pk_id := seq_gom_e2br3_g_k_device_pk.nextval;
            elsif rec.tablename = l_imdrf_annex_table then
                l_halo_pk_id := seq_gom_e2br3_e_x_refs_pk.nextval;  

            -- Non-repeatable tables - these might already be created, so we check for existing IDs
            elsif rec.tablename = l_patient_table then
                begin
                    -- Patient might already be there
                    begin
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 134'));
                        select
                            id
                        into l_halo_pk_id
                        from
                            gom_e2br3_d
                        where
                                master_id = l_master_id
                            and revision = l_revision;
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 136'));
                    exception
                        when others then
                            select
                                max(m.halo_pk_id)
                            into l_halo_pk_id
                            from
                                gom_master_metadata m
                            where
                                    m.master_id = l_master_id
                                and m.master_revision = l_revision
                                and ( m.dataelement_name = rec.dataelement_name
                                      and halo_pk_id is not null );

                    end;

                    if l_halo_pk_id is null then
                        l_halo_pk_id := gom_e2br3_d_seq.nextval;
                    end if;
                end;
            elsif rec.tablename = l_narrative_table then
                begin
                    -- Narrative might already be there
                    begin
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 152'));
                        select
                            id
                        into l_halo_pk_id
                        from
                            gom_e2br3_h
                        where
                                master_id = l_master_id
                            and revision = l_revision;
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 154'));
                    exception
                        when others then
                            select
                                max(m.halo_pk_id)
                            into l_halo_pk_id
                            from
                                gom_master_metadata m
                            where
                                    m.master_id = l_master_id
                                and m.master_revision = l_revision
                                and ( m.dataelement_name = rec.dataelement_name
                                      and halo_pk_id is not null );

                    end;

                    if l_halo_pk_id is null then
                        l_halo_pk_id := gom_e2br3_h_seq.nextval;
                    end if;
                end;
            elsif rec.tablename = l_case_table then
                begin
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 166'));
                    select
                        id
                    into l_halo_pk_id
                    from
                        gom_e2br3_c
                    where
                            master_id = l_master_id
                        and revision = l_revision;
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 168'));
                exception
                    when others then
                        select
                            max(m.halo_pk_id)
                        into l_halo_pk_id
                        from
                            gom_master_metadata m
                        where
                                m.master_id = l_master_id
                            and m.master_revision = l_revision
                            and ( m.dataelement_name = rec.dataelement_name
                                  and halo_pk_id is not null );

                end;

                if l_halo_pk_id is null then
                    l_halo_pk_id := gom_e2br3_c_seq.nextval;
                end if;
            else
                l_halo_pk_id := null; -- No PK needed - i.e. for gom_process_master
            end if; 

            -- Align all other items (within the same table) having the same SEQ1
            if l_halo_pk_id is not null then  
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 178, rec.seq1: '||rec.seq1||', rec.tablename: '||rec.tablename||', l_C_2_R_table: '||l_C_2_R_table||', L_HALO_PK_ID: '||L_HALO_PK_ID));
                update gom_master_metadata m
                set
                    halo_pk_id = l_halo_pk_id
                where
                        m.master_id = l_master_id
                    and m.master_revision = l_revision
                    and ( m.seq1 = rec.seq1 /*or rec.tablename = l_C_2_R_table*/ ) -- Set all reporter rows to the same reporter in HALO. 19.Dec 2024 PSP, removed custom reporter logic.
                    and ( (
                        select distinct
                            tablename
                        from
                            view_dataelements d
                        where
                            ( d.unique_element_name = m.dataelement_name
                              or d.elementname = m.dataelement_name )
                    ) = rec.tablename ); 
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 185'));

                -- Set parent ID in linked "children" 
                update gom_master_metadata m
                set
                    halo_parent_pk_id = l_halo_pk_id
                where
                        m.master_id = l_master_id
                    and m.master_revision = l_revision
                    and m.seq2 = rec.seq1
                    and m.seq1 != nvl(m.seq2, m.seq1); -- Only add a parent PK if the element is a "child" element (seq1 != seq2)
            end if;

        end loop;

        commit; 

        ------------------------------------------ 
        -- Auto-accept items above threshold (GENERIC FOR ALL TABLES managed via Data elements) 
        ------------------------------------------     

        -- Process parents first 
        for rec in (
            select
                me.id,
                vd.threshold            lower_score,
                vd.confidence_threshold upper_score,
                me.score                ai_score,
                confidence_score        ai_conf_score
            from
                gom_master_metadata me
                left join view_dataelements   vd on ( vd.unique_element_name = me.dataelement_name
                                                    or vd.elementname = me.dataelement_name )
            where
                    me.master_id = l_master_id
                and me.master_revision = l_revision
                and nvl(me.verified_state, 0) not in ( 1, 2, 3 ) -- Not yet processed (accepted or rejected) 
                and nvl(me.seq2, me.seq1) = me.seq1 -- Process parent records first 
                and me.score_type = 3 /* Extracted field values */
        ) loop
            begin 
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 220'));
                select
                    seq1,
                    score,
                    confidence_score,
                    halo_parent_pk_id,
                    halo_pk_id,
                    dataelement_name,
                    seq2,
                    dataelement_value
                into
                    l_seq1,
                    l_score,
                    l_confidence_score,
                    l_halo_parent_pk_id,
                    l_halo_pk_id,
                    l_dataelement_name,
                    l_seq2,
                    l_dataelement_value
                from
                    gom_master_metadata
                where
                        id = rec.id
                    and score_type = 3; 
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 227'));
            exception
                when others then
                    continue; -- Skip to next  
            end;

            if ( 
                        -- Device specific logic for auto-accept 

             (
                rec.ai_score >= rec.upper_score
                and l_dataelement_name in ( l_imdrf_code_choice_value )
            )
            or  
                        -- All other 
             (
                rec.ai_conf_score >= rec.upper_score
                and l_dataelement_name not in ( l_imdrf_code_choice_value )
            ) ) then
                accept_element(
                    p_id                         => rec.id,
                    p_halo_parent_pk_id          => l_halo_parent_pk_id,
                    p_parent_id                  => null, -- LEGACY 
                    p_halo_pk_id                 => l_halo_pk_id,
                    p_dataelement_name           => l_dataelement_name,
                    p_master_id                  => l_master_id,
                    p_master_revision            => l_revision,
                    p_seq1                       => l_seq1,
                    p_seq2                       => l_seq2,
                    p_app_user                   => 'Auto-accepted',
                    p_dataelement_value          => l_dataelement_value,
                    p_dataelement_value_override => null
                );

            elsif  
                        -- Device specific logic for auto-reject 

             (
                rec.ai_score < rec.upper_score
                and l_dataelement_name in ( l_imdrf_code_choice_value )
            )
            or  
                            -- All other 
             (
                rec.ai_conf_score < rec.lower_score
                and l_dataelement_name not in ( l_imdrf_code_choice_value )
            ) then
                reject_element(
                    p_id         => rec.id,
                    p_app_user   => 'Auto-rejected',
                    p_halo_pk_id => l_halo_pk_id
                );
            end if;

        end loop;

        commit;            

        ------------------------------------------------------------- 
        -- Process child records 
        ------------------------------------------------------------- 
        for rec in (
            select
                me.id,
                vd.threshold            lower_score,
                vd.confidence_threshold upper_score,
                me.score                ai_score,
                confidence_score        ai_conf_score
            from
                gom_master_metadata me
                left join view_dataelements   vd on ( vd.unique_element_name = me.dataelement_name
                                                    or vd.elementname = me.dataelement_name )
            where
                    me.master_id = l_master_id
                and me.master_revision = l_revision
                and nvl(me.verified_state, 0) not in ( 1, 2, 3 ) -- Not yet processed (accepted or rejected) 
                and exists (
                    select
                        1
                    from
                        gom_master_metadata parent
                    where
                            parent.master_id = l_master_id
                        and parent.master_revision = l_revision
                        and nvl(parent.verified_state, 0) = 1
                ) -- At least one parent item is accepted 
                and me.halo_parent_pk_id is not null -- Only auto-import if the parent link exists 
                and me.score_type = 3
        ) loop
            log_debug('POST_PROCESS_ELEMENTS', 'GOM_METADATA loop, P_MASTER_ID: '
                                               || p_master_id
                                               || '. L_DATAELEMENT_NAME: '
                                               || l_dataelement_name
                                               || ' L_SEQ1: '
                                               || l_seq1
                                               || ' L_SEQ2: '
                                               || l_seq2);

            begin 
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 301'));
                select
                    seq1,
                    score,
                    confidence_score,
                    halo_parent_pk_id,
                    halo_pk_id,
                    dataelement_name,
                    seq2,
                    dataelement_value,
                    seq3
                into
                    l_seq1,
                    l_score,
                    l_confidence_score,
                    l_halo_parent_pk_id,
                    l_halo_pk_id,
                    l_dataelement_name,
                    l_seq2,
                    l_dataelement_value,
                    l_seq3
                from
                    gom_master_metadata
                where
                        id = rec.id
                    and score_type = 3; 
                --insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 309'));
            exception
                when others then
                    continue; -- Skip to next  
            end;

            if ( 
                        -- Device specific logic for auto-accept 

             (
                rec.ai_score >= rec.upper_score
                and l_dataelement_name in ( l_imdrf_code_choice_value )
            )
            or  
                        -- All other 
             (
                rec.ai_conf_score >= rec.upper_score
                and l_dataelement_name not in ( l_imdrf_code_choice_value )
            ) ) then
                accept_element(
                    p_id                         => rec.id,
                    p_halo_parent_pk_id          => l_halo_parent_pk_id,
                    p_parent_id                  => null, -- LEGACY 
                    p_halo_pk_id                 => l_halo_pk_id,
                    p_dataelement_name           => l_dataelement_name,
                    p_master_id                  => l_master_id,
                    p_master_revision            => l_revision,
                    p_seq1                       => l_seq1,
                    p_seq2                       => l_seq2,
                    p_app_user                   => 'Auto-accepted',
                    p_dataelement_value          => l_dataelement_value,
                    p_dataelement_value_override => null,
                    p_seq3                       => l_seq3
                );
            elsif -- Device specific logic for auto-reject 
             (
                rec.ai_score < rec.upper_score
                and l_dataelement_name in ( l_imdrf_code_choice_value )
            )
            or  
                            -- All other 
             (
                rec.ai_conf_score < rec.lower_score
                and l_dataelement_name not in ( l_imdrf_code_choice_value )
            ) then
                reject_element(
                    p_id         => rec.id,
                    p_app_user   => 'Auto-rejected',
                    p_halo_pk_id => l_halo_pk_id
                );
            end if;

        end loop;

        commit; 

        -- If running as automation - move ahead. 
        if p_wf_task_instance_id is not null then
            gom_complete_wf_step_bot(p_wf_task_instance_id);
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Metadata updated - use the Score review button to see the result',
                p_pending_jobs => 0
            );

        end if;

    exception
        when others then
            if p_wf_task_instance_id is not null then  
               -- insert into GK_DEBUG values (current_timestamp, TO_CLOB('Master ID: '||l_master_id||', Line 378'));
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to process metatadata. See the Score review for details.',
                    p_pending_jobs => 0
                );

            end if;
    end; 

/****************************************************************************** 
   NAME:       ACCEPT_ELEMENT 
   PURPOSE:    Accepts metadata elements into the case forms 
   REVISIONS: 
   Ver        Date          Author                  Description 
   ---------  ----------    -----------             ------------------------------------ 
   1.0        2022-02-22    Peter Stroyer Pallesen  Created 
   2.0        2023-05-19    psp                     Added call to post_proc_elements to refresh the metadata   
******************************************************************************/
    procedure accept_element (
        p_id                         number,
        p_parent_id                  number, -- Legacy value - kept for compatibility 
        p_halo_parent_pk_id          number,
        p_halo_pk_id                 number,
        p_dataelement_name           varchar2,
        p_master_id                  number,
        p_master_revision            number,
        p_seq1                       number, -- Generic Item ID 
        p_seq2                       number, -- Generic Item parent ID 
        p_app_user                   varchar2,
        p_dataelement_value          clob,
        p_dataelement_value_override clob,
        p_seq3                       number default null
    ) is

        l_table_name                   varchar2(500);
        l_column_name                  varchar2(500);
        l_halo_pk_id                   number := p_halo_pk_id;
        l_halo_parent_pk_id            number := p_halo_parent_pk_id;
        l_value                        clob;
        l_p243_mir_patient_info_id     number;
        l_p244_mir_clcal_event_info_id number;
        l_mir_clinical_event_info_id   number;
        l_gom_e2br3_e_x_references_id  number;
        l_exists                       number;
        l_error                        varchar2(4000 char);
        l_value_char                   varchar2(4000 char);
    begin
        log_debug('ACCEPT_ELEMENT', 'GOM_METADATA accept_element P_MASTER_ID: '
                                    || p_master_id
                                    || '. P_HALO_PK_ID: '
                                    || p_halo_pk_id
                                    || ' P_DATAELEMENT_NAME: '
                                    || p_dataelement_name
                                    || ' P_SEQ1: '
                                    || p_seq1);

        begin
            select
                tablename,
                columnname
            into
                l_table_name,
                l_column_name
            from
                view_dataelements
            where
                ( unique_element_name = p_dataelement_name
                  or elementname = p_dataelement_name );

        exception
            when others then
                l_table_name := null;
                l_column_name := null;
        end; 

        -- Custom logic per table groups 

        -- ADD NEW ELEMENTS HERE AS NEEDED --

        if l_table_name = l_master_table then
            ---------------------------- 
            -- "Master" elements
            ----------------------------             
            l_value := format_values(nvl(p_dataelement_value_override, p_dataelement_value));
            execute immediate 'select count(1) from '
                              || l_table_name
                              || ' where master_id = :2 and revision = :3'
            into l_exists
                using p_master_id, p_master_revision;
            if dbms_lob.getlength(l_value) <= 4000 then
                l_value_char := to_char(l_value);
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                        using l_value_char;

                end if; -- No support of inserts - master must be created before processing metadata      
            else -- CLOB sized values
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                        using l_value_char;

                end if; -- No support of inserts - master must be created before processing metadata      
            end if;

        elsif l_table_name = l_event_table
        or l_table_name = l_product_table
        or l_table_name = l_past_event_table
        or l_table_name = l_past_drug_table
        or l_table_name = l_patient_table
        or l_table_name = l_case_table 

            -- Repeatable but not linked to a specific parent 
        or l_table_name = l_c_1_10_r_table
        or l_table_name = l_c_1_9_1_r_table
        or l_table_name = l_c_2_r_table
        or l_table_name = l_c_4_r_table
        or l_table_name = l_c_5_1_r_table
        or l_table_name = l_d_10_7_1_r_table
        or l_table_name = l_d_10_8_r_table
        or l_table_name = l_d_7_1_r_table
        or l_table_name = l_d_8_r_table
        or l_table_name = l_d_9_2_r_table
        or l_table_name = l_d_9_4_r_table
        or l_table_name = l_gom_e2br3_f_r_table
        or l_table_name = l_narrative_table then
            log_debug('ACCEPT_ELEMENT', 'GOM_METADATA accept_element step 2, P_MASTER_ID: '
                                        || p_master_id
                                        || '. P_HALO_PK_ID: '
                                        || p_halo_pk_id
                                        || ' P_DATAELEMENT_NAME: '
                                        || p_dataelement_name
                                        || ' P_SEQ1: '
                                        || p_seq1);

            ---------------------------- 
            -- "Parent" elements - Tables that are not repeating under another repeatable item
            ----------------------------             
            l_value := format_values(nvl(p_dataelement_value_override, p_dataelement_value));
            execute immediate 'select count(1) from '
                              || l_table_name
                              || ' where ID = :1 and master_id = :2 and revision = :3'
            into l_exists
                using l_halo_pk_id, p_master_id, p_master_revision;
            if dbms_lob.getlength(l_value) <= 4000 then
                l_value_char := to_char(l_value);
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and ID = '
                                      || l_halo_pk_id
                        using l_value_char;

                else -- insert                      
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (id, master_id, revision, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', :1)'
                        using l_value_char;
                end if;

            else -- CLOB sized values
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and ID = '
                                      || l_halo_pk_id
                        using l_value;

                else -- insert                      
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (id, master_id, revision, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', :1)'
                        using l_value;
                end if;
            end if;

        elsif  

        ---------------------------- 
        -- "Child" elements - Tables that are repeating under another repeatable item
        ----------------------------             

         l_table_name = l_product_dosage_table
        or l_table_name = l_product_substance_table
        or l_table_name = l_gom_e2br3_g_k_7_r_table then       

            ---------------------------- 
            -- Product child forms 
            ----------------------------   

            l_value := format_values(nvl(p_dataelement_value_override, p_dataelement_value));
            execute immediate 'select count(1) from '
                              || l_table_name
                              || ' where ID = :1 and master_id = :2 and revision = :3'
            into l_exists
                using l_halo_pk_id, p_master_id, p_master_revision;
            if dbms_lob.getlength(l_value) <= 4000 then
                l_value_char := to_char(l_value);
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and ID = '
                                      || l_halo_pk_id
                        using l_value_char;

                else -- insert as seq. no is blank.                    
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (id, master_id, revision, product_id, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', '
                                      || l_halo_parent_pk_id
                                      || ', :1)'
                        using l_value_char;
                end if;

            else
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and ID = '
                                      || l_halo_pk_id
                        using l_value_char;

                else -- insert as seq. no is blank.                    
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (id, master_id, revision, product_id, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', '
                                      || l_halo_parent_pk_id
                                      || ', :1)'
                        using l_value_char;
                end if;
            end if;

        elsif  
        ---------------------------- 
        -- "Child" elements - Product Device Tables that are repeating under another repeatable item
        ----------------------------             

         l_table_name = l_product_device_table then       

            ---------------------------- 
            -- Product child forms 
            ----------------------------   

            l_value := format_values(nvl(p_dataelement_value_override, p_dataelement_value));
            execute immediate 'select count(1) from '
                              || l_table_name
                              || ' where GOM_E2BR3_G_K_DEVICE_ID = :1 and master_id = :2 and revision = :3'
            into l_exists
                using l_halo_pk_id, p_master_id, p_master_revision;
            if dbms_lob.getlength(l_value) <= 4000 then
                l_value_char := to_char(l_value);
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and GOM_E2BR3_G_K_DEVICE_ID = '
                                      || l_halo_pk_id
                        using l_value_char;

                else -- insert as seq. no is blank.                    
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (GOM_E2BR3_G_K_DEVICE_ID, master_id, revision, GOM_E2BR3_G_K_ID, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', '
                                      || l_halo_parent_pk_id
                                      || ', :1)'
                        using l_value_char;
                end if;

            else
                if l_exists > 0 then
                    execute immediate 'update '
                                      || l_table_name
                                      || ' set '
                                      || l_column_name
                                      || ' = :1 '
                                      || 'where master_id = '
                                      || p_master_id
                                      || ' and revision = '
                                      || p_master_revision
                                      || ' and GOM_E2BR3_G_K_DEVICE_ID = '
                                      || l_halo_pk_id
                        using l_value_char;

                else -- insert as seq. no is blank.                    
                    execute immediate 'insert into '
                                      || l_table_name
                                      || ' (GOM_E2BR3_G_K_DEVICE_ID, master_id, revision, GOM_E2BR3_G_K_ID, '
                                      || l_column_name
                                      || ') values ('
                                      || l_halo_pk_id
                                      || ', '
                                      || p_master_id
                                      || ', '
                                      || p_master_revision
                                      || ', '
                                      || l_halo_parent_pk_id
                                      || ', :1)'
                        using l_value_char;
                end if;
            end if;

        elsif  
        ---------------------------- 
        -- "Child" elements - IMDRF codes
        ----------------------------             

         l_table_name = l_imdrf_annex_table --This should probably have a specific event/product parent as currently it's shared between the whole case

         then       

            ---------------------------- 
            -- Product child forms 
            ----------------------------   

            l_value := format_values(nvl(p_dataelement_value_override, p_dataelement_value));
            execute immediate 'select count(1) from '
                              || l_table_name
                              || ' where GOM_E2BR3_E_X_REFERENCES_ID = :1 and master_id = :2 and revision = :3 and REF_VALUE = :4'
            into l_exists
                using l_halo_pk_id, p_master_id, p_master_revision, l_value;

            l_value_char := to_char(l_value);
            if l_exists = 0 then
                execute immediate 'insert into '
                                  || l_table_name
                                  || ' (GOM_E2BR3_E_X_REFERENCES_ID, master_id, revision, GOM_E2BR3_G_K_ID, '
                                  || l_column_name
                                  || ') values ('
                                  || l_halo_pk_id
                                  || ', '
                                  || p_master_id
                                  || ', '
                                  || p_master_revision
                                  || ', '
                                  || l_halo_parent_pk_id
                                  || ', :1)'
                    using l_value_char;
            end if;

        else
            return;
        end if; 

        -- Update metadata table 
        update gom_master_metadata
        set
            verified_state = 1, -- Accepted  
            verified_by_user = p_app_user,
            verified_lastchanged_time = current_timestamp,
            dataelement_value_override = p_dataelement_value_override
        where
            id = p_id;

    exception
        when others then
            l_error := l_error
                       || ' Details: '
                       || sqlerrm; 

        -- Update metadata table with error flag 
            update gom_master_metadata
            set
                verified_state = 3, -- Error 
                verified_by_user = p_app_user,
                reason_description = 'Acceptance failed due to the following error: ' || l_error,
                verified_lastchanged_time = current_timestamp,
                dataelement_value_override = p_dataelement_value_override
            where
                id = p_id;

    end; 

    /****************************************************************************** 
   NAME:       REJECT_ELEMENT 
   PURPOSE:    Rejects metadata elements into the case forms 
   REVISIONS: 
   Ver        Date          Author                  Description 
   ---------  ----------    -----------             ------------------------------------ 
   1.0        2022-02-22    Peter Stroyer Pallesen  Created 
******************************************************************************/
    procedure reject_element (
        p_id         number,
        p_app_user   varchar2,
        p_halo_pk_id number
    ) is
        l_halo_pk_id number := p_halo_pk_id;
    begin  

        -- Some calls do not pass the halo_pk_id - make sure to populate if available in the table 
        if l_halo_pk_id is null then
            begin
                select
                    halo_pk_id
                into l_halo_pk_id
                from
                    gom_master_metadata
                where
                    id = p_id;

            exception
                when others then
                    null;
            end;
        end if; 

        -- Update metadata table 
        update gom_master_metadata
        set
            verified_state = 2, -- Rejected  
            verified_by_user = p_app_user,
            verified_lastchanged_time = current_timestamp
        where
            id = p_id; 

        -- Reject any children linked to the rejected item 
        if p_halo_pk_id is null then
            update gom_master_metadata
            set
                verified_state = 2, -- Rejected  
                verified_by_user = p_app_user,
                verified_lastchanged_time = current_timestamp
            where
                parent_id = p_id;

        end if;

    end;

end;
/

