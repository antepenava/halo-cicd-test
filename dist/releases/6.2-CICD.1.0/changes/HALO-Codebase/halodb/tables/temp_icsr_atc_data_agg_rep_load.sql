-- liquibase formatted sql
-- changeset HALODB:1764329717614 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_atc_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_atc_data_agg_rep_load.sql:null:d41e7ca3cbe64a2f5f2ff4008ebdc7d4aad5628c:create

create table halodb.temp_icsr_atc_data_agg_rep_load (
    drug_code_l5         varchar2(50 char),
    whodd_c_version_id   varchar2(255 char),
    entity_id            number,
    whodrug_version      varchar2(255 char),
    atc_code             varchar2(4000 char),
    atc_text             varchar2(4000 char),
    map_reported_term_id number
);

