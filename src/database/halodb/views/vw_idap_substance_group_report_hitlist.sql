create or replace force editionable view halodb.vw_idap_substance_group_report_hitlist (
    adr,
    master_id,
    revision,
    nsf
) as
    select
        adr,
        master_id,
        revision,
        nsf
    from
        halodb.idap_substance_group_report_hitlist src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"eaf1d3a4e5d816086f80b8741a966c927aa97019","type":"VIEW","name":"VW_IDAP_SUBSTANCE_GROUP_REPORT_HITLIST","schemaName":"HALODB","sxml":""}