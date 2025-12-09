-- liquibase formatted sql
-- changeset HALODB:1764329685482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\import_qmsdocs.sql
-- sqlcl_snapshot src/database/halodb/tables/import_qmsdocs.sql:null:9257c791a1209a28ebffe150cc42da5bb16510cf:create

create table halodb.import_qmsdocs (
    training_id varchar2(50 char),
    name        varchar2(500 char),
    version     varchar2(10 char),
    process     varchar2(100 char),
    valid_from  varchar2(100 char),
    owner       varchar2(100 char),
    entity_id   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.import_qmsdocs_pk on
    halodb.import_qmsdocs (
        training_id
    );

alter table halodb.import_qmsdocs
    add constraint import_qmsdocs_pk
        primary key ( training_id )
            using index halodb.import_qmsdocs_pk enable;

