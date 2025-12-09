-- liquibase formatted sql
-- changeset HALODB:1764329640014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\crs_meddra_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/crs_meddra_x_collection.sql:null:9f7b2e65eb7b549242eae3225b8356805575d090:create

create table halodb.crs_meddra_x_collection (
    collection_id          number,
    meddra_soc_code        number,
    meddra_hlgt_code       number,
    meddra_hlt_code        number,
    meddra_pt_code         number,
    meddra_llt_code        number,
    collection_revision    number,
    meddra_soc_name        varchar2(1500 char),
    meddra_hlgt_name       varchar2(1500 char),
    meddra_hlt_name        varchar2(1500 char),
    meddra_pt_name         varchar2(1500 char),
    meddra_llt_name        varchar2(1500 char),
    last_modified_date     timestamp(6) not null enable,
    selection_type         varchar2(1 char),
    entity_id              number not null enable,
    indiv_scope            number,
    orig_from_lvl          varchar2(4 char),
    orig_from_code         varchar2(20 char),
    orig_from_category     varchar2(100 char),
    orig_from_weight       varchar2(100 char),
    language_code          varchar2(5 char),
    meddra_version         number(8, 1),
    meddra_x_collection_id number not null enable
);

