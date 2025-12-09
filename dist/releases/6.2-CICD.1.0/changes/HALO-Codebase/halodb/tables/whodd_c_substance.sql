-- liquibase formatted sql
-- changeset HALODB:1764329728736 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_substance.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_substance.sql:null:84009b6d83635f63f4fd856299dc6b84e4618b54:create

create table halodb.whodd_c_substance (
    substance_id             varchar2(10 char),
    cas_number               varchar2(10 char),
    language_code            varchar2(10 char),
    substance_name           varchar2(110 char),
    reference_year           varchar2(3 char),
    reference_code           varchar2(10 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    whodd_c_substance_id     number default halo.seq_whodd_c_substance_pk.nextval not null enable,
    whodd_c_version_id       number not null enable,
    substance_name_lang_code varchar2(10 char),
    row_hash                 number(10, 0)
)
    parallel;

