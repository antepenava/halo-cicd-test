-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954395 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_study.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_study.sql:null:362ae5890c2f84e0187cc2a136c5e197894c9c9f:create

create or replace force editionable view interface_datamart.vw_adr_study (
    adr_study_id,
    master_id,
    revision,
    seq_num,
    c_5_1_r_1,
    c_5_1_r_2,
    c_5_1_r_3,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_study_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_5_1_r_1,
        src.c_5_1_r_2,
        src.c_5_1_r_3,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_c_5_1_r src;

