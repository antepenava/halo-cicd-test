-- liquibase formatted sql
-- changeset HALO:1764329021317 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_risk.sql
-- sqlcl_snapshot src/database/halo/views/gom_risk.sql:null:7c1aca1da9cc477fa15b6eb90a9e20f66eb5ecec:create

create or replace force editionable view halo.gom_risk (
    current_revision,
    risk_id,
    revision,
    page_id,
    risk_status,
    risk_meddra,
    risk_smpc
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        page_id,
        child_num_1,
        child_char255_1,
        child_num_2
    from
        gom_process_child
    where
        page_id = 52;

