create or replace force editionable view halodb.vw_halo_audit_rev_only (
    master_id
) as
    select
        master_id
    from
        halodb.halo_audit_rev_only src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"620123d1b70dc102ed2702595860720c7b76266e","type":"VIEW","name":"VW_HALO_AUDIT_REV_ONLY","schemaName":"HALODB","sxml":""}