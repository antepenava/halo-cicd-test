-- liquibase formatted sql
-- changeset HALODB:1764329690399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_release.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_release.sql:null:d0582757b6a024881c7b7815a5b20dec264d55da:create

create table halodb.meddra_release (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    language_name      varchar2(1500 char),
    filler1            varchar2(100 char),
    filler2            varchar2(100 char),
    filler3            varchar2(100 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    success_load_date  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_release    varchar2(1500 char),
    meddra_release_id  number default ( halo.seq_meddra_release_pk.nextval ) not null enable
)
    parallel;

