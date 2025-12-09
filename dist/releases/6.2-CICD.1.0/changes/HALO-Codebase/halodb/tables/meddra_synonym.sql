-- liquibase formatted sql
-- changeset HALODB:1764329694759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_synonym.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_synonym.sql:null:78f4d70b47ea6311cd4fe07e1ab55921e759b993:create

create table halodb.meddra_synonym (
    meddra_synonym_id  number default halo.seq_meddra_synonym_pk.nextval not null enable,
    language_code      varchar2(5 char) not null enable,
    synonym_name       varchar2(1500 char) not null enable,
    standard_name      varchar2(1500 char),
    owner_org_id       number,
    mpd_st_source_id   number,
    sender_local_code  varchar2(60 char),
    created_by         varchar2(60 char),
    created_date       timestamp(6) default current_timestamp,
    updated_by         varchar2(60 char),
    updated_date       timestamp(6),
    nullified_by       varchar2(60 char),
    nullified_date     timestamp(6),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

