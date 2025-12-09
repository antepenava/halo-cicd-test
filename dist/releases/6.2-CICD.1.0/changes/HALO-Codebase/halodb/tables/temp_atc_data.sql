-- liquibase formatted sql
-- changeset HALODB:1764329717544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_atc_data.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_atc_data.sql:null:80f592441586a2a897a91524223a8284c20e1d99:create

create table halodb.temp_atc_data (
    drug_code_l5       varchar2(50 char),
    whodd_c_version_id varchar2(255 char),
    entity_id          number,
    whodrug_version    varchar2(255 char),
    atc_code           varchar2(4000 char),
    atc_text           varchar2(4000 char)
);

