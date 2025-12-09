create or replace force editionable view halodb.vw_mir_eudamed_ref_fsca (
    mir_eudamed_ref_fsca_id,
    mir_admin_info_id,
    eudamed_ref_fsca_value,
    last_modified_date
) as
    select
        mir_eudamed_ref_fsca_id,
        mir_admin_info_id,
        eudamed_ref_fsca_value,
        last_modified_date
    from
        halodb.mir_eudamed_ref_fsca
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"8a00edfa42fe1b6c56e8ccf04eea2761451b6b2f","type":"VIEW","name":"VW_MIR_EUDAMED_REF_FSCA","schemaName":"HALODB","sxml":""}