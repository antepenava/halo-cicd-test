-- liquibase formatted sql
-- changeset HALO:1764329053740 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_orgentities.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_orgentities.sql:null:35ce4fd28243f66cfbfa22b687284628e09d31b1:create

create or replace force editionable view halo.view_gom_orgentities (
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
    master_parent_title,
    master_orgentity_dest_id,
    master_dest_orgentity,
    orgentities_phone,
    orgentities_24h,
    orgentities_fax,
    orgentities_email,
    orgentities_type,
    type,
    orgentities_agreementid,
    orgentities_eu_obligations,
    orgentities_agreementdescr,
    orgentities_name,
    orgentities_address,
    orgentities_postal,
    orgentities_city,
    orgentities_country,
    country,
    orgentities_createtime,
    orgentities_lastchanged,
    orgentities_id,
    orgentities_changedby,
    orgentities_rep_destination,
    orgentities_other_contacts,
    revision,
    current_revision,
    orgentities_blinded_identifier,
    orgentities_url,
    orgentities_benchmark_grouping,
    orgentities_benchmark_grouping_name,
    orgentities_email_other,
    orgentities_email_clin,
    product_families,
    product,
    orgentities_roles_description,
    orgentities_contract_no,
    "Mailbox (Marketed)",
    "Mailbox (Clinical)",
    "Mailbox (Unblinded)",
    "AGREEMENT OWNED BY",
    "AGREEMENT OWNER",
    "AGREEMENT LOCATION"
) as
    select
        gm.master_user_id,
        gm.revision                       master_revision,
        gm.current_revision               master_current_revision,
        gm.master_id,
        gm.master_lastchanged,
        gm.master_createtime,
        gm.master_orgentity_id,
        gm.orgentity                      master_orgentity,
        gm.master_product_id,
        gm.product                        master_product,
        gm.territory                      master_territory,
        gm.master_study_id,
        gm.study                          master_study,
        gm.master_title,
        gm.master_description,
        gm.master_wf_id,
        gm.wf_name                        master_wf_name,
        gm.master_notes,
        gm.master_duedate,
        gm.master_type,
        gm.type                           master_type_name,
        gm.master_coreprocess,
        gm.process                        master_process,
        gm.master_parent_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_parent_id
        )                                 master_parent_title,
        gm.master_orgentity_dest_id,
        gm.dest_orgentity                 master_dest_orgentity,
        go.orgentities_phone,
        go.orgentities_24h,
        go.orgentities_fax,
        go.orgentities_email,
        go.orgentities_type,
        typ.type,
        go.orgentities_agreementid,
        go.orgentities_eu_obligations,
        go.orgentities_agreementdescr,
        go.orgentities_name,
        go.orgentities_address,
        go.orgentities_postal,
        go.orgentities_city,
        go.orgentities_country,
        gm.territory                      country,
        go.orgentities_createtime,
        go.orgentities_lastchanged,
        go.orgentities_id,
        go.orgentities_changedby,
        go.orgentities_rep_destination,
        go.orgentities_other_contacts,
        go.revision,
        go.current_revision,
        go.orgentities_blinded_identifier,
        go.orgentities_url,
        go.orgentities_benchmark_grouping orgentities_benchmark_grouping,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 50
                and lv_numval1 = go.orgentities_benchmark_grouping
        )                                 orgentities_benchmark_grouping_name,
        go.orgentities_email_other,
        go.orgentities_email_clin,
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_id in (
                    select
                        regexp_substr(go.orgentities_product_families, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(go.orgentities_product_families, '[^:]+', 1, level) is not null
                )
        )                                 product_families,
        prod.product,
        (
            select
                listagg(role, '; ') within group(
                order by
                    1 asc
                )
            from
                view_sdea_party_role_descriptions
            where
                id in (
                    select
                        regexp_substr(go.orgentities_roles_description, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(go.orgentities_roles_description, '[^:]+', 1, level) is not null
                )
        )                                 orgentities_roles_description,
        orgentities_contract_no,
        orgentities_email                 as "Mailbox (Marketed)",
        orgentities_email_clin            as "Mailbox (Clinical)",
        orgentities_email_other           as "Mailbox (Unblinded)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval2 = 83
                and lv_numval1 = orgentities_agreement_owner_ty
        )                                 as "AGREEMENT OWNED BY",
        (
            select
                master_title
            from
                gom_process_master org
            where
                    org.current_revision = 1
                and nvl(org.master_deactivated, 0) = 0
                and org.master_id = orgentities_agreement_owner
        )                                 "AGREEMENT OWNER",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 94
                and lv_numval1 = agreement_location
        )                                 as "AGREEMENT LOCATION"
    from
        view_gom_process_master gm
        left join gom_orgentities         go on gm.master_id = go.orgentities_id
                                        and go.current_revision = 1
        left join (
            select
                oxp.gxp_master_id,
                oxp.gxp_revision,
                listagg(prod.product, '; ') within group(
                order by
                    1
                ) product
            from
                gom_process_master_x_product oxp
                left join view_products                prod on prod.product_id = oxp.gxp_product_id
            group by
                oxp.gxp_master_id,
                oxp.gxp_revision
        )                       prod on prod.gxp_master_id = gm.master_id
                  and prod.gxp_revision = gm.revision
        left join view_master_types       typ on typ.type_id = go.orgentities_type
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id in ( 83, 1221, 1282 );

