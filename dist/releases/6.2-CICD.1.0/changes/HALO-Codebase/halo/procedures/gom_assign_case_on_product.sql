-- liquibase formatted sql
-- changeset HALO:1764246457602 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_assign_case_on_product.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_assign_case_on_product.sql:null:428374829bd0a3690edc21b73a16bc3666271768:create

create or replace procedure halo.gom_assign_case_on_product (
    p_instance_id number
) is
------------------------------------------------
-- Purpose:            This automation procedure assigns records to users based on product links defined in gom_lv 540   
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2023-06-12 Created (VK)  
------------------------------------------------
    l_master_id number := gom_get_instance_master_id(p_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
    l_user_id   varchar2(40);
begin
    select
        u.user_login_id
    into l_user_id
    from
             gom_e2br3_g_k g
        join halo.map_reported_term m on g.map_reported_term_id = m.map_reported_term_id
        join halo.mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
        join halo.mpd_mp            mp on mp.mpd_mp_id = l.mpd_mp_id
        join gom_lv                 lv on mp.halo_code = lv.lv_charval1
                          and lv.lv_refid = 540
        join gom_users              u on lv.lv_numval1 = u.user_id
                            and nvl(u.deleted, 0) = 0
    where
            g.master_id = l_master_id
        and g.revision = l_revision
    fetch first 1 row only;

    if l_user_id is not null then
        update gom_process_master
        set
            master_user_id = l_user_id
        where
                master_id = l_master_id
            and revision = l_revision;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Case assigned to'
                       || l_user_id
                       || 'because product-user link is configured.',
            p_pending_jobs => null
        );

    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'No product-user link found.',
            p_pending_jobs => null
        );
    end if;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ASSIGN_CASE_ON_PRODUCT', 4,
                                 'ERROR:GOM_ASSIGN_CASE_ON_PRODUCT failed for:'
                                 || l_master_id
                                 || l_revision
                                 || sqlerrm);
end gom_assign_case_on_product;
/

