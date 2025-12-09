-- liquibase formatted sql
-- changeset HALODB:1764329733409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_load.sql:null:5d421a6b1509555ce6f7323e8c78b664ddc68390:create

create table halodb.whodd_sdg_load (
    group_id              number,
    group_name            varchar2(100 char),
    description           varchar2(600 char),
    notes                 varchar2(300 char),
    parent_group_id       number,
    version_first_entered varchar2(15 char),
    version_changed       varchar2(15 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    short_version         varchar2(20 char)
);

