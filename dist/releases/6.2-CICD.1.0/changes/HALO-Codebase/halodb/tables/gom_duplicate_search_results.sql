-- liquibase formatted sql
-- changeset HALODB:1764329649543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_duplicate_search_results.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_duplicate_search_results.sql:null:6df5640ffc04f563559e48a6a53a2c38fc3a5a5a:create

create table halodb.gom_duplicate_search_results (
    percentage                      number,
    master_id                       number,
    workflow                        varchar2(255 char),
    master_title                    varchar2(255 char),
    orgentity                       varchar2(255 char),
    master_orgentity_id             number,
    master_coreprocess              number not null enable,
    territory                       varchar2(4000 char),
    type                            varchar2(1000 char),
    keywords                        varchar2(4000 char),
    fu_master_id                    number,
    workflow_id                     number,
    updated                         timestamp(6),
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_duplicate_search_results_id number default ( halo.seq_gom_duplicate_search_results_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_duplicate_search_results
    add constraint gom_duplicate_search_results_master_id_nn check ( master_id is not null ) enable;

