-- liquibase formatted sql
-- changeset HALO:1764329054458 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_products.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_products.sql:null:cb463eb66fb9369d5441d36264507a33ef3d44a5:create

create or replace force editionable view halo.view_gom_products (
    product_id,
    non_prop_name,
    revision,
    current_revision,
    master_user_id,
    master_revision,
    master_current_revision,
    master_id,
    master_lastchanged,
    master_createtime,
    master_orgentity_id,
    master_orgentity,
    master_product_id,
    master_product,
    master_territory,
    master_study_id,
    master_study,
    master_title,
    master_description,
    master_wf_id,
    master_wf_name,
    master_notes,
    master_duedate,
    master_type,
    master_type_name,
    master_coreprocess,
    master_process,
    master_parent_id,
    master_orgentity_dest_id,
    master_dest_orgentity,
    active_substance,
    formulation,
    concentration,
    concentration_unit,
    mah_id,
    mah,
    ibd,
    approval_date,
    active_substance_id
) as
    select
        gp.product_id,
        gp.non_prop_name,
        gp.revision,
        gp.current_revision,
        gm.master_user_id,
        gm.revision         master_revision,
        gm.current_revision master_current_revision,
        gm.master_id,
        gm.master_lastchanged,
        gm.master_createtime,
        gm.master_orgentity_id,
        gm.orgentity        master_orgentity,
        gm.master_product_id,
        gm.product          master_product,
        gm.territory        master_territory,
        gm.master_study_id,
        gm.study            master_study,
        gm.master_title,
        gm.master_description,
        gm.master_wf_id,
        gm.wf_name          master_wf_name,
        gm.master_notes,
        gm.master_duedate,
        gm.master_type,
        gm.type             master_type_name,
        gm.master_coreprocess,
        gm.process          master_process,
        gm.master_parent_id,
        gm.master_orgentity_dest_id,
        gm.dest_orgentity   master_dest_orgentity,
        gp.active_substance,
        gp.formulation,
        gp.concentration,
        gp.concentration_unit,
        gp.mah              mah_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gp.mah
        )                   mah,
        gp.ibd,
        gp.approval_date,
        gp.active_substance_id
    from
        view_gom_process_master gm
        left join gom_products            gp on gm.master_id = gp.product_id
                                     and gm.revision = gp.revision
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id in ( 721, 1701 )
/* Obs: legacy view! */;

