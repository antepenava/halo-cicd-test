-- liquibase formatted sql
-- changeset HALODB:1764329722137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_version.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_version.sql:null:7b1c3066e6caff0edf9917ad82874408fd1d7134:create

create table halodb.whodd_b_link_korea_version (
    version                       varchar2(60 char),
    short_version                 varchar2(20 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    last_modified_date            timestamp(6) default current_timestamp,
    whodd_b_link_korea_version_id number default halo.seq_whodd_b_link_korea_version_pk.nextval not null enable,
    version_date_number           number(8, 0)
);

