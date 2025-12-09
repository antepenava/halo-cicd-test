-- liquibase formatted sql
-- changeset HALO:1764246504408 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_populate_form_fields_from_prod_coding.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_populate_form_fields_from_prod_coding.sql:null:089c8c5c1898f86805404e1e49cf60778a1ec043:create

create or replace procedure halo.gom_populate_form_fields_from_prod_coding (
    p_wf_task_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:           Populate drug substances from the coded product substance(s)
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0 2023-06-04 psp, HLP-5091, Created (PSP)
  --                    2.0 2023-06-16 psp, added recall of icsr coding after populating fields (https://insife.atlassian.net/browse/HLP-5424)
  --                    3.0, 2023-06-16 psp, updated to use joins (not left join) to only merge records that actually has config. data https://insife.atlassian.net/browse/HLP-5341
  ------------------------------------------------ 

    l_master_id number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
begin 
    
        -- Merge substance(s) from the coded MP into the E2BR3 substance fields:
    merge into gom_e2br3_g_k_2_3_r r
    using (
        select
            k.id product_id,
            k.master_id,
            k.revision,
            k.g_k_2_2,
            sn.substance_name,
            ing.low_amount_numer_value,
            ing.low_amount_numer_unit_id
        from
                 gom_e2br3_g_k k
            join mpd_mp mp
            join gom_process_master m on m.master_id = mp.master_id
                                         and m.revision = mp.revision
                                         and m.current_revision = 1
                                         and nvl(m.master_deactivated, 0) = 0
                                         and m.master_wf_id = 721 -- INTERNAL PRODUCTS ONLY
            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
            join mpd_sp_link_mp_pp  l on pp.mpd_mp_pp_id = l.mpd_mp_pp_id
            join mpd_sp             sp on l.mpd_sp_id = sp.mpd_sp_id
            join mpd_sp_ing         ing on ing.mpd_sp_id = sp.mpd_sp_id
            join mpd_substance sub
            join mpd_substance_name sn on sn.mpd_substance_id = sub.mpd_substance_id on sub.mpd_substance_id = ing.mpd_substance_id on
            to_char(mp.halo_code) = k.mpid_target_override
        where
                sp.name_variation_type_id = 10
            and k.master_id = l_master_id
            and k.revision = l_revision
    ) coded_sub
            /* Primary key section - merge into substance if the coded name(s) is not already present in either the name override or the verbatim field */
    on ( coded_sub.master_id = r.master_id
                     and coded_sub.revision = r.revision
                     and coded_sub.product_id = r.product_id
                     and ( upper(coded_sub.substance_name) = upper(nvl(r.substance_name_override, r.g_k_2_3_r_1)) ) )
    when matched then update
    set r.g_k_2_3_r_3a = nvl(r.g_k_2_3_r_3a, coded_sub.low_amount_numer_value),
        r.g_k_2_3_r_3b = nvl(r.g_k_2_3_r_3b, coded_sub.low_amount_numer_unit_id)
    when not matched then
    insert (
        product_id,
        master_id,
        revision,
        substance_name_override,
        g_k_2_3_r_1,
        g_k_2_3_r_3a,
        g_k_2_3_r_3b )
    values
        ( coded_sub.product_id,
          coded_sub.master_id,
          coded_sub.revision,
          coded_sub.substance_name,
          coded_sub.substance_name,
          coded_sub.low_amount_numer_value,
          coded_sub.low_amount_numer_unit_id );

    
        -- Merge dosage(s) from the coded MP into the E2BR3 dosage fields:
    merge into gom_e2br3_g_k_4_r r
    using (
        select
            k.id product_id,
            k.master_id,
            k.revision,
            k.g_k_2_2,
            pp.mpd_st_pharm_form_id
        from
                 gom_e2br3_g_k k
            join mpd_mp mp
            join gom_process_master m on m.master_id = mp.master_id
                                         and m.revision = mp.revision
                                         and m.current_revision = 1
                                         and nvl(m.master_deactivated, 0) = 0
                                         and m.master_wf_id = 721 -- INTERNAL PRODUCTS ONLY
            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id on to_char(mp.halo_code) = k.mpid_target_override
        where
                k.master_id = l_master_id
            and k.revision = l_revision
    ) coded_dos
            /* Primary key section - merge into substance if the coded name(s) is not already present in either the name override or the verbatim field */
    on ( coded_dos.master_id = r.master_id
                     and coded_dos.revision = r.revision
                     and coded_dos.product_id = r.product_id
                     and ( ( coded_dos.mpd_st_pharm_form_id ) = ( r.g_k_4_r_9_1_codelist ) ) )
    when not matched then
    insert (
        product_id,
        master_id,
        revision,
        g_k_4_r_9_1_codelist )
    values
        ( coded_dos.product_id,
          coded_dos.master_id,
          coded_dos.revision,
          coded_dos.mpd_st_pharm_form_id );

    -- Recode again after addition of additional details
    event_management.icsr_updated(l_master_id, l_revision);
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => null,
        p_notes        => 'Substance- and dose details populated from the coded product information',
        p_pending_jobs => null
    );

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to populate Substance- and dose details populated from the coded product information: '
                       || sqlerrm
                       || ' '
                       || dbms_utility.format_error_backtrace,
            p_pending_jobs => null
        );
end;
/

