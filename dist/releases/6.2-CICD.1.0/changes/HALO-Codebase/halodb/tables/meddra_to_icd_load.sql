-- liquibase formatted sql
-- changeset HALODB:1764329694990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_to_icd_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_to_icd_load.sql:null:6d2b6ca31cc6069ef11a4d709723ba77470e93d6:create

create table halodb.meddra_to_icd_load (
    meddra_version     number,
    icd_code           varchar2(4000 char),
    meddra_llt_code    number,
    map_attribute      varchar2(4000 char),
    meddra_pt_code     number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

