create or replace force editionable view halodb.vw_gom_agreement_x_org (
    axo_id,
    agreement_master_id,
    agreement_revision,
    orgentity_id,
    relation,
    last_modified_date,
    entity_id
) as
    select
        src.axo_id,
        src.agreement_master_id,
        src.agreement_revision,
        src.orgentity_id,
        src.relation,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_agreement_x_org src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"82e59220b98e57f58020ce24a4c4b446db7db4c0","type":"VIEW","name":"VW_GOM_AGREEMENT_X_ORG","schemaName":"HALODB","sxml":""}